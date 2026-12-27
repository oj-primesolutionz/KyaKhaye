/*
 * Application routes (Phase 1 + 2)
 * --------------------------------
 * All routes are defined here and wired into App.tsx via React Router.
 * Paths use slugs for products, categories, and brands.
 *
 * Loader functions fetch data asynchronously through the DataStore.
 *
 * Store selection (controlled by VITE_USE_DEMO_DATA env var):
 *   - true  (default) → in-memory demo data store  (src/data/store)
 *   - false           → Supabase-backed store      (src/data/supabaseStore)
 *
 * Supabase store is imported lazily (dynamic import) so it — and its
 * dependency src/lib/supabase.ts which throws when env vars are missing —
 * is never loaded unless VITE_USE_DEMO_DATA=false.
 */

import {
  createBrowserRouter,
  type RouteObject,
} from 'react-router-dom'
import Layout from '@/components/layout/Layout'
import { lazy } from 'react'
import { config } from '@/lib/config'
import type { Brand, Category } from '@/types'
import type { DataStore } from '@/data'

const Home = lazy(() => import('@/pages/Home').then((m) => ({ default: m.Home })))
const ProductsPage = lazy(() => import('@/pages/Products').then((m) => ({ default: m.ProductsPage })))
const ProductDetail = lazy(() => import('@/pages/ProductDetail').then((m) => ({ default: m.ProductDetail })))
const CategoriesPage = lazy(() => import('@/pages/Categories').then((m) => ({ default: m.CategoriesPage })))
const CategoryPage = lazy(() => import('@/pages/Category').then((m) => ({ default: m.CategoryPage })))
const BrandsPage = lazy(() => import('@/pages/Brands').then((m) => ({ default: m.BrandsPage })))
const BrandPage = lazy(() => import('@/pages/Brand').then((m) => ({ default: m.BrandPage })))
const About = lazy(() => import('@/pages/About').then((m) => ({ default: m.About })))
const Login = lazy(() => import('@/pages/auth/Login').then((m) => ({ default: m.Login })))
const Signup = lazy(() => import('@/pages/auth/Signup').then((m) => ({ default: m.Signup })))
const AdminDashboard = lazy(() => import('@/pages/admin/Dashboard').then((m) => ({ default: m.AdminDashboard })))
const AdminProducts = lazy(() => import('@/pages/admin/Products').then((m) => ({ default: m.AdminProducts })))
const ProductForm = lazy(() => import('@/pages/admin/ProductForm').then((m) => ({ default: m.ProductForm })))
const AdminBrands = lazy(() => import('@/pages/admin/Brands').then((m) => ({ default: m.AdminBrands })))
const AdminCategories = lazy(() => import('@/pages/admin/Categories').then((m) => ({ default: m.AdminCategories })))
const AdminImport = lazy(() => import('@/pages/admin/Import').then((m) => ({ default: m.AdminImport })))
const AdminLayout = lazy(() => import('@/components/admin/AdminLayout').then((m) => ({ default: m.AdminLayout })))
const RequireAuth = lazy(() => import('@/components/admin/RequireAuth').then((m) => ({ default: m.RequireAuth })))

/* ---------------------------------------------------------------- store resolution */

import { dataStore as demoStore } from '@/data/store'

let supabaseStore: DataStore | null = null

async function resolveDataStore(): Promise<DataStore> {
  if (config.useDemoData) return demoStore
  if (!supabaseStore) {
    const mod = await import('@/data/supabaseStore')
    supabaseStore = mod.dataStore
  }
  return supabaseStore
}

/* ---------------------------------------------------------------- loaders */

export const rootLoader = async () => {
  const ds = await resolveDataStore()
  const [categories, brands] = await Promise.all([
    ds.getCategories(),
    ds.getBrands(),
  ])
  return { categories, brands }
}

export const homeLoader = async () => {
  const ds = await resolveDataStore()
  const [featured, recentlyAdded, highSugar, highSodium, categories, brands, allProducts] =
    await Promise.all([
      ds.getFeaturedProducts(),
      ds.getRecentlyAdded(6),
      ds.getHighSugarProducts(),
      ds.getHighSodiumProducts(),
      ds.getCategories(),
      ds.getBrands(),
      ds.getProducts(),
    ])

  /* ----------------------------------------------------------------
   * Tally the real product count per category / brand from the actual
   * products in the database. The stored `productCount` field on
   * categories / brands can go stale (it is hard-coded to 0 in the
   * Supabase store), and the per-slug filtered getters are unreliable,
   * so we derive the count from the products themselves. Then keep only
   * the top 5 by count so the home carousels surface the most relevant
   * categories and brands.
   * ---------------------------------------------------------------- */

  const categoryCounts = new Map<string, number>()
  for (const p of allProducts) {
    categoryCounts.set(p.categorySlug, (categoryCounts.get(p.categorySlug) ?? 0) + 1)
  }
  const brandCounts = new Map<string, number>()
  for (const p of allProducts) {
    brandCounts.set(p.brandSlug, (brandCounts.get(p.brandSlug) ?? 0) + 1)
  }

  const topCategories = categories
    .map((c) => ({ ...c, productCount: categoryCounts.get(c.slug) ?? 0 }))
    .sort((a, b) => b.productCount - a.productCount)
    .slice(0, 5)

  const topBrands = brands
    .map((b) => ({ ...b, productCount: brandCounts.get(b.slug) ?? 0 }))
    .sort((a, b) => b.productCount - a.productCount)
    .slice(0, 5)

  return {
    featured,
    recentlyAdded,
    highSugar,
    highSodium,
    categories: topCategories,
    brands: topBrands,
  }
}

