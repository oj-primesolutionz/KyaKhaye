import type { Product, Severity } from '@/types'

/*
 * Health Assessment Engine (Phase 1 — demonstration layer)
 * -------------------------------------------------------
 * All thresholds below are DEMONSTRATION thresholds for the HealthCatalog
 * demo dataset. They are inspired by the structure of the WHO South-East
 * Asia Region (SEAR) Nutrient Profile Model and WHO adult dietary
 * references, but they are NOT authoritative WHO limits. They are labelled
 * "demonstration" throughout the UI and must be replaced with configurable,
 * source-referenced rules before any real-world use.
 *
 * Concepts kept separate (per product spec):
 *   1. WHO adult dietary references (daily intake goals for adults)
 *   2. Product-level screening thresholds (per 100 g/ml, category-specific)
 *
 * The engine never assumes total sugar == free sugar. It assesses free sugar
 * first, then added sugar, then falls back to total sugar with an explicit
 * data-limitation note.
 */

// 1. WHO adult dietary references (daily goals for adults)
export const DAILY_REFERENCES = {
  sodium: {
    amount: 2000, // mg
    unit: 'mg',
    label: 'Sodium',
    standard:
      'WHO: less than 2,000 mg sodium per day for adults (equivalent to less than 5 g salt)',
  },
  salt: {
    amount: 5, // g
    unit: 'g',
    label: 'Salt',
    standard:
      'WHO: less than 5 g salt per day for adults (about one teaspoon)',
  },
  freeSugar: {
    amount: 50, // g — 10% of energy on a 2,000 kcal diet
    unit: 'g',
    label: 'Free sugars',
    standard:
      'WHO: less than 10% of total energy from free sugars (about 50 g on a 2,000 kcal diet); ideally below 5% (about 25 g)',
  },
} as const

// 2. Product-level screening thresholds (per 100 g or per 100 ml).
//    Category keys must match Product.categorySlug.
type Thresholds = { moderate: number; high: number }

interface CategoryRule {
  freeSugar?: Thresholds // g per 100 g/ml
  addedSugar?: Thresholds // g per 100 g/ml (used when free sugar unknown)
  totalSugar?: Thresholds // g per 100 g/ml (fallback only — never equated to free sugar)
  sodium?: Thresholds // mg per 100 g/ml
  salt?: Thresholds // g per 100 g/ml
}

const DEFAULT_RULE: CategoryRule = {
  freeSugar: { moderate: 10, high: 20 },
  sodium: { moderate: 300, high: 600 },
}

export const CATEGORY_RULES: Record<string, CategoryRule> = {
  beverages: {
    freeSugar: { moderate: 5, high: 10 }, // g per 100 ml
    totalSugar: { moderate: 5, high: 10 },
    sodium: { moderate: 40, high: 80 },
  },
  snacks: {
    freeSugar: { moderate: 10, high: 20 },
    sodium: { moderate: 300, high: 600 },
    salt: { moderate: 0.8, high: 1.5 },
  },
  'breakfast-cereals': {
    freeSugar: { moderate: 15, high: 25 },
    sodium: { moderate: 300, high: 600 },
  },
  dairy: {
    freeSugar: { moderate: 10, high: 15 },
    sodium: { moderate: 200, high: 400 },
  },
  'sauces-spreads': {
    freeSugar: { moderate: 15, high: 25 },
    sodium: { moderate: 600, high: 1200 },
  },
  'packaged-meals': {
    sodium: { moderate: 400, high: 800 },
    salt: { moderate: 1, high: 2 },
  },
}

export function ruleForCategory(categorySlug: string): CategoryRule {
  return CATEGORY_RULES[categorySlug] ?? DEFAULT_RULE
}

export type NutrientBasis =
  | 'freeSugar'
  | 'addedSugar'
  | 'totalSugar'
  | 'sodium'
  | 'salt'
  | null

export interface NutrientAssessment {
  nutrient: 'sugar' | 'sodium' | 'salt'
  severity: Severity | 'unknown'
  value: number | null // measured value (per serving)
  unit: string
  per100g: number | null // measured value per 100 g/ml
  thresholds: { moderate?: number; high?: number } | null
  dailyReference: number | null
  dailyContribution: number | null // percent of daily reference
  message: string
  explanation: string
  source: string
  dataAvailable: boolean
  basis: NutrientBasis
}

export interface ProductAssessment {
  productId: string
  assessments: NutrientAssessment[]
  worstSeverity: Severity | 'unknown'
  labels: string[]
}

function severityFor(
  value: number | null,
  thresholds: { moderate?: number; high?: number } | null,
): Severity | 'unknown' {
  if (value === null || thresholds === null) return 'unknown'
  const high = thresholds.high ?? Infinity
  const moderate = thresholds.moderate ?? Infinity
  if (value >= high) return 'high'
  if (value >= moderate) return 'moderate'
  return 'ok'
}

