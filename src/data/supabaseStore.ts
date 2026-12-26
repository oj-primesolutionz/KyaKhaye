/*
 * Data-access layer implementation (Phase 2: Supabase)
 * -----------------------------------------------------
 * Supabase-backed implementation of the async DataStore.
 * Maps database rows to the internal Product / Brand / Category types.
 *
 * To activate: swap the import in src/routes/index.tsx from
 *   import { dataStore } from '@/data/store'
 * to
 *   import { dataStore } from '@/data/supabaseStore'
 * and ensure .env.local has VITE_SUPABASE_URL and VITE_SUPABASE_ANON_KEY.
 */

import type {
  Product,
  Brand,
  Category,
  NutritionFacts,
  Nutrient,
} from '@/types'
import type { Database } from '@/types/database'
import type { DataStore } from './index'
import { supabase } from '@/lib/supabase'

type BrandRow = Database['public']['Tables']['brands']['Row']
type CategoryRow = Database['public']['Tables']['categories']['Row']
type ProductRow = Database['public']['Tables']['products']['Row']
type NutritionFactsRow =
  Database['public']['Tables']['nutrition_facts']['Row']

type ProductWithRelations = ProductRow & {
  brands: BrandRow | null
  categories: CategoryRow | null
  nutrition_facts: NutritionFactsRow | null
}

/* ---------------------------------------------------------------- mappers */

function mapNutrient(
  perServing: number | null,
  per100g: number | null,
  label: string,
  unit: string,
): Nutrient {
  return { label, unit, perServing, per100g }
}

function mapNutritionFacts(
  row: NutritionFactsRow | null,
): NutritionFacts | null {
  if (!row) return null
  return {
    servingSize: row.serving_size,
    servingSizeGrams: Number(row.serving_size_grams),
    energy: mapNutrient(
      row.energy_kcal_per_serving ?? null,
      row.energy_kcal_per_100g ?? null,
      'Energy',
      'kcal',
    ),
    totalFat: mapNutrient(
      row.total_fat_g_per_serving ?? null,
      row.total_fat_g_per_100g ?? null,
      'Total Fat',
      'g',
    ),
    saturatedFat: mapNutrient(
      row.saturated_fat_g_per_serving ?? null,
      row.saturated_fat_g_per_100g ?? null,
      'Saturated Fat',
      'g',
    ),
    transFat: mapNutrient(
      row.trans_fat_g_per_serving ?? null,
      row.trans_fat_g_per_100g ?? null,
      'Trans Fat',
      'g',
    ),
    carbohydrates: mapNutrient(
      row.carbohydrates_g_per_serving ?? null,
      row.carbohydrates_g_per_100g ?? null,
      'Carbohydrates',
      'g',
    ),
    totalSugar: mapNutrient(
      row.total_sugar_g_per_serving ?? null,
      row.total_sugar_g_per_100g ?? null,
      'Total Sugar',
      'g',
    ),
    addedSugar: mapNutrient(
      row.added_sugar_g_per_serving ?? null,
      row.added_sugar_g_per_100g ?? null,
      'Added Sugar',
      'g',
    ),
    freeSugar: mapNutrient(
      row.free_sugar_g_per_serving ?? null,
      row.free_sugar_g_per_100g ?? null,
      'Free Sugar',
      'g',
    ),
    dietaryFibre: mapNutrient(
      row.dietary_fibre_g_per_serving ?? null,
      row.dietary_fibre_g_per_100g ?? null,
      'Dietary Fibre',
      'g',
    ),
    protein: mapNutrient(
      row.protein_g_per_serving ?? null,
      row.protein_g_per_100g ?? null,
      'Protein',
      'g',
    ),
    sodium: mapNutrient(
      row.sodium_mg_per_serving ?? null,
      row.sodium_mg_per_100g ?? null,
      'Sodium',
      'mg',
    ),
    salt: mapNutrient(
      row.salt_g_per_serving ?? null,
      row.salt_g_per_100g ?? null,
      'Salt',
      'g',
    ),
  }
}

function mapBrand(row: BrandRow): Brand {
  return {
    id: row.id,
    slug: row.slug,
    name: row.name,
    productCount: 0,
    logoUrl: row.logo_url,
    description: row.description,
    isDemo: row.is_demo,
  }
}

function mapCategory(row: CategoryRow): Category {
  return {
    id: row.id,
    slug: row.slug,
    name: row.name,
    productCount: 0,
    description: row.description,
    isDemo: row.is_demo,
  }
}