export const productsLoader = async () => {
  const ds = await resolveDataStore()
  const [products, categories, brands] = await Promise.all([
    ds.getProducts(),
    ds.getCategories(),
    ds.getBrands(),
  ])
  return {
    products,
    categories: categories.map((c: Category) => ({ label: c.name, value: c.slug })),
    brands: brands.map((b: Brand) => ({ label: b.name, value: b.slug })),
  }
}

export const productLoader = async ({ params }: { params: { slug?: string } }) => {
  const ds = await resolveDataStore()
  if (!params.slug) return { product: null, related: [] }
  const [product, related] = await Promise.all([
    ds.getProductBySlug(params.slug),
    ds.getRelatedProducts(params.slug, 4),
  ])
  return { product, related }
}

export const categoriesLoader = async () => {
  const ds = await resolveDataStore()
  const categories = await ds.getCategories()
  return { categories }
}

export const categoryLoader = async ({ params }: { params: { slug?: string } }) => {
  const ds = await resolveDataStore()
  if (!params.slug) return { category: null, products: [] }
  const [category, products] = await Promise.all([
    ds.getCategoryBySlug(params.slug),
    ds.getProductsForCategory(params.slug),
  ])
  return { category, products }
}

export const brandsLoader = async () => {
  const ds = await resolveDataStore()
  const brands = await ds.getBrands()
  return { brands }
}

export const brandLoader = async ({ params }: { params: { slug?: string } }) => {
  const ds = await resolveDataStore()
  if (!params.slug) return { brand: null, products: [] }
  const [brand, products] = await Promise.all([
    ds.getBrandBySlug(params.slug),
    ds.getProductsForBrand(params.slug),
  ])
  return { brand, products }
}

export const aboutLoader = async () => {
  const ds = await resolveDataStore()
  const featured = await ds.getFeaturedProducts()
  return { featured }
}

/* ---------------------------------------------------------------- admin loaders */

export const adminDashboardLoader = async () => {
  const ds = await resolveDataStore()
  const [products, brands, categories] = await Promise.all([
    ds.getProducts(),
    ds.getBrands(),
    ds.getCategories(),
  ])
  const highSugar = await ds.getHighSugarProducts()
  const highSodium = await ds.getHighSodiumProducts()
  return {
    stats: {
      totalProducts: products.length,
      totalBrands: brands.length,
      totalCategories: categories.length,
      highSugar: highSugar.length,
      highSodium: highSodium.length,
      recentProducts: [...products]
        .sort((a, b) => b.addedAt.localeCompare(a.addedAt))
        .slice(0, 6),
    },
  }
}

export const adminProductsLoader = async () => {
  const ds = await resolveDataStore()
  const products = await ds.getProducts()
  return { products }
}

export const adminBrandsLoader = async () => {
  const ds = await resolveDataStore()
  const brands = await ds.getBrands()
  return { brands }
}

export const adminCategoriesLoader = async () => {
  const ds = await resolveDataStore()
  const categories = await ds.getCategories()
  return { categories }
}

/* ---------------------------------------------------------------- routes */

export const routes: RouteObject[] = [
  {
    path: '/',
    element: <Layout></Layout>,
    children: [
      {
        index: true,
        element: <Home />,
        loader: homeLoader,
      },
      {
        path: 'products',
        element: <ProductsPage />,
        loader: productsLoader,
      },
      {
        path: 'products/:slug',
        element: <ProductDetail />,
        loader: productLoader,
      },
      {
        path: 'categories',
        element: <CategoriesPage />,
        loader: categoriesLoader,
      },
      {
        path: 'categories/:slug',
        element: <CategoryPage />,
        loader: categoryLoader,
      },
      {
        path: 'brands',
        element: <BrandsPage />,
        loader: brandsLoader,
      },
      {
        path: 'brands/:slug',
        element: <BrandPage />,
        loader: brandLoader,
      },
      {
        path: 'about',
        element: <About />,
        loader: aboutLoader,
      },
    ],
  },
  {
    path: 'auth',
    children: [
      {
        path: 'login',
        element: <Login />,
      },
      {
        path: 'signup',
        element: <Signup />,
      },
    ],
  },
  {
    path: 'admin',
    element: <RequireAuth><AdminLayout /></RequireAuth>,
    loader: adminDashboardLoader,
    children: [
      {
        index: true,
        element: <AdminDashboard />,
      },
      {
        path: 'products',
        element: <AdminProducts />,
        loader: adminProductsLoader,
      },
      {
        path: 'products/new',
        element: <ProductForm mode="create" />,
      },
      {
        path: 'products/:id/edit',
        element: <ProductForm mode="edit" />,
      },
      {
        path: 'brands',
        element: <AdminBrands />,
        loader: adminBrandsLoader,
      },
      {
        path: 'brands/new',
        element: <div>Brand form coming soon</div>,
      },
      {
        path: 'brands/:id/edit',
        element: <div>Brand edit coming soon</div>,
      },
      {
        path: 'categories',
        element: <AdminCategories />,
        loader: adminCategoriesLoader,
      },
      {
        path: 'categories/new',
        element: <div>Category form coming soon</div>,
      },
      {
        path: 'categories/:id/edit',
        element: <div>Category edit coming soon</div>,
      },
      {
        path: 'import',
        element: <AdminImport />,
      },
    ],
  },
]

export const router = createBrowserRouter(routes)
