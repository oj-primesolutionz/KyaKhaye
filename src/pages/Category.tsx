import { Link, useLoaderData } from 'react-router-dom'
import { PageHeader, PageContainer, Breadcrumbs, Grid, SectionTitle } from '@/components/layout'
import { ProductCard } from '@/components/products/ProductCard'
import { EmptyState } from '@/components/products/EmptyState'
import { Button } from '@/components/ui/button'
import type { Category } from '@/types'
import type { Product } from '@/types'

type CategoryLoaderData = {
  category: Category | null
  products: Product[]
}

export function CategoryPage() {
  const { category, products } = useLoaderData<CategoryLoaderData>()

  if (!category) {
    return (
      <PageContainer>
        <PageHeader title="Category not found" />
        <Link to="/categories">
          <Button variant="outline">Back to categories</Button>
        </Link>
      </PageContainer>
    )
  }

  return (
    <PageContainer>
      <PageHeader
        title={category.name}
        description={category.description ?? `Browse ${category.productCount} products in the ${category.name} category.`}
        action={
          <Link to="/products">
            <Button variant="outline">All products</Button>
          </Link>
        }
      />

      <Breadcrumbs
        items={[
          { label: 'Home', to: '/' },
          { label: 'Categories', to: '/categories' },
          { label: category.name },
        ]}
      />

      <div className="space-y-8">
        <div className="rounded-xl border bg-secondary p-6">
          <p className="text-sm text-muted-foreground">
            {category.productCount} product{category.productCount !== 1 ? 's' : ''}
          </p>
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
            title="No products in this category"
            description="There are no products listed under this category yet."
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

export default CategoryPage
