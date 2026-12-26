/*
 * Health Assessment Engine - Unit Tests (Phase 3)
 * -------------------------------------------------
 * Tests for the demonstration health assessment rules.
 * These verify threshold behavior, sugar precedence, and data-unavailable handling.
 */

import { describe, it, expect } from 'vitest'
import {
  assessProduct,
  DAILY_REFERENCES,
  CATEGORY_RULES,
  ruleForCategory,
  severityColor,
  severityLabel,
} from '@/lib/assessment'
import type { Product, NutritionFacts, Nutrient } from '@/types'

/* ---------------------------------------------------------------- helpers */

function makeNutrient(
  perServing: number | null,
  per100g: number | null,
): Nutrient {
  return { label: 'g', unit: 'g', perServing, per100g }
}

function makeSodiumNutrient(
  perServing: number | null,
  per100g: number | null,
): Nutrient {
  return { label: 'mg', unit: 'mg', perServing, per100g }
}

function makeProduct(overrides: Partial<Product> = {}): Product {
  const base: Product = {
    id: 'p-test',
    slug: 'p-test',
    name: 'Test Product',
    brand: 'TestBrand',
    brandSlug: 'testbrand',
    parentCompany: null,
    type: 'food',
    category: 'Snacks',
    categorySlug: 'snacks',
    description: null,
    barcode: null,
    packSize: null,
    servingSize: null,
    servingUnit: null,
    imageUrl: null,
    tags: [],
    isDemo: true,
    addedAt: '2026-01-01T00:00:00Z',
    nutrition: {
      servingSize: '30 g',
      servingSizeGrams: 30,
      energy: makeNutrient(150, 500),
      totalFat: makeNutrient(10, 33),
      saturatedFat: makeNutrient(3, 10),
      transFat: makeNutrient(null, null),
      carbohydrates: makeNutrient(15, 50),
      totalSugar: makeNutrient(5, 17),
      addedSugar: makeNutrient(3, 10),
      freeSugar: makeNutrient(null, null),
      dietaryFibre: makeNutrient(2, 7),
      protein: makeNutrient(3, 10),
      sodium: makeSodiumNutrient(200, 667),
      salt: makeNutrient(0.5, 1.7),
    },
    ingredients: null,
    allergens: [],
    source: 'test',
    sourceUrl: null,
    lastVerified: null,
    vegStatus: null,
  }
  return { ...base, ...overrides }
}

/* ---------------------------------------------------------------- tests */

describe('DAILY_REFERENCES', () => {
  it('defines WHO adult sodium reference of 2000 mg', () => {
    expect(DAILY_REFERENCES.sodium.amount).toBe(2000)
    expect(DAILY_REFERENCES.sodium.unit).toBe('mg')
  })

  it('defines WHO adult salt reference of 5 g', () => {
    expect(DAILY_REFERENCES.salt.amount).toBe(5)
    expect(DAILY_REFERENCES.salt.unit).toBe('g')
  })

  it('defines free sugar reference of 50 g', () => {
    expect(DAILY_REFERENCES.freeSugar.amount).toBe(50)
    expect(DAILY_REFERENCES.freeSugar.unit).toBe('g')
  })
})

describe('ruleForCategory', () => {
  it('returns category-specific rules for snacks', () => {
    const rule = ruleForCategory('snacks')
    expect(rule.sodium).toEqual({ moderate: 300, high: 600 })
  })

  it('returns default rule for unknown category', () => {
    const rule = ruleForCategory('unknown-category')
    expect(rule.freeSugar).toEqual({ moderate: 10, high: 20 })
    expect(rule.sodium).toEqual({ moderate: 300, high: 600 })
  })
})

describe('assessProduct - sugar', () => {
  it('assesses free sugar when available', () => {
    const p = makeProduct({
      nutrition: {
        ...makeProduct().nutrition,
        freeSugar: makeNutrient(25, 83),
      } as NutritionFacts,
    })
    const result = assessProduct(p)
    const sugar = result.assessments.find((a) => a.nutrient === 'sugar')
    expect(sugar?.basis).toBe('freeSugar')
    expect(sugar?.severity).toBe('high')
    expect(sugar?.value).toBe(25)
  })

  it('falls back to added sugar when free sugar unavailable', () => {
    const p = makeProduct({
      nutrition: {
        ...makeProduct().nutrition,
        freeSugar: makeNutrient(null, null),
        addedSugar: makeNutrient(15, 50),
      } as NutritionFacts,
    })
    const result = assessProduct(p)
    const sugar = result.assessments.find((a) => a.nutrient === 'sugar')
    expect(sugar?.basis).toBe('addedSugar')
    expect(sugar?.explanation).toContain('added sugar')
  })

  it('falls back to total sugar when free and added unavailable', () => {
    const p = makeProduct({
      nutrition: {
        ...makeProduct().nutrition,
        freeSugar: makeNutrient(null, null),
        addedSugar: makeNutrient(null, null),
        totalSugar: makeNutrient(8, 27),
      } as NutritionFacts,
    })
    const result = assessProduct(p)
    const sugar = result.assessments.find((a) => a.nutrient === 'sugar')
    expect(sugar?.basis).toBe('totalSugar')
    expect(sugar?.explanation).toContain('total sugar')
    expect(sugar?.explanation).toContain('not a free-sugar assessment')
  })

  it('returns unknown when no sugar data available', () => {
    const p = makeProduct({
      nutrition: {
        ...makeProduct().nutrition,
        freeSugar: makeNutrient(null, null),
        addedSugar: makeNutrient(null, null),
        totalSugar: makeNutrient(null, null),
      } as NutritionFacts,
    })
    const result = assessProduct(p)
    const sugar = result.assessments.find((a) => a.nutrient === 'sugar')
    expect(sugar?.severity).toBe('unknown')
    expect(sugar?.dataAvailable).toBe(false)
  })

  it('returns unknown when nutrition is null', () => {
    const p = makeProduct({ nutrition: null })
    const result = assessProduct(p)
    const sugar = result.assessments.find((a) => a.nutrient === 'sugar')
    expect(sugar?.severity).toBe('unknown')
  })
})

