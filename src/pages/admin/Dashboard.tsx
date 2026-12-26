/*
 * Admin Dashboard (Phase 4)
 * -------------------------
 * Overview of catalogue stats and quick actions.
 */

import { useLoaderData } from 'react-router-dom'
import { Card, CardContent, CardHeader, CardTitle } from '@/components/ui/card'
import {
  Package,
  Barcode,
  ShieldAlert,
  Users,
} from 'lucide-react'
import { Link } from 'react-router-dom'
import { Button } from '@/components/ui/button'
import { Grid } from '@/components/layout'
import { ProductCard } from '@/components/products/ProductCard'

type DashboardLoaderData = {
  stats: {
    totalProducts: number
    totalBrands: number
    totalCategories: number
    highSugar: number
    highSodium: number
    recentProducts: import('@/types').Product[]
  }
}

export function AdminDashboard() {
  const { stats } = useLoaderData<DashboardLoaderData>()

  return (
    <div className="space-y-6">
      {/* Stat cards */}
      <div className="grid gap-4 md:grid-cols-2 lg:grid-cols-4">
        <StatCard
          title="Total Products"
          value={stats.totalProducts}
          icon={Package}
          description="Products in the catalogue"
        />
        <StatCard
          title="Brands"
          value={stats.totalBrands}
          icon={Users}
          description="Registered brands"
        />
        <StatCard
          title="Categories"
          value={stats.totalCategories}
          icon={Barcode}
          description="Product categories"
        />
        <StatCard
          title="High Sugar"
          value={stats.highSugar}
          icon={ShieldAlert}
          description="Products flagged high sugar"
        />
      </div>

      {/* Quick actions */}
      <div className="grid gap-4 md:grid-cols-3">
        <Card>
          <CardHeader>
            <CardTitle>Add Product</CardTitle>
          </CardHeader>
          <CardContent className="space-y-4">
            <p className="text-sm text-muted-foreground">
              Add a new product to the catalogue with full nutrition details.
            </p>
            <Link to="/admin/products/new">
              <Button>Add product</Button>
            </Link>
          </CardContent>
        </Card>

        <Card>
          <CardHeader>
            <CardTitle>Import CSV</CardTitle>
          </CardHeader>
          <CardContent className="space-y-4">
            <p className="text-sm text-muted-foreground">
              Bulk import products from a CSV file.
            </p>
            <Link to="/admin/import">
              <Button>Import</Button>
            </Link>
          </CardContent>
        </Card>

        <Card>
          <CardHeader>
            <CardTitle>Review Sources</CardTitle>
          </CardHeader>
          <CardContent className="space-y-4">
            <p className="text-sm text-muted-foreground">
              Verify product sources and update verification status.
            </p>
            <Link to="/admin/products">
              <Button>Review</Button>
            </Link>
          </CardContent>
        </Card>
      </div>

      {/* Recent products */}
      <div className="flex-1">
        <div className="flex items-center justify-between mb-4">
          <h2 className="text-lg font-semibold text-foreground">Recent products</h2>
          <Link to="/admin/products" className="text-sm text-primary hover:underline">
            View all
          </Link>
        </div>
        <Grid>
          {stats.recentProducts.map((p) => (
            <ProductCard key={p.id} product={p} />
          ))}
        </Grid>
      </div>
    </div>
  )
}

function StatCard({
  title,
  value,
  icon: Icon,
  description,
}: {
  title: string
  value: number
  icon: React.ElementType
  description: string
  variant?: 'default' | 'destructive'
}) {
  return (
    <Card>
      <CardHeader className="flex flex-row items-center justify-between py-4">
        <div>
          <CardTitle className="text-sm">{title}</CardTitle>
          <p className="text-xs text-muted-foreground">{description}</p>
        </div>
        <div className="w-8 h-8 rounded bg-muted flex items-center justify-center">
          <Icon className="w-4 h-4 text-muted-foreground" />
        </div>
      </CardHeader>
      <CardContent>
        <div className="text-2xl font-bold text-foreground">{value}</div>
      </CardContent>
    </Card>
  )
}
