/*
 * Admin Products (Phase 4)
 * ------------------------
 * Product listing with search, inline delete, and add/edit links.
 */

import { useLoaderData } from 'react-router-dom'
import { useState } from 'react'
import { Button } from '@/components/ui/button'
import { Input } from '@/components/ui/input'
import {
  Plus,
  Search,
  Trash2,
  Edit2,
  AlertCircle,
  Check,
} from 'lucide-react'
import { Card, CardContent } from '@/components/ui/card'
import { ProductCard } from '@/components/products/ProductCard'
import { dataStore } from '@/data/store'
import type { Product } from '@/types'
import { useAuth } from '@/contexts/AuthContext'
import { isEditor } from '@/lib/auth'
import { useNavigate } from 'react-router-dom'

export type ProductsLoaderData = {
  products: Product[]
}

export function AdminProducts() {
  const { products } = useLoaderData<ProductsLoaderData>()
  const navigate = useNavigate()
  const { user } = useAuth()
  const canEdit = isEditor(user)
  const [search, setSearch] = useState('')
  const [error, setError] = useState<string | null>(null)
  const [success, setSuccess] = useState<string | null>(null)

  const filtered = search
    ? products.filter(
        (p) =>
          p.name.toLowerCase().includes(search.toLowerCase()) ||
          p.brand.toLowerCase().includes(search.toLowerCase()),
      )
    : products

  const handleDelete = async (id: string) => {
    if (!confirm('Delete this product? This cannot be undone.')) return
    try {
      await dataStore.deleteProduct(id)
      setSuccess('Product deleted successfully')
      setError(null)
    } catch (err: unknown) {
      const message = err instanceof Error ? err.message : 'Delete failed'
      setError(message)
      setSuccess(null)
    }
  }

  return (
    <div className="space-y-6">
      {/* Header with add button */}
      <div className="flex items-center justify-between">
        <div>
          <h1 className="text-xl font-semibold text-foreground">Products</h1>
          <p className="text-sm text-muted-foreground">
            Manage products in the catalogue
          </p>
        </div>
        <Button
          onClick={() => navigate('/admin/products/new')}
          disabled={!canEdit}
        >
          <Plus className="w-4 h-4 mr-2" />
          {canEdit ? 'Add product' : 'Add product (read-only)'}
        </Button>
      </div>

      {error && (
        <Card className="border-red-200 bg-red-50">
          <CardContent className="p-4">
            <AlertCircle className="w-4 h-4 mr-2" />
            {error}
          </CardContent>
        </Card>
      )}
      {success && (
        <Card>
          <CardContent className="p-4">
            <Check className="w-4 h-4 mr-2 text-green-600" />
            {success}
          </CardContent>
        </Card>
      )}

      {/* Search */}
      <div className="relative max-w-md">
        <Search className="absolute left-3 top-1/2 -translate-y-1/2 w-4 h-4 text-muted-foreground" />
        <Input
          placeholder="Search products or brands..."
          value={search}
          onChange={(e) => setSearch(e.target.value)}
          className="pl-9"
        />
      </div>

      {/* Product grid */}
      <div className="grid gap-4 md:grid-cols-2 lg:grid-cols-3 xl:grid-cols-4">
        {filtered.length === 0 ? (
          <div className="col-span-full text-center py-12">
            <p className="text-muted-foreground">No products found.</p>
          </div>
        ) : (
          filtered.map((p) => (
            <div key={p.id} className="relative group">
              <ProductCard product={p} />
              {canEdit && (
                <div className="flex gap-1 absolute top-2 right-2 opacity-0 group-hover:opacity-100 transition-opacity">
                  <Button
                    variant="outline"
                    size="sm"
                    onClick={(e) => {
                      e.preventDefault()
                      navigate(`/admin/products/${p.id}/edit`)
                    }}
                  >
                    <Edit2 className="w-3 h-3" />
                  </Button>
                  <Button
                    variant="destructive"
                    size="sm"
                    onClick={(e) => {
                      e.preventDefault()
                      handleDelete(p.id)
                    }}
                  >
                    <Trash2 className="w-3 h-3" />
                  </Button>
                </div>
              )}
            </div>
          ))
        )}
      </div>
    </div>
  )
}