describe('assessProduct - sodium', () => {
  it('assesses high sodium when above threshold', () => {
    const p = makeProduct({
      categorySlug: 'snacks',
      nutrition: {
        ...makeProduct().nutrition,
        sodium: makeSodiumNutrient(700, 2333),
      } as NutritionFacts,
    })
    const result = assessProduct(p)
    const sodium = result.assessments.find((a) => a.nutrient === 'sodium')
    expect(sodium?.severity).toBe('high')
    expect(sodium?.value).toBe(700)
  })

  it('assesses moderate sodium when at moderate threshold', () => {
    const p = makeProduct({
      categorySlug: 'snacks',
      nutrition: {
        ...makeProduct().nutrition,
        sodium: makeSodiumNutrient(300, 1000),
      } as NutritionFacts,
    })
    const result = assessProduct(p)
    const sodium = result.assessments.find((a) => a.nutrient === 'sodium')
    expect(sodium?.severity).toBe('moderate')
  })

  it('assesses low sodium when below moderate threshold', () => {
    const p = makeProduct({
      categorySlug: 'snacks',
      nutrition: {
        ...makeProduct().nutrition,
        sodium: makeSodiumNutrient(100, 333),
      } as NutritionFacts,
    })
    const result = assessProduct(p)
    const sodium = result.assessments.find((a) => a.nutrient === 'sodium')
    expect(sodium?.severity).toBe('ok')
  })

  it('returns unknown when sodium data unavailable', () => {
    const p = makeProduct({
      nutrition: {
        ...makeProduct().nutrition,
        sodium: makeSodiumNutrient(null, null),
      } as NutritionFacts,
    })
    const result = assessProduct(p)
    const sodium = result.assessments.find((a) => a.nutrient === 'sodium')
    expect(sodium?.severity).toBe('unknown')
  })
})

describe('assessProduct - salt', () => {
  it('assesses high salt when above threshold', () => {
    const p = makeProduct({
      categorySlug: 'snacks',
      nutrition: {
        ...makeProduct().nutrition,
        salt: makeNutrient(2.0, 6.7),
      } as NutritionFacts,
    })
    const result = assessProduct(p)
    const salt = result.assessments.find((a) => a.nutrient === 'salt')
    expect(salt?.severity).toBe('high')
  })

  it('returns unknown when salt data unavailable', () => {
    const p = makeProduct({
      nutrition: {
        ...makeProduct().nutrition,
        salt: makeNutrient(null, null),
      } as NutritionFacts,
    })
    const result = assessProduct(p)
    const salt = result.assessments.find((a) => a.nutrient === 'salt')
    expect(salt?.severity).toBe('unknown')
  })
})

describe('assessProduct - worst severity and labels', () => {
  it('returns high when any assessment is high', () => {
    const p = makeProduct({
      nutrition: {
        ...makeProduct().nutrition,
        freeSugar: makeNutrient(25, 83),
        sodium: makeSodiumNutrient(700, 2333),
      } as NutritionFacts,
    })
    const result = assessProduct(p)
    expect(result.worstSeverity).toBe('high')
    expect(result.labels.length).toBeGreaterThan(0)
  })

  it('returns ok when all assessments are ok', () => {
    const p = makeProduct({
      nutrition: {
        ...makeProduct().nutrition,
        freeSugar: makeNutrient(2, 7),
        sodium: makeSodiumNutrient(50, 167),
        salt: makeNutrient(0.1, 0.3),
      } as NutritionFacts,
    })
    const result = assessProduct(p)
    expect(result.worstSeverity).toBe('ok')
  })
})

describe('severityColor and severityLabel', () => {
  it('returns correct colors for each severity', () => {
    expect(severityColor('high').dot).toBe('bg-red-500')
    expect(severityColor('moderate').dot).toBe('bg-amber-500')
    expect(severityColor('ok').dot).toBe('bg-green-500')
    expect(severityColor('unknown').dot).toBe('bg-muted-foreground')
  })

  it('returns correct labels for each severity', () => {
    expect(severityLabel('high')).toBe('High')
    expect(severityLabel('moderate')).toBe('Moderate')
    expect(severityLabel('ok')).toBe('Low')
    expect(severityLabel('unknown')).toBe('Data unavailable')
  })
})

describe('category-specific thresholds', () => {
  it('beverages have stricter sugar thresholds than snacks', () => {
    const bevRule = CATEGORY_RULES.beverages
    const snackRule = CATEGORY_RULES.snacks
    expect(bevRule.freeSugar?.high).toBeLessThan(snackRule.freeSugar!.high!)
  })

  it('packaged-meals have salt thresholds', () => {
    const rule = CATEGORY_RULES['packaged-meals']
    expect(rule.salt).toEqual({ moderate: 1, high: 2 })
  })
})