function contribution(
  value: number | null,
  reference: number | null,
): number | null {
  if (value === null || reference === null || reference === 0) return null
  return Math.round((value / reference) * 100)
}

function ruleMessage(
  nutrient: string,
  severity: Severity | 'unknown',
  value: number | null,
  unit: string,
  per100g: number | null,
  thresholds: { moderate?: number; high?: number } | null,
): string {
  if (severity === 'unknown') {
    return `${nutrient}: data available`
  }
  if (severity === 'high') {
    const top = thresholds?.high ?? null
    return `High ${nutrient}: ${value}${unit} per serving` +
      (per100g != null ? ` (${per100g}${unit} per 100 g/ml)` : '') +
      (top != null ? ` — exceeds demonstration threshold of ${top}${unit} per 100 g/ml` : '')
  }
  if (severity === 'moderate') {
    const mid = thresholds?.moderate ?? null
    return `Moderate ${nutrient}: ${value}${unit} per serving` +
      (per100g != null ? ` (${per100g}${unit} per 100 g/ml)` : '') +
      (mid != null ? ` — near demonstration threshold of ${mid}${unit} per 100 g/ml` : '')
  }
  return `Low ${nutrient}: ${value}${unit} per serving`
}

export function assessProduct(product: Product): ProductAssessment {
  const rule = ruleForCategory(product.categorySlug)
  const nutrition = product.nutrition
  const assessments: NutrientAssessment[] = []

  // ---- Sugar assessment ----
  // Precedence: free sugar > added sugar > total sugar (with explicit caveat).
  // We never assume total sugar == free sugar.
  let sugarBasis: NutrientBasis = null
  let sugarValue: number | null = null
  let sugarPer100: number | null = null
  let sugarThresholds: { moderate?: number; high?: number } | null = null
  let sugarNote = ''

  if (nutrition) {
    if (
      nutrition.freeSugar.perServing !== null &&
      nutrition.freeSugar.perServing !== undefined
    ) {
      sugarBasis = 'freeSugar'
      sugarValue = nutrition.freeSugar.perServing
      sugarPer100 = nutrition.freeSugar.per100g
      sugarThresholds = rule.freeSugar ?? null
    } else if (
      nutrition.addedSugar.perServing !== null &&
      nutrition.addedSugar.perServing !== undefined
    ) {
      sugarBasis = 'addedSugar'
      sugarValue = nutrition.addedSugar.perServing
      sugarPer100 = nutrition.addedSugar.per100g
      sugarThresholds = rule.addedSugar ?? null
      sugarNote =
        'Free sugar data unavailable — assessed using added sugar instead. Added sugar is part of free sugar, not the same as total sugar.'
    } else if (
      nutrition.totalSugar.perServing !== null &&
      nutrition.totalSugar.perServing !== undefined
    ) {
      sugarBasis = 'totalSugar'
      sugarValue = nutrition.totalSugar.perServing
      sugarPer100 = nutrition.totalSugar.per100g
      sugarThresholds = rule.totalSugar ?? null
      sugarNote =
        'Free and added sugar data unavailable — shown value is total sugar, which includes naturally occurring sugars. It cannot be used as a free-sugar assessment.'
    }
  }

  const sugarSeverity = severityFor(sugarValue, sugarThresholds)
  const sugarDataAvailable =
    sugarBasis !== null && sugarValue !== null && sugarThresholds !== null

  assessments.push({
    nutrient: 'sugar',
    severity: sugarDataAvailable ? sugarSeverity : 'unknown',
    value: sugarValue,
    unit: 'g',
    per100g: sugarPer100,
    thresholds: sugarThresholds ?? null,
    dailyReference: DAILY_REFERENCES.freeSugar.amount,
    dailyContribution: contribution(
      sugarValue,
      DAILY_REFERENCES.freeSugar.amount,
    ),
    message: ruleMessage(
      sugarBasis === 'freeSugar' || sugarBasis === 'addedSugar'
        ? 'sugar'
        : 'total sugar',
      sugarSeverity,
      sugarValue,
      'g',
      sugarPer100,
      sugarThresholds,
    ),
    explanation:
      (sugarBasis === 'freeSugar'
        ? 'Free sugars assessed per serving against demonstration category thresholds (g per 100 g/ml). Daily reference: '
        : sugarBasis === 'addedSugar'
          ? 'Added sugars assessed per serving (free sugar data unavailable). Daily reference: '
          : 'Total sugars shown per serving (free/added sugar breakdown unavailable — not a free-sugar assessment). Daily reference: ') +
      `${DAILY_REFERENCES.freeSugar.amount}${DAILY_REFERENCES.freeSugar.unit} per day. ` +
      sugarNote +
      ' Source: HealthCatalog demonstration rule set (inspired by WHO SEAR Nutrient Profile Model structure).',
    source: 'HealthCatalog demonstration rules',
    dataAvailable: sugarDataAvailable,
    basis: sugarBasis,
  })

  // ---- Sodium assessment ----
  const sodiumValue = nutrition?.sodium.perServing ?? null
  const sodiumPer100 = nutrition?.sodium.per100g ?? null
  const sodiumThresholds = rule.sodium ?? null
  const sodiumSeverity = severityFor(sodiumValue, sodiumThresholds)
  const sodiumDataAvailable = sodiumValue !== null && sodiumThresholds !== null

  assessments.push({
    nutrient: 'sodium',
    severity: sodiumDataAvailable ? sodiumSeverity : 'unknown',
    value: sodiumValue,
    unit: 'mg',
    per100g: sodiumPer100,
    thresholds: sodiumThresholds ?? null,
    dailyReference: DAILY_REFERENCES.sodium.amount,
    dailyContribution: contribution(sodiumValue, DAILY_REFERENCES.sodium.amount),
    message: ruleMessage('sodium', sodiumSeverity, sodiumValue, 'mg', sodiumPer100, sodiumThresholds),
    explanation:
      'Sodium assessed per serving against demonstration category thresholds (mg per 100 g/ml). Daily reference: ' +
      `${DAILY_REFERENCES.sodium.amount}${DAILY_REFERENCES.sodium.unit} per day for adults. ` +
      'Source: HealthCatalog demonstration rules (WHO adult sodium reference: <2,000 mg/day).',
    source: 'HealthCatalog demonstration rules',
    dataAvailable: sodiumDataAvailable,
    basis: 'sodium',
  })

  // ---- Salt assessment ----
  const saltValue = nutrition?.salt.perServing ?? null
  const saltPer100 = nutrition?.salt.per100g ?? null
  const saltThresholds = rule.salt ?? null
  const saltSeverity = severityFor(saltValue, saltThresholds)
  const saltDataAvailable = saltValue !== null && saltThresholds !== null

  assessments.push({
    nutrient: 'salt',
    severity: saltDataAvailable ? saltSeverity : 'unknown',
    value: saltValue,
    unit: 'g',
    per100g: saltPer100,
    thresholds: saltThresholds ?? null,
    dailyReference: DAILY_REFERENCES.salt.amount,
    dailyContribution: contribution(saltValue, DAILY_REFERENCES.salt.amount),
    message: ruleMessage('salt', saltSeverity, saltValue, 'g', saltPer100, saltThresholds),
    explanation:
      'Salt assessed per serving against demonstration category thresholds (g per 100 g/ml). Daily reference: ' +
      `${DAILY_REFERENCES.salt.amount}${DAILY_REFERENCES.salt.unit} per day for adults. ` +
      'Source: HealthCatalog demonstration rules (WHO adult salt reference: <5 g/day).',
    source: 'HealthCatalog demonstration rules',
    dataAvailable: saltDataAvailable,
    basis: 'salt',
  })

  const presentSeverities = assessments
    .filter((a) => a.severity !== 'unknown')
    .map((a) => a.severity)
  const worstSeverity =
    presentSeverities.includes('high')
      ? 'high'
      : presentSeverities.includes('moderate')
        ? 'moderate'
        : presentSeverities.length > 0
          ? 'ok'
          : 'unknown'

  const labels = assessments
    .filter((a) => a.dataAvailable && (a.severity === 'high' || a.severity === 'moderate'))
    .map((a) => `${a.severity} ${a.nutrient}`)

  return {
    productId: product.id,
    assessments,
    worstSeverity,
    labels,
  }
}

export function severityColor(severity: Severity | 'unknown') {
  switch (severity) {
    case 'high':
      return { bg: 'bg-red-100', text: 'text-red-800', border: 'border-red-200', dot: 'bg-red-500' }
    case 'moderate':
      return { bg: 'bg-amber-100', text: 'text-amber-800', border: 'border-amber-200', dot: 'bg-amber-500' }
    case 'ok':
      return { bg: 'bg-green-100', text: 'text-green-800', border: 'border-green-200', dot: 'bg-green-500' }
    default:
      return { bg: 'bg-muted', text: 'text-muted-foreground', border: 'border-border', dot: 'bg-muted-foreground' }
  }
}

export function severityLabel(severity: Severity | 'unknown') {
  switch (severity) {
    case 'high': return 'High'
    case 'moderate': return 'Moderate'
    case 'ok': return 'Low'
    default: return 'Data unavailable'
  }
}
