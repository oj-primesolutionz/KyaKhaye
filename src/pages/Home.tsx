import { Link } from 'react-router-dom'
import { Flame, Droplets, ShoppingBag, Truck } from 'lucide-react'
import { useLoaderData } from 'react-router-dom'
import { cn } from '@/lib/utils'
import { PageHeader, PageContainer, Grid, SectionTitle } from '@/components/layout'
import { ProductCard } from '@/components/products/ProductCard'
import { EmptyState } from '@/components/products/EmptyState'
import { Button } from '@/components/ui/button'
import type { Product } from '@/types'

type HomeLoaderData = {
  featured: Product[]
  recentlyAdded: Product[]
  highSugar: Product[]
  highSodium: Product[]
}

export function Home() {
  const { featured, recentlyAdded, highSugar, highSodium } =
    useLoaderData<HomeLoaderData>()

  return (
    <PageContainer>
      <PageHeader
        title="HealthCatalog"
        description="Know what you eat. A searchable catalogue of packaged foods and beverages with transparent nutrition and health-assessment information."
        action={
          <Link to="/products">
            <Button>Explore products</Button>
          </Link>
        }
      />

      <div className="space-y-12">
        {/* Quick stats / callouts */}
        <div className="grid gap-4 sm:grid-cols-2 lg:grid-cols-4">
          <StatCard
            icon={Flame}
            label="High sugar"
            count={highSugar.length}
            to="/products?sugarLevel=high"
          />
          <StatCard
            icon={Droplets}
            label="High sodium"
            count={highSodium.length}
            to="/products?sodiumLevel=high"
          />
          <StatCard
            icon={ShoppingBag}
            label="Total products"
            count={featured.length + recentlyAdded.length}
            to="/products"
          />
          <StatCard
            icon={Truck}
            label="Demo dataset"
            count={1}
            to="/about"
          />
        </div>

        {/* Quick access flags */}
        <div className="grid gap-6 sm:grid-cols-2 lg:grid-cols-3">
          <QuickAccessCard
            title="High sugar products"
            description={highSugar.length === 0 ? 'None in dataset' : `${highSugar.length} products flagged`}
            icon={Flame}
            to="/products?sugarLevel=high"
            variant="high"
          />
          <QuickAccessCard
            title="High sodium products"
            description={highSodium.length === 0 ? 'None in dataset' : `${highSodium.length} products flagged`}
            icon={Droplets}
            to="/products?sodiumLevel=high"
            variant="high"
          />
          <QuickAccessCard
            title="All products"
            description="Browse the full catalogue"
            icon={ShoppingBag}
            to="/products"
            variant="default"
          />
        </div>

        {/* Featured */}
        {featured.length > 0 && (
          <section>
            <div className="flex items-center justify-between mb-4">
              <SectionTitle>Featured</SectionTitle>
              <Link to="/products" className="text-sm text-primary hover:underline">
                View all
              </Link>
            </div>
            <Grid>
              {featured.map((p) => (
                <ProductCard key={p.id} product={p} />
              ))}
            </Grid>
          </section>
        )}

        {/* Recently added */}
        {recentlyAdded.length > 0 && (
          <section>
            <div className="flex items-center justify-between mb-4">
              <SectionTitle>Recently added</SectionTitle>
              <Link to="/products" className="text-sm text-primary hover:underline">
                View all
              </Link>
            </div>
            <Grid>
              {recentlyAdded.map((p) => (
                <ProductCard key={p.id} product={p} />
              ))}
            </Grid>
          </section>
        )}

        {featured.length === 0 && recentlyAdded.length === 0 && (
          <EmptyState
            title="No products available"
            description="The demo dataset is not loaded yet. Check back soon."
          />
        )}
      </div>
    </PageContainer>
  )
}

function StatCard({
  icon: Icon,
  label,
  count,
  to,
}: {
  icon: React.ElementType
  label: string
  count: number
  to: string
}) {
  return (
    <Link to={to} className="rounded-xl border bg-card p-4 hover:shadow-md transition-shadow">
      <div className="flex items-center gap-3">
        <div className="rounded-lg bg-primary/10 p-2 text-primary">
          <Icon className="w-5 h-5" />
        </div>
        <div>
          <div className="text-lg font-semibold">{count}</div>
          <div className="text-xs text-muted-foreground">{label}</div>
        </div>
      </div>
    </Link>
  )
}

function QuickAccessCard({
  title,
  description,
  icon: Icon,
  to,
  variant,
}: {
  title: string
  description: string
  icon: React.ElementType
  to: string
  variant: 'default' | 'high'
}) {
  const isHigh = variant === 'high'
  return (
    <Link
      to={to}
      className={cn(
        'flex flex-col gap-3 rounded-xl border p-5 transition-colors hover:bg-accent/50',
        isHigh ? 'border-red-100 hover:border-red-200' : 'border-border hover:border-border',
      )}
    >
      <div className={cn('rounded-lg p-2', isHigh ? 'bg-red-50 text-red-600' : 'bg-secondary text-muted-foreground')}>
        <Icon className="w-5 h-5" />
      </div>
      <h3 className="font-semibold">{title}</h3>
      <p className="text-xs text-muted-foreground">{description}</p>
    </Link>
  )
}
