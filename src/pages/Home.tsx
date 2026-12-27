
import { Link, useLoaderData } from 'react-router-dom'
import { ChevronRight, Flame, Droplets, ShoppingBag, Truck } from 'lucide-react'
import { cn } from '@/lib/utils'
import { PageHeader, PageContainer, Grid, SectionTitle } from '@/components/layout'
import { ProductCard } from '@/components/products/ProductCard'
import { EmptyState } from '@/components/products/EmptyState'
import { Button } from '@/components/ui/button'
import type { Product, Brand, Category } from '@/types'

type HomeLoaderData = {
  featured: Product[]
  recentlyAdded: Product[]
  highSugar: Product[]
  highSodium: Product[]
  categories: Category[]
  brands: Brand[]
}

export function Home() {
  const { featured, recentlyAdded, highSugar, highSodium, categories, brands } =
    useLoaderData<HomeLoaderData>()

  return (
    <PageContainer>
      <PageHeader
        title="KyaKhaye"
        description="Know what you eat. A searchable catalogue of packaged foods and beverages with transparent nutrition and health-assessment information."
        action={
          <Link to="/products">
            <Button>Explore products</Button>
          </Link>
        }
      />

      {/* Hero - full width */}
      <section
        className="bg-primary px-4 lg:px-8 py-8 lg:py-12 text-primary-foreground mb-12 -mx-4 lg:-mx-8"
      >
        <h2 className="text-2xl font-semibold tracking-tight lg:text-3xl mb-3">
          Know what's really in your food
        </h2>
        <p className="text-sm lg:text-base max-w-lg mb-6 opacity-90">
          KyaKhaye helps you make informed choices with transparent nutrition
          facts, sugar and sodium flags, and simple health assessments for
          everyday packaged products.
        </p>
        <Link to="/products">
          <Button variant="secondary">Explore products</Button>
        </Link>
      </section>

      {/* Categories carousel */}
      {categories.length > 0 && (
        <ScrollSection title="Categories">
          {categories.map((c) => (
            <CategoryLink key={c.id} category={c} />
          ))}
          <ViewAllCard href="/categories" label="categories" />
        </ScrollSection>
      )}

      {/* Brands carousel */}
      {brands.length > 0 && (
        <ScrollSection title="Brands">
          {brands.map((b) => (
            <BrandLink key={b.id} brand={b} />
          ))}
          <ViewAllCard href="/brands" label="brands" />
        </ScrollSection>
      )}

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

/* ---------------------------------------------------------------- hero & carousels */

function ScrollSection({
  title,
  children,
}: {
  title: string
  children: React.ReactNode
}) {
  return (
    <section className="w-full space-y-4">
      <SectionTitle>{title}</SectionTitle>
      <div className="no-scrollbar w-full overflow-x-auto scroll-snap-x pb-6">
        <div className="flex w-full flex-nowrap items-stretch gap-4 snap-start">
          {children}
        </div>
      </div>
    </section>
  )
}

function CategoryLink({ category }: { category: Category }) {
  return (
    <Link
      to={`/categories/${category.slug}`}
      className="snap-start flex-1 min-w-[160px] rounded-xl border bg-card p-4 text-center hover:bg-accent/50 transition-colors"
    >
      <div className="mx-auto rounded-lg bg-secondary p-2 text-muted-foreground mb-2">
        {category.name.charAt(0)}
      </div>
      <h3 className="font-semibold text-sm">{category.name}</h3>
      <p className="text-xs text-muted-foreground mt-1">
        {category.productCount} product{category.productCount !== 1 ? 's' : ''}
      </p>
    </Link>
  )
}

function BrandLink({ brand }: { brand: Brand }) {
  return (
    <Link
      to={`/brands/${brand.slug}`}
      className="snap-start flex-1 min-w-[160px] rounded-xl border bg-card p-4 text-center hover:bg-accent/50 transition-colors"
    >
      <div className="mx-auto rounded-md bg-primary p-2 text-primary-foreground mb-2">
        {brand.name.charAt(0)}
      </div>
      <h3 className="font-semibold text-sm">{brand.name}</h3>
      <p className="text-xs text-muted-foreground mt-1">
        {brand.productCount} product{brand.productCount !== 1 ? 's' : ''}
      </p>
    </Link>
  )
}

function ViewAllCard({ href, label }: { href: string; label: string }) {
  return (
    <Link
      to={href}
      className="snap-start flex-1 min-w-[160px] rounded-xl border bg-card p-4 text-center hover:bg-accent/50 transition-colors"
    >
      <div className="mx-auto rounded-lg bg-secondary p-2 text-muted-foreground mb-2">
        <ChevronRight className="w-5 h-5" />
      </div>
      <h3 className="font-semibold text-sm">View all {label}</h3>
      <p className="text-xs text-muted-foreground mt-1">Browse all {label}</p>
    </Link>
  )
}

/* ---------------------------------------------------------------- stat cards */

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
