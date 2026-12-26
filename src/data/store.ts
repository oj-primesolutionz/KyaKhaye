/*
 * Data-access layer implementation (Phase 1: local demo data | Phase 4: Admin writes)
 * ----------------------------------------------------------
 * Backed by src/data/demo.ts. All methods return Promises so this
 * implementation matches the async DataStore interface.
 *
 * Write methods operate on the in-memory DEMO_PRODUCTS / DEMO_BRANDS /
 * DEMO_CATEGORIES arrays. These are demo-only: changes are not persisted
 * across page reloads. Supabase persistence is implemented in supabaseStore.ts.
 */

import type {
  Product,
  Brand,
  Category,
} from '@/types'
import type { DataStore } from './index'
import {
  DEMO_PRODUCTS,
  DEMO_CATEGORIES,
  DEMO_BRANDS,
  DEMO_PRODUCTS_BY_ID,
  DEMO_PRODUCTS_BY_SLUG,
  DEMO_BRANDS_BY_SLUG,
  DEMO_CATEGORIES_BY_SLUG,
} from './demo'

const iso = () => new Date().toISOString()

const sugarSeverity = (p: Product): 'ok' | 'moderate' | 'high' | null => {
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

const sodiumSeverity = (p: Product): 'ok' | 'moderate' | 'high' | null => {
  if (!p.nutrition) return null
  const v = p.nutrition.sodium.perServing
  if (v == null) return null
  if (v >= 600) return 'high'
  if (v >= 300) return 'moderate'
  return 'ok'
}

/* ---------------------------------------------------------------- helpers */

function slugify(name: string): string {
  return name
    .toLowerCase()
    .replace(/[^a-z0-9]+/g, '-')
    .replace(/-+/g, '-')
    .replace(/^-|-$/g, '')
}

function uniqueSlug(base: string, existing: string[]): string {
  let slug = base
  let i = 1
  while (existing.includes(slug)) {
    slug = `${base}-${i}`
    i++
  }
  return slug
}

/* ---------------------------------------------------------------- store */

export const dataStore: DataStore = {
  // ---- Products (read) ----

  getProducts: () => Promise.resolve([...DEMO_PRODUCTS]),

  getProductBySlug: (slug: string) =>
    Promise.resolve(DEMO_PRODUCTS_BY_SLUG.get(slug) ?? null),

  getProductById: (id: string) =>
    Promise.resolve(DEMO_PRODUCTS_BY_ID.get(id) ?? null),

  getRelatedProducts: (productId, limit = 4) => {
    const product = DEMO_PRODUCTS_BY_ID.get(productId)
    if (!product) return Promise.resolve([])
    return Promise.resolve(
      DEMO_PRODUCTS.filter(
        (p) =>
          p.id !== productId &&
          p.categorySlug === product.categorySlug &&
          p.brandSlug !== product.brandSlug,
      ).slice(0, limit),
    )
  },

  // ---- Products (write) ----

  createProduct: (product) => {
    const existingSlugs = DEMO_PRODUCTS.map((p) => p.slug)
    const slug = uniqueSlug(slugify(product.name), existingSlugs)
    const newProduct: Product = {
      ...product,
      id: `p-${Date.now()}`,
      slug,
      addedAt: iso(),
      isDemo: true,
      nutrition: product.nutrition ?? null,
      ingredients: product.ingredients ?? null,
      allergens: product.allergens ?? [],
      source: product.source ?? 'Admin import',
      sourceUrl: product.sourceUrl ?? null,
      lastVerified: product.lastVerified ?? null,
    }
    DEMO_PRODUCTS.push(newProduct)
    DEMO_PRODUCTS_BY_ID.set(newProduct.id, newProduct)
    DEMO_PRODUCTS_BY_SLUG.set(newProduct.slug, newProduct)
    return Promise.resolve(newProduct)
  },

  updateProduct: (id, patch) => {
    const idx = DEMO_PRODUCTS.findIndex((p) => p.id === id)
    if (idx === -1) {
      return Promise.reject(new Error(`Product not found: ${id}`))
    }
    const updated = { ...DEMO_PRODUCTS[idx], ...patch }
    DEMO_PRODUCTS[idx] = updated
    DEMO_PRODUCTS_BY_ID.set(id, updated)
    if (patch.slug) DEMO_PRODUCTS_BY_SLUG.set(patch.slug, updated)
    return Promise.resolve(updated)
  },

  deleteProduct: (id) => {
    const idx = DEMO_PRODUCTS.findIndex((p) => p.id === id)
    if (idx === -1) {
      return Promise.reject(new Error(`Product not found: ${id}`))
    }
    const removed = DEMO_PRODUCTS.splice(idx, 1)[0]
    DEMO_PRODUCTS_BY_ID.delete(id)
    DEMO_PRODUCTS_BY_SLUG.delete(removed.slug)
    return Promise.resolve()
  },

  // ---- Categories ----

  getCategories: () => Promise.resolve([...DEMO_CATEGORIES]),

  getBrands: () => Promise.resolve([...DEMO_BRANDS]),

  getCategoryBySlug: (slug: string) =>
    Promise.resolve(DEMO_CATEGORIES_BY_SLUG.get(slug) ?? null),

  getBrandBySlug: (slug: string) =>
    Promise.resolve(DEMO_BRANDS_BY_SLUG.get(slug) ?? null),

  getProductsForCategory: (categorySlug: string) =>
    Promise.resolve(
      DEMO_PRODUCTS.filter((p) => p.categorySlug === categorySlug),
    ),

  getProductsForBrand: (brandSlug: string) =>
    Promise.resolve(DEMO_PRODUCTS.filter((p) => p.brandSlug === brandSlug)),

  // ---- Categories (write) ----

  createCategory: (category) => {
    const existingSlugs = DEMO_CATEGORIES.map((c) => c.slug)
    const slug = uniqueSlug(slugify(category.name), existingSlugs)
    const newCategory: Category = {
      ...category,
      id: `c-${Date.now()}`,
      slug,
      productCount: 0,
      isDemo: true,
    }
    DEMO_CATEGORIES.push(newCategory)
    DEMO_CATEGORIES_BY_SLUG.set(newCategory.slug, newCategory)
    return Promise.resolve(newCategory)
  },

  updateCategory: (id, patch) => {
    const idx = DEMO_CATEGORIES.findIndex((c) => c.id === id)
    if (idx === -1) {
      return Promise.reject(new Error(`Category not found: ${id}`))
    }
    const updated = { ...DEMO_CATEGORIES[idx], ...patch }
    DEMO_CATEGORIES[idx] = updated
    DEMO_CATEGORIES_BY_SLUG.set(updated.slug, updated)
    return Promise.resolve(updated)
  },

  deleteCategory: (id) => {
    const idx = DEMO_CATEGORIES.findIndex((c) => c.id === id)
    if (idx === -1) {
      return Promise.reject(new Error(`Category not found: ${id}`))
    }
    const removed = DEMO_CATEGORIES.splice(idx, 1)[0]
    DEMO_CATEGORIES_BY_SLUG.delete(removed.slug)
    return Promise.resolve()
  },

  // ---- Brands ----

  getFeaturedProducts: () => {
    const highSugarOrSodium = DEMO_PRODUCTS.filter(
      (p) => sugarSeverity(p) === 'high' || sodiumSeverity(p) === 'high',
    )
    return Promise.resolve(
      highSugarOrSodium.length > 0
        ? highSugarOrSodium.slice(0, 4)
        : DEMO_PRODUCTS.slice(0, 4),
    )
  },

  getRecentlyAdded: (limit = 4) =>
    Promise.resolve(
      [...DEMO_PRODUCTS]
        .sort((a, b) => b.addedAt.localeCompare(a.addedAt))
        .slice(0, limit),
    ),

  getHighSugarProducts: () =>
    Promise.resolve(DEMO_PRODUCTS.filter((p) => sugarSeverity(p) === 'high')),

  getHighSodiumProducts: () =>
    Promise.resolve(
      DEMO_PRODUCTS.filter((p) => sodiumSeverity(p) === 'high'),
    ),

  // ---- Brands (write) ----

  createBrand: (brand) => {
    const existingSlugs = DEMO_BRANDS.map((b) => b.slug)
    const slug = uniqueSlug(slugify(brand.name), existingSlugs)
    const newBrand: Brand = {
      ...brand,
      id: `b-${Date.now()}`,
      slug,
      productCount: 0,
      isDemo: true,
    }
    DEMO_BRANDS.push(newBrand)
    DEMO_BRANDS_BY_SLUG.set(newBrand.slug, newBrand)
    return Promise.resolve(newBrand)
  },

  updateBrand: (id, patch) => {
    const idx = DEMO_BRANDS.findIndex((b) => b.id === id)
    if (idx === -1) {
      return Promise.reject(new Error(`Brand not found: ${id}`))
    }
    const updated = { ...DEMO_BRANDS[idx], ...patch }
    DEMO_BRANDS[idx] = updated
    DEMO_BRANDS_BY_SLUG.set(updated.slug, updated)
    return Promise.resolve(updated)
  },

  deleteBrand: (id) => {
    const idx = DEMO_BRANDS.findIndex((b) => b.id === id)
    if (idx === -1) {
      return Promise.reject(new Error(`Brand not found: ${id}`))
    }
    const removed = DEMO_BRANDS.splice(idx, 1)[0]
    DEMO_BRANDS_BY_SLUG.delete(removed.slug)
    return Promise.resolve()
  },

  // ---- Search & filtering ----

  searchProducts: async (params) => {
    let result = [...DEMO_PRODUCTS]

    if (params.search) {
      const q = params.search.toLowerCase()
      result = result.filter(
        (p) =>
          p.name.toLowerCase().includes(q) ||
          p.brand.toLowerCase().includes(q) ||
          (p.barcode && p.barcode.includes(q)) ||
          (p.ingredients && p.ingredients.toLowerCase().includes(q)),
      )
    }
    if (params.category) {
      result = result.filter((p) => p.categorySlug === params.category)
    }
    if (params.brand) {
      result = result.filter((p) => p.brandSlug === params.brand)
    }
    if (params.sugarLevel) {
      result = result.filter((p) => sugarSeverity(p) === params.sugarLevel)
    }
    if (params.sodiumLevel) {
      result = result.filter((p) => sodiumSeverity(p) === params.sodiumLevel)
    }
    if (params.calories.min != null) {
      result = result.filter(
        (p) =>
          p.nutrition?.energy.perServing != null &&
          p.nutrition.energy.perServing >= params.calories.min!,
      )
    }
    if (params.calories.max != null) {
      result = result.filter(
        (p) =>
          p.nutrition?.energy.perServing != null &&
          p.nutrition.energy.perServing <= params.calories.max!,
      )
    }

    const sort = params.sort
    result.sort((a, b) => {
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

    return { items: result, total: result.length }
  },
}
