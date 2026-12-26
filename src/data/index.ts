/*
 * Data-access layer (Phase 1: local demo data | Phase 2: Supabase | Phase 4: Admin writes)
 * --------------------------------------------------------------
 * All data access goes through this thin interface so the UI never imports
 * demo files or Supabase directly. All methods return Promises so the same
 * interface works for both local and Supabase implementations.
 *
 * Phase 1: src/data/store.ts — in-memory (synchronous, wrapped in Promise.resolve)
 * Phase 2: src/data/supabaseStore.ts — Supabase (asynchronous)
 * Phase 4: write methods added for admin CRUD (create/update/delete)
 */

import type {
  Product,
  Brand,
  Category,
  FilterParams,
} from '@/types'

export interface DataStore {
  // ---- Products (read) ----
  getProducts: () => Promise<Product[]>
  getProductBySlug: (slug: string) => Promise<Product | null>
  getProductById: (id: string) => Promise<Product | null>
  getRelatedProducts: (productId: string, limit?: number) => Promise<Product[]>

  // ---- Products (write) ----
  createProduct: (
    product: Omit<Product, 'id' | 'addedAt' | 'isDemo'>,
  ) => Promise<Product>
  updateProduct: (id: string, patch: Partial<Product>) => Promise<Product>
  deleteProduct: (id: string) => Promise<void>

  // ---- Filters / discovery (read) ----
  getCategories: () => Promise<Category[]>
  getBrands: () => Promise<Brand[]>
  getCategoryBySlug: (slug: string) => Promise<Category | null>
  getBrandBySlug: (slug: string) => Promise<Brand | null>
  getProductsForCategory: (categorySlug: string) => Promise<Product[]>
  getProductsForBrand: (brandSlug: string) => Promise<Product[]>
  getFeaturedProducts: () => Promise<Product[]>
  getRecentlyAdded: (limit?: number) => Promise<Product[]>
  getHighSugarProducts: () => Promise<Product[]>
  getHighSodiumProducts: () => Promise<Product[]>

  // ---- Brands (write) ----
  createBrand: (
    brand: Omit<Brand, 'id' | 'productCount' | 'isDemo'>,
  ) => Promise<Brand>
  updateBrand: (id: string, patch: Partial<Brand>) => Promise<Brand>
  deleteBrand: (id: string) => Promise<void>

  // ---- Categories (write) ----
  createCategory: (
    category: Omit<Category, 'id' | 'productCount' | 'isDemo'>,
  ) => Promise<Category>
  updateCategory: (id: string, patch: Partial<Category>) => Promise<Category>
  deleteCategory: (id: string) => Promise<void>

  // ---- Search & filtering ----
  searchProducts: (
    params: FilterParams,
  ) => Promise<{ items: Product[]; total: number }>
}