function mapProduct(row: ProductWithRelations): Product {
  const brand = row.brands
  const category = row.categories
  return {
    id: row.id,
    slug: row.slug,
    name: row.name,
    brand: brand?.name ?? 'Unknown Brand',
    brandSlug: brand?.slug ?? 'unknown',
    parentCompany: row.parent_company ?? null,
    type: row.type ?? null,
    category: category?.name ?? 'Uncategorised',
    categorySlug: category?.slug ?? 'uncategorised',
    description: row.description ?? null,
    barcode: row.barcode ?? null,
    packSize: row.pack_size ?? null,
    servingSize: row.serving_size ?? null,
    servingUnit: row.serving_unit ?? null,
    imageUrl: row.image_url ?? null,
    tags: row.tags ?? [],
    isDemo: row.is_demo,
    addedAt: row.added_at,
    nutrition: mapNutritionFacts(row.nutrition_facts),
    ingredients: null,
    allergens: [],
    source: null,
    sourceUrl: row.source_url ?? null,
    lastVerified: null,
    vegStatus: row.veg_status ?? null,
  }
}

/* ---------------------------------------------------------------- severity helpers */

function assessSugarSeverity(p: Product): 'ok' | 'moderate' | 'high' | null {
  if (!p.nutrition) return null
  const v =
    p.nutrition.freeSugar.perServing ??
    p.nutrition.addedSugar.perServing ??
    p.nutrition.totalSugar.perServing
  if (v == null) return null
  if (v >= 20) return 'high'
  if (v >= 10) return 'moderate'
  return 'ok'
}

function assessSodiumSeverity(
  p: Product,
): 'ok' | 'moderate' | 'high' | null {
  if (!p.nutrition) return null
  const v = p.nutrition.sodium.perServing
  if (v == null) return null
  if (v >= 600) return 'high'
  if (v >= 300) return 'moderate'
  return 'ok'
}

/* ---------------------------------------------------------------- store */

