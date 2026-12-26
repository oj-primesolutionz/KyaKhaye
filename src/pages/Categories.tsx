import { Link, useLoaderData } from 'react-router-dom'
import { PageHeader, PageContainer, Breadcrumbs, Grid } from '@/components/layout'
import { EmptyState } from '@/components/products/EmptyState'
import type { Category } from '@/types'

type CategoriesLoaderData = {
  categories: Category[]
}

export function CategoriesPage() {
  const { categories } = useLoaderData<CategoriesLoaderData>()

  return (
    <PageContainer>
      <PageHeader
        title="Categories"
        description="Browse products by category."
      />

      <Breadcrumbs items={[{ label: 'Home', to: '/' }, { label: 'Categories' }]} />

      <div className="space-y-8">
        {categories.length > 0 ? (
          <Grid>
            {categories.map((c: Category) => (
              <CategoryCard key={c.id} category={c} />
            ))}
          </Grid>
        ) : (
          <EmptyState
            title="No categories available"
            description="There are no categories listed yet."
          />
        )}
      </div>
    </PageContainer>
  )
}

function CategoryCard({ category }: { category: Category }) {
  return (
    <Link
      to={`/categories/${category.slug}`}
      className="group rounded-xl border p-6 hover:bg-accent/50 transition-colors"
    >
      <h3 className="font-semibold">{category.name}</h3>
      <p className="text-sm text-muted-foreground mt-1">
        {category.productCount} product{category.productCount !== 1 ? 's' : ''}
      </p>
      {category.description && (
        <p className="text-xs text-muted-foreground mt-3">
          {category.description}
        </p>
      )}
    </Link>
  )
}

export default CategoriesPage
