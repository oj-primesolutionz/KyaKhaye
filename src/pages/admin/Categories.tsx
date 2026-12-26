/*
 * Admin Categories (Phase 4)
 * --------------------------
 * Category listing with add/edit/delete.
 */

import { useLoaderData } from 'react-router-dom'
import { useState } from 'react'
import { Button } from '@/components/ui/button'
import { Input } from '@/components/ui/input'
import { Trash2, Edit2, Plus } from 'lucide-react'
import { Card, CardContent } from '@/components/ui/card'
import { dataStore } from '@/data/store'
import type { Category } from '@/types'
import { useAuth } from '@/contexts/AuthContext'
import { isEditor } from '@/lib/auth'
import { useNavigate } from 'react-router-dom'

export type CategoriesLoaderData = {
  categories: Category[]
}

export function AdminCategories() {
  const { categories } = useLoaderData<CategoriesLoaderData>()
  const navigate = useNavigate()
  const { user } = useAuth()
  const canEdit = isEditor(user)
  const [search, setSearch] = useState('')
  const [error, setError] = useState<string | null>(null)

  const filtered = search
    ? categories.filter(
        (c) =>
          c.name.toLowerCase().includes(search.toLowerCase()) ||
          (c.description && c.description.toLowerCase().includes(search.toLowerCase())),
      )
    : categories

  const handleDelete = async (id: string) => {
    if (!confirm('Delete this category? Products in it may be affected.')) return
    try {
      await dataStore.deleteCategory(id)
      window.location.reload()
    } catch (err: unknown) {
      setError(err instanceof Error ? err.message : 'Delete failed')
    }
  }

  return (
    <div className="space-y-6">
      <div className="flex items-center justify-between">
        <div>
          <h1 className="text-xl font-semibold text-foreground">Categories</h1>
          <p className="text-sm text-muted-foreground">
            Manage product categories
          </p>
        </div>
        <Button
          onClick={() => navigate('/admin/categories/new')}
          disabled={!canEdit}
        >
          <Plus className="w-4 h-4 mr-2" />
          {canEdit ? 'Add category' : 'Read-only'}
        </Button>
      </div>

      {error && (
        <Card className="border-red-200 bg-red-50">
          <CardContent className="p-4">{error}</CardContent>
        </Card>
      )}

      <div className="relative max-w-md">
        <Input
          placeholder="Search categories..."
          value={search}
          onChange={(e) => setSearch(e.target.value)}
        />
      </div>

      <div className="space-y-3">
        {filtered.length === 0 ? (
          <p className="text-muted-foreground">No categories found.</p>
        ) : (
          filtered.map((c) => (
            <Card key={c.id} className="flex items-center justify-between p-4">
              <div>
                <h3 className="font-medium text-foreground">{c.name}</h3>
                <p className="text-xs text-muted-foreground">
                  {c.description ?? 'No description'} • {c.productCount} products
                </p>
              </div>
              {canEdit && (
                <div className="flex gap-2">
                  <Button
                    variant="outline"
                    size="sm"
                    onClick={(e) => {
                      e.preventDefault()
                      navigate(`/admin/categories/${c.id}/edit`)
                    }}
                  >
                    <Edit2 className="w-3 h-3" />
                  </Button>
                  <Button
                    variant="destructive"
                    size="sm"
                    onClick={(e) => {
                      e.preventDefault()
                      handleDelete(c.id)
                    }}
                  >
                    <Trash2 className="w-3 h-3" />
                  </Button>
                </div>
              )}
            </Card>
          ))
        )}
      </div>
    </div>
  )
}
