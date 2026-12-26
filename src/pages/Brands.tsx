import { Link, useLoaderData } from 'react-router-dom'
import { PageHeader, PageContainer, Breadcrumbs, Grid } from '@/components/layout'
import { EmptyState } from '@/components/products/EmptyState'
import type { Brand } from '@/types'

type BrandsLoaderData = {
  brands: Brand[]
}

export function BrandsPage() {
  const { brands } = useLoaderData<BrandsLoaderData>()

  return (
    <PageContainer>
      <PageHeader
        title="Brands"
        description="Browse products by brand."
      />

      <Breadcrumbs items={[{ label: 'Home', to: '/' }, { label: 'Brands' }]} />

      <div className="space-y-8">
        {brands.length > 0 ? (
          <Grid>
            {brands.map((b: Brand) => (
              <BrandCard key={b.id} brand={b} />
            ))}
          </Grid>
        ) : (
          <EmptyState
            title="No brands available"
            description="There are no brands listed yet."
          />
        )}
      </div>
    </PageContainer>
  )
}

function BrandCard({ brand }: { brand: Brand }) {
  return (
    <Link
      to={`/brands/${brand.slug}`}
      className="group rounded-xl border p-6 hover:bg-accent/50 transition-colors"
    >
      <div className="flex items-center gap-4 mb-3">
        {brand.logoUrl ? (
          <img src={brand.logoUrl} alt={brand.name} className="h-12 w-auto object-contain" />
        ) : (
          <div className="rounded-md bg-primary p-2 text-primary-foreground">
            {brand.name.charAt(0)}
          </div>
        )}
        <div>
          <h3 className="font-semibold">{brand.name}</h3>
          <p className="text-sm text-muted-foreground">
            {brand.productCount} product{brand.productCount !== 1 ? 's' : ''}
          </p>
        </div>
      </div>
      {brand.description && (
        <p className="text-xs text-muted-foreground/80 mt-1">
          {brand.description}
        </p>
      )}
    </Link>
  )
}

export default BrandsPage
