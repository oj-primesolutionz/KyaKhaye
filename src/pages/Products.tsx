import { useState, useMemo, useTransition } from 'react'
import { useSearchParams, Link, useLoaderData } from 'react-router-dom'
import { Grid, PageHeader, PageContainer, Breadcrumbs } from '@/components/layout'
import { ProductCard } from '@/components/products/ProductCard'
import { EmptySearch } from '@/components/products/EmptyState'
import { FiltersPanel } from '@/components/filters/FiltersPanel'
import { FilterChip } from '@/components/filters/FiltersPanel'
import type { Product, FilterParams } from '@/types'

type ProductsLoaderData = {
  products: Product[]
  categories: { label: string; value: string }[]
  brands: { label: string; value: string }[]
}

const DEFAULT_PARAMS: FilterParams = {
  search: '',
  category: '',
  brand: '',
  sugarLevel: '',
  sodiumLevel: '',
  calories: { min: null, max: null },
  sort: 'name',
}

export function ProductsPage() {
  const { products, categories, brands } =
    useLoaderData<ProductsLoaderData>()

  const [searchParams] = useSearchParams()
  const [localParams, setLocalParams] = useState<FilterParams>(() => ({
    search: searchParams.get('q') ?? '',
    category: searchParams.get('category') ?? '',
    brand: searchParams.get('brand') ?? '',
    sugarLevel: (searchParams.get('sugarLevel') as any) ?? '',
    sodiumLevel: (searchParams.get('sodiumLevel') as any) ?? '',
    calories: {
      min: searchParams.get('calMin') ? Number(searchParams.get('calMin')) : null,
      max: searchParams.get('calMax') ? Number(searchParams.get('calMax')) : null,
    },
    sort: (searchParams.get('sort') as any) ?? 'name',
  }))

  const [, startTransition] = useTransition()

  const handleParamsChange = (next: Partial<FilterParams>) => {
    startTransition(() => {
      setLocalParams((prev) => ({ ...prev, ...next }))
    })
  }

  const handleClearAll = () => {
    setLocalParams(DEFAULT_PARAMS)
  }

  const filtered = useMemo(() => {
    let result = [...products]

    if (localParams.search) {
      const q = localParams.search.toLowerCase()
      result = result.filter(
        (p) =>
          p.name.toLowerCase().includes(q) ||
          p.brand.toLowerCase().includes(q) ||
          (p.barcode && p.barcode.includes(q)) ||
          (p.ingredients && p.ingredients.toLowerCase().includes(q)),
      )
    }
    if (localParams.category) {
      result = result.filter((p) => p.categorySlug === localParams.category)
    }
    if (localParams.brand) {
      result = result.filter((p) => p.brandSlug === localParams.brand)
    }
    if (localParams.sugarLevel) {
      result = result.filter(
        (p) =>
          p.nutrition &&
          assessSugar(p) === localParams.sugarLevel,
      )
    }
    if (localParams.sodiumLevel) {
      result = result.filter(
        (p) =>
          p.nutrition &&
          assessSodium(p) === localParams.sodiumLevel,
      )
    }
    if (localParams.calories.min != null) {
      result = result.filter(
        (p) =>
          p.nutrition?.energy.perServing != null &&
          p.nutrition.energy.perServing >= localParams.calories.min!,
      )
    }
    if (localParams.calories.max != null) {
      result = result.filter(
        (p) =>
          p.nutrition?.energy.perServing != null &&
          p.nutrition.energy.perServing <= localParams.calories.max!,
      )
    }

    const sort = localParams.sort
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

    return result
  }, [products, localParams])

  const activeCount =
    (localParams.search ? 1 : 0) +
    (localParams.category ? 1 : 0) +
    (localParams.brand ? 1 : 0) +
    (localParams.sugarLevel ? 1 : 0) +
    (localParams.sodiumLevel ? 1 : 0) +
    (localParams.calories.min != null ? 1 : 0) +
    (localParams.calories.max != null ? 1 : 0)

  return (
    <PageContainer>
      <PageHeader
        title="Explore Products"
        description={`Browse ${products.length} products. Use filters to narrow by category, brand, sugar, sodium, and calories.`}
        action={
          <div className="flex items-center gap-2">
            <Link to="/products?sort=added" className="text-sm text-primary hover:underline">
              Recently added
            </Link>
          </div>
        }
      />

      <Breadcrumbs items={[{ label: 'Home', to: '/' }, { label: 'Products' }]} />

      <div className="grid grid-cols-1 lg:grid-cols-12 gap-6 lg:gap-0">
        <div className="lg:col-span-3">
          <FiltersPanel
            params={localParams}
            onParamsChange={handleParamsChange}
            activeCount={activeCount}
            categories={categories}
            brands={brands}
            onClearAll={handleClearAll}
          />
        </div>

        <div className="lg:col-span-9">
          <div className="flex flex-col lg:flex-row lg:items-center justify-between gap-4 mb-6">
            <div>
              <h2 className="text-lg font-semibold">
                {filtered.length} result{filtered.length !== 1 ? 's' : ''}
              </h2>
              {activeCount > 0 && (
                <div className="flex flex-wrap gap-2 mt-2">
                  {localParams.search && (
                    <FilterChip
                      label={`Search: "${localParams.search}"`}
                      onRemove={() => handleParamsChange({ search: '' })}
                    />
                  )}
                  {localParams.category && (
                    <FilterChip
                      label={`Category: ${categories.find((c) => c.value === localParams.category)?.label || localParams.category}`}
                      onRemove={() => handleParamsChange({ category: '' })}
                    />
                  )}
                  {localParams.brand && (
                    <FilterChip
                      label={`Brand: ${brands.find((b) => b.value === localParams.brand)?.label || localParams.brand}`}
                      onRemove={() => handleParamsChange({ brand: '' })}
                    />
                  )}
                  {localParams.sugarLevel && (
                    <FilterChip
                      label={`Sugar: ${localParams.sugarLevel}`}
                      onRemove={() => handleParamsChange({ sugarLevel: '' })}
                    />
                  )}
                  {localParams.sodiumLevel && (
                    <FilterChip
                      label={`Sodium: ${localParams.sodiumLevel}`}
                      onRemove={() => handleParamsChange({ sodiumLevel: '' })}
                    />
                  )}
                </div>
              )}
            </div>
            <div className="flex items-center gap-2">
              <span className="text-sm text-muted-foreground">Sort:</span>
              <button
                onChange={() => {}}
                className="hidden"
                aria-hidden="true"
              />
            </div>
          </div>

          {filtered.length === 0 ? (
            <EmptySearch />
          ) : (
            <Grid>
              {filtered.map((p) => (
                <ProductCard key={p.id} product={p} showAssessment />
              ))}
            </Grid>
          )}
        </div>
      </div>
    </PageContainer>
  )
}

function assessSugar(p: Product): 'ok' | 'moderate' | 'high' | null {
  if (!p.nutrition) return null
  const v = p.nutrition.freeSugar.perServing ?? p.nutrition.addedSugar.perServing ?? p.nutrition.totalSugar.perServing
  if (v == null) return null
  if (v >= 20) return 'high'
  if (v >= 10) return 'moderate'
  return 'ok'
}

function assessSodium(p: Product): 'ok' | 'moderate' | 'high' | null {
  if (!p.nutrition) return null
  const v = p.nutrition.sodium.perServing
  if (v == null) return null
  if (v >= 600) return 'high'
  if (v >= 300) return 'moderate'
  return 'ok'
}

export default ProductsPage
