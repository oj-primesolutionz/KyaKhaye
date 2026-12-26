export type Severity = 'ok' | 'moderate' | 'high'

export interface Nutrient {
  label: string
  unit: string
  perServing: number | null
  per100g: number | null
}

export interface NutritionFacts {
  servingSize: string
  servingSizeGrams: number
  energy: Nutrient // kcal
  totalFat: Nutrient
  saturatedFat: Nutrient
  transFat: Nutrient
  carbohydrates: Nutrient
  totalSugar: Nutrient
  addedSugar: Nutrient
  freeSugar: Nutrient
  dietaryFibre: Nutrient
  protein: Nutrient
  sodium: Nutrient // mg
  salt: Nutrient // g
}

export interface Product {
  id: string
  slug: string
  name: string
  brand: string
  brandSlug: string
  parentCompany: string | null
  type: string | null // e.g. "food", "beverage"
  category: string
  categorySlug: string
  description: string | null
  barcode: string | null
  packSize: string | null
  servingSize: string | null // can be "Data unavailable"
  servingUnit: string | null // e.g. "g", "ml"
  imageUrl: string | null
  tags: string[]
  isDemo: boolean
  addedAt: string
  nutrition: NutritionFacts | null
  ingredients: string | null // can be "Data unavailable"
  allergens: string[] // can contain "Data unavailable"
  source: string | null
  sourceUrl: string | null
  lastVerified: string | null
  vegStatus: string | null // e.g. "Veg", "Non-Veg"
}

export interface Brand {
  id: string
  slug: string
  name: string
  productCount: number
  logoUrl: string | null
  description: string | null
  isDemo: boolean
}

export interface Category {
  id: string
  slug: string
  name: string
  productCount: number
  description: string | null
  isDemo: boolean
}

export interface FilterParams {
  search: string
  category: string
  brand: string
  sugarLevel: Severity | ''
  sodiumLevel: Severity | ''
  calories: { min: number | null; max: number | null }
  sort: 'name' | 'calories' | 'sugar' | 'sodium' | 'added'
}
