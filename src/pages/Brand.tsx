import { Link, useLoaderData } from 'react-router-dom'
import { PageHeader, PageContainer, Breadcrumbs, Grid, SectionTitle } from '@/components/layout'
import { ProductCard } from '@/components/products/ProductCard'
import { EmptyState } from '@/components/products/EmptyState'
import { Button } from '@/components/ui/button'
import type { Brand } from '@/types'
import type { Product } from '@/types'

type BrandLoaderData = {
  brand: Brand | null
  products: Product[]
}

export function BrandPage() {
  const { brand, products } = useLoaderData<BrandLoaderData>()

  if (!brand) {
    return (
      <PageContainer>
        <PageHeader title="Brand not found" />
        <Link to="/brands">
          <Button variant="outline">Back to brands</Button>
        </Link>
      </PageContainer>
    )
  }

  return (
    <PageContainer>
      <PageHeader
        title={brand.name}
        description={brand.description ?? `Browse ${brand.productCount} products from ${brand.name}.`}
        action={
          <Link to="/products">
            <Button variant="outline">All products</Button>
          </Link>
        }
      />

      <Breadcrumbs
        items={[
          { label: 'Home', to: '/' },
          { label: 'Brands', to: '/brands' },
          { label: brand.name },
        ]}
      />

      <div className="space-y-8">
        <div className="flex items-center gap-4 rounded-xl border bg-secondary p-6">
          {brand.logoUrl ? (
            <img src={brand.logoUrl} alt={brand.name} className="h-12 w-auto object-contain" />
          ) : (
            <div className="rounded-md bg-primary p-2 text-primary-foreground">
              {brand.name.charAt(0)}
            </div>
          )}
          <div>
            <p className="text-sm text-muted-foreground">
              {brand.productCount} product{brand.productCount !== 1 ? 's' : ''}
            </p>
            {brand.description && (
              <p className="text-xs text-muted-foreground/80 mt-1">{brand.description}</p>
            )}
          </div>
        </div>

        {products.length > 0 ? (
          <div>
            <SectionTitle>Products</SectionTitle>
            <Grid>
              {products.map((p: Product) => (
                <ProductCard key={p.id} product={p} />
              ))}
            </Grid>
          </div>
        ) : (
          <EmptyState
            title="No products from this brand"
            description="There are no products listed from this brand yet."
            action={
              <Link to="/products">
                <Button variant="outline">Browse all products</Button>
              </Link>
            }
          />
        )}
      </div>
    </PageContainer>
  )
}

export default BrandPage
