/*
 * Admin Brands (Phase 4)
 * ----------------------
 * Brand listing with add/edit/delete.
 */

import { useLoaderData } from 'react-router-dom'
import { useState } from 'react'
import { Button } from '@/components/ui/button'
import { Input } from '@/components/ui/input'
import { Trash2, Edit2, Plus } from 'lucide-react'
import { Card, CardContent } from '@/components/ui/card'
import { dataStore } from '@/data/store'
import type { Brand } from '@/types'
import { useAuth } from '@/contexts/AuthContext'
import { isEditor } from '@/lib/auth'
import { useNavigate } from 'react-router-dom'

export type BrandsLoaderData = {
  brands: Brand[]
}

export function AdminBrands() {
  const { brands } = useLoaderData<BrandsLoaderData>()
  const navigate = useNavigate()
  const { user } = useAuth()
  const canEdit = isEditor(user)
  const [search, setSearch] = useState('')
  const [error, setError] = useState<string | null>(null)

  const filtered = search
    ? brands.filter(
        (b) =>
          b.name.toLowerCase().includes(search.toLowerCase()) ||
          (b.description && b.description.toLowerCase().includes(search.toLowerCase())),
      )
    : brands

  const handleDelete = async (id: string) => {
    if (!confirm('Delete this brand? Products associated with it may be affected.')) return
    try {
      await dataStore.deleteBrand(id)
      window.location.reload()
    } catch (err: unknown) {
      setError(err instanceof Error ? err.message : 'Delete failed')
    }
  }

  return (
    <div className="space-y-6">
      <div className="flex items-center justify-between">
        <div>
          <h1 className="text-xl font-semibold text-foreground">Brands</h1>
          <p className="text-sm text-muted-foreground">
            Manage brands in the catalogue
          </p>
        </div>
        <Button
          onClick={() => navigate('/admin/brands/new')}
          disabled={!canEdit}
        >
          <Plus className="w-4 h-4 mr-2" />
          {canEdit ? 'Add brand' : 'Read-only'}
        </Button>
      </div>

      {error && (
        <Card className="border-red-200 bg-red-50">
          <CardContent className="p-4">{error}</CardContent>
        </Card>
      )}

      <div className="relative max-w-md">
        <Input
          placeholder="Search brands..."
          value={search}
          onChange={(e) => setSearch(e.target.value)}
        />
      </div>

      <div className="space-y-3">
        {filtered.length === 0 ? (
          <p className="text-muted-foreground">No brands found.</p>
        ) : (
          filtered.map((b) => (
            <Card key={b.id} className="flex items-center justify-between p-4">
              <div>
                <h3 className="font-medium text-foreground">{b.name}</h3>
                <p className="text-xs text-muted-foreground">
                  {b.description ?? 'No description'} • {b.productCount} products
                </p>
              </div>
              {canEdit && (
                <div className="flex gap-2">
                  <Button
                    variant="outline"
                    size="sm"
                    onClick={(e) => {
                      e.preventDefault()
                      navigate(`/admin/brands/${b.id}/edit`)
                    }}
                  >
                    <Edit2 className="w-3 h-3" />
                  </Button>
                  <Button
                    variant="destructive"
                    size="sm"
                    onClick={(e) => {
                      e.preventDefault()
                      handleDelete(b.id)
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