export const dataStore: DataStore = {
  // ---- Products ----

  getProducts: async () => {
    const { data, error } = await supabase
      .from('products')
      .select(`*, brands(*), categories(*), nutrition_facts(*)`)
      .order('added_at', { ascending: false })

    if (error) throw error
    return (data as ProductWithRelations[]).map(mapProduct)
  },

  getProductBySlug: async (slug: string) => {
    const { data, error } = await supabase
      .from('products')
      .select(`*, brands(*), categories(*), nutrition_facts(*)`)
      .eq('slug', slug)
      .maybeSingle()

    if (error) throw error
    if (!data) return null
    return mapProduct(data as ProductWithRelations)
  },

  getProductById: async (id: string) => {
    const { data, error } = await supabase
      .from('products')
      .select(`*, brands(*), categories(*), nutrition_facts(*)`)
      .eq('id', id)
      .maybeSingle()

    if (error) throw error
    if (!data) return null
    return mapProduct(data as ProductWithRelations)
  },

  getRelatedProducts: async (productId, limit = 4) => {
    const product = await supabase
      .from('products')
      .select(`, categories(slug), brands(slug)`)
      .eq('id', productId)
      .single()

    if (product.error || !product.data) return []

    const categorySlug = (product.data as any).categories?.slug

    let query = supabase
      .from('products')
      .select(`*, brands(*), categories(*), nutrition_facts(*)`)
      .neq('id', productId)
      .limit(limit)

    if (categorySlug) {
      query = query.eq('categories.slug', categorySlug)
    }

    const { data, error } = await query

    if (error) throw error
    return (data as ProductWithRelations[]).map(mapProduct)
  },

  // ---- Categories ----

  getCategories: async () => {
    const { data, error } = await supabase
      .from('categories')
      .select('*')
      .order('name')

    if (error) throw error
    return (data as CategoryRow[]).map(mapCategory)
  },

  getBrands: async () => {
    const { data, error } = await supabase
      .from('brands')
      .select('*')
      .order('name')

    if (error) throw error
    return (data as BrandRow[]).map(mapBrand)
  },

  getCategoryBySlug: async (slug: string) => {
    const { data, error } = await supabase
      .from('categories')
      .select('*')
      .eq('slug', slug)
      .maybeSingle()

    if (error) throw error
    if (!data) return null
    return mapCategory(data as CategoryRow)
  },

  getBrandBySlug: async (slug: string) => {
    const { data, error } = await supabase
      .from('brands')
      .select('*')
      .eq('slug', slug)
      .maybeSingle()

    if (error) throw error
    if (!data) return null
    return mapBrand(data as BrandRow)
  },

  // ---- Products by category / brand ----

  getProductsForCategory: async (categorySlug: string) => {
    const { data, error } = await supabase
      .from('products')
      .select(`*, brands(*), categories(*), nutrition_facts(*)`)
      .eq('categories.slug', categorySlug)
      .order('name')

    if (error) throw error
    return (data as ProductWithRelations[]).map(mapProduct)
  },

  getProductsForBrand: async (brandSlug: string) => {
    const { data, error } = await supabase
      .from('products')
      .select(`*, brands(*), categories(*), nutrition_facts(*)`)
      .eq('brands.slug', brandSlug)
      .order('name')

    if (error) throw error
    return (data as ProductWithRelations[]).map(mapProduct)
  },

  // ---- Discovery ----

  getFeaturedProducts: async () => {
    const { data, error } = await supabase
      .from('products')
      .select(`*, brands(*), categories(*), nutrition_facts(*)`)
      .order('added_at', { ascending: false })
      .limit(8)

    if (error) throw error
    return (data as ProductWithRelations[]).map(mapProduct)
  },

  getRecentlyAdded: async (limit = 4) => {
    const { data, error } = await supabase
      .from('products')
      .select(`*, brands(*), categories(*), nutrition_facts(*)`)
      .order('added_at', { ascending: false })
      .limit(limit)

    if (error) throw error
    return (data as ProductWithRelations[]).map(mapProduct)
  },

  getHighSugarProducts: async () => {
    const { data, error } = await supabase
      .from('products')
      .select(`*, brands(*), categories(*), nutrition_facts(*)`)
      .not('nutrition_facts', 'is', null)
      .order('added_at', { ascending: false })

    if (error) throw error
    return (data as ProductWithRelations[])
      .map(mapProduct)
      .filter((p) => assessSugarSeverity(p) === 'high')
  },

  getHighSodiumProducts: async () => {
    const { data, error } = await supabase
      .from('products')
      .select(`*, brands(*), categories(*), nutrition_facts(*)`)
      .not('nutrition_facts', 'is', null)
      .order('added_at', { ascending: false })

    if (error) throw error
    return (data as ProductWithRelations[])
      .map(mapProduct)
      .filter((p) => assessSodiumSeverity(p) === 'high')
  },

  // ---- Search & filtering ----

  searchProducts: async (params) => {
    let query = supabase
      .from('products')
      .select(`*, brands(*), categories(*), nutrition_facts(*)`)

    if (params.search) {
      const q = params.search
      query = query.or(
        `name.ilike.%${q}%,barcode.ilike.%${q}%,brands.name.ilike.%${q}%,categories.name.ilike.%${q}%`,
      )
    }

    if (params.category) {
      query = query.eq('categories.slug', params.category)
    }
    if (params.brand) {
      query = query.eq('brands.slug', params.brand)
    }

    const { data, error } = await query.order('name')

    if (error) throw error

    let products = (data as ProductWithRelations[]).map(mapProduct)

    // Client-side filters requiring computed values
    if (params.sugarLevel) {
      products = products.filter(
        (p) => assessSugarSeverity(p) === params.sugarLevel,
      )
    }
    if (params.sodiumLevel) {
      products = products.filter(
        (p) => assessSodiumSeverity(p) === params.sodiumLevel,
      )
    }
    if (params.calories.min != null) {
      products = products.filter(
        (p) =>
          p.nutrition?.energy.perServing != null &&
          p.nutrition.energy.perServing >= params.calories.min!,
      )
    }
    if (params.calories.max != null) {
      products = products.filter(
        (p) =>
          p.nutrition?.energy.perServing != null &&
          p.nutrition.energy.perServing <= params.calories.max!,
      )
    }

    // Sorting
    const sort = params.sort
    products.sort((a, b) => {
      if (sort === 'name') return a.name.localeCompare(b.name)
      if (sort === 'calories') {
        const av = a.nutrition?.energy.perServing ?? -1
        const bv = b.nutrition?.energy.perServing ?? -1
        return av - bv
      }
      if (sort === 'sugar') {
        const av = a.nutrition?.totalSugar.perServing ?? -1
        const bv = b.nutrition?.totalSugar.perServing ?? -1
        return av - bv
      }
      if (sort === 'sodium') {
        const av = a.nutrition?.sodium.perServing ?? -1
        const bv = b.nutrition?.sodium.perServing ?? -1
        return av - bv
      }
      if (sort === 'added') return b.addedAt.localeCompare(a.addedAt)
      return 0
    })

    return { items: products, total: products.length }
  },

  // ---- Products (write) ----

  createProduct: async (product) => {
    // Resolve brand and category IDs from slugs
    const brand = await supabase
      .from('brands')
      .select('id')
      .eq('slug', product.brandSlug)
      .maybeSingle()
    const category = await supabase
      .from('categories')
      .select('id')
      .eq('slug', product.categorySlug)
      .maybeSingle()

    const { data, error } = await supabase
      .from('products')
      .insert({
        slug: product.slug,
        name: product.name,
        brand_id: brand.data?.id ?? null,
        category_id: category.data?.id ?? null,
        parent_company: product.parentCompany ?? null,
        type: product.type ?? null,
        description: product.description ?? null,
        barcode: product.barcode ?? null,
        pack_size: product.packSize ?? null,
        serving_size: product.servingSize ?? null,
        serving_unit: product.servingUnit ?? null,
        image_url: product.imageUrl ?? null,
        tags: product.tags ?? [],
        veg_status: product.vegStatus ?? null,
        source_url: product.sourceUrl ?? null,
        is_demo: true,
        added_at: new Date().toISOString(),
      })
      .select(`*, brands(*), categories(*), nutrition_facts(*)`)
      .single()

    if (error) throw error
    return mapProduct(data as ProductWithRelations)
  },

  updateProduct: async (id, patch) => {
    const updateData: Record<string, unknown> = {}
    if (patch.name !== undefined) updateData.name = patch.name
    if (patch.description !== undefined) updateData.description = patch.description
    if (patch.barcode !== undefined) updateData.barcode = patch.barcode
    if (patch.packSize !== undefined) updateData.pack_size = patch.packSize
    if (patch.servingSize !== undefined) updateData.serving_size = patch.servingSize
    if (patch.servingUnit !== undefined) updateData.serving_unit = patch.servingUnit
    if (patch.imageUrl !== undefined) updateData.image_url = patch.imageUrl
    if (patch.tags !== undefined) updateData.tags = patch.tags
    if (patch.vegStatus !== undefined) updateData.veg_status = patch.vegStatus
    if (patch.sourceUrl !== undefined) updateData.source_url = patch.sourceUrl
    if (patch.parentCompany !== undefined) updateData.parent_company = patch.parentCompany
    if (patch.type !== undefined) updateData.type = patch.type
    if (patch.brandSlug !== undefined) {
      const brand = await supabase
        .from('brands')
        .select('id')
        .eq('slug', patch.brandSlug)
        .maybeSingle()
      updateData.brand_id = brand.data?.id ?? null
    }
    if (patch.categorySlug !== undefined) {
      const category = await supabase
        .from('categories')
        .select('id')
        .eq('slug', patch.categorySlug)
        .maybeSingle()
      updateData.category_id = category.data?.id ?? null
    }

    const { data, error } = await supabase
      .from('products')
      .update(updateData)
      .eq('id', id)
      .select(`*, brands(*), categories(*), nutrition_facts(*)`)
      .single()

    if (error) throw error
    return mapProduct(data as ProductWithRelations)
  },

  deleteProduct: async (id) => {
    const { error } = await supabase.from('products').delete().eq('id', id)
    if (error) throw error
  },

  // ---- Brands (write) ----

  createBrand: async (brand) => {
    const { data, error } = await supabase
      .from('brands')
      .insert({
        slug: brand.slug,
        name: brand.name,
        logo_url: brand.logoUrl ?? null,
        description: brand.description ?? null,
        is_demo: true,
      })
      .select()
      .single()

    if (error) throw error
    return mapBrand(data as import('@/types/database').Database['public']['Tables']['brands']['Row'])
  },

  updateBrand: async (id, patch) => {
    const updateData: Record<string, unknown> = {}
    if (patch.name !== undefined) updateData.name = patch.name
    if (patch.logoUrl !== undefined) updateData.logo_url = patch.logoUrl
    if (patch.description !== undefined) updateData.description = patch.description

    const { data, error } = await supabase
      .from('brands')
      .update(updateData)
      .eq('id', id)
      .select()
      .single()

    if (error) throw error
    return mapBrand(data as import('@/types/database').Database['public']['Tables']['brands']['Row'])
  },

  deleteBrand: async (id) => {
    const { error } = await supabase.from('brands').delete().eq('id', id)
    if (error) throw error
  },

  // ---- Categories (write) ----

  createCategory: async (category) => {
    const { data, error } = await supabase
      .from('categories')
      .insert({
        slug: category.slug,
        name: category.name,
        description: category.description ?? null,
        is_demo: true,
      })
      .select()
      .single()

    if (error) throw error
    return mapCategory(data as import('@/types/database').Database['public']['Tables']['categories']['Row'])
  },

  updateCategory: async (id, patch) => {
    const updateData: Record<string, unknown> = {}
    if (patch.name !== undefined) updateData.name = patch.name
    if (patch.description !== undefined) updateData.description = patch.description

    const { data, error } = await supabase
      .from('categories')
      .update(updateData)
      .eq('id', id)
      .select()
      .single()

    if (error) throw error
    return mapCategory(data as import('@/types/database').Database['public']['Tables']['categories']['Row'])
  },

  deleteCategory: async (id) => {
    const { error } = await supabase.from('categories').delete().eq('id', id)
    if (error) throw error
  },
}
