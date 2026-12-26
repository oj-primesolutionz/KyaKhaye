/*
 * Admin Import (Phase 4)
 * ----------------------
 * CSV import for products. Parses a CSV file and creates products via the
 * data store. Demo mode: imports into in-memory store only.
 */

import { useState } from 'react'
import { useNavigate } from 'react-router-dom'
import { Button } from '@/components/ui/button'
import { Card, CardContent, CardHeader, CardTitle } from '@/components/ui/card'
import { Separator } from '@/components/ui/separator'
import { Upload } from 'lucide-react'
import { dataStore } from '@/data/store'
import { useAuth } from '@/contexts/AuthContext'
import { isEditor } from '@/lib/auth'

interface ImportResult {
  success: number
  failed: number
  errors: string[]
}

export function AdminImport() {
  const navigate = useNavigate()
  const { user } = useAuth()
  const canEdit = isEditor(user)
  const [file, setFile] = useState<File | null>(null)
  const [result, setResult] = useState<ImportResult | null>(null)
  const [uploading, setUploading] = useState(false)

  const handleFileChange = (e: React.ChangeEvent<HTMLInputElement>) => {
    setFile(e.target.files?.[0] ?? null)
    setResult(null)
  }

  const parseCSV = (text: string): Record<string, string>[] => {
    const lines = text.split(/\r?\n/).filter((l) => l.trim())
    if (lines.length === 0) return []

    const headers = lines[0].split(',').map((h) => h.trim().replace(/"/g, ''))
    return lines.slice(1).map((line) => {
      const values = line.split(',').map((v) => v.trim().replace(/"/g, ''))
      const row: Record<string, string> = {}
      headers.forEach((h, i) => {
        row[h] = values[i] ?? ''
      })
      return row
    })
  }

  const handleImport = async () => {
    if (!file) return
    setUploading(true)
    setResult(null)

    try {
      const text = await file.text()
      const rows = parseCSV(text)

      let success = 0
      let failed = 0
      const errors: string[] = []

      for (let i = 0; i < rows.length; i++) {
        const row = rows[i]
        const lineNumber = i + 2 // +1 for header, +1 for 0-based index
        try {
          const nutritionFacts = {
            servingSize: row['serving_size'] || '1 serving',
            servingSizeGrams: 100,
            energy: makeNutrient(row['energy_per_serving'], row['energy_per_100g'], 'kcal'),
            totalFat: makeNutrient(row['total_fat_per_serving'], row['total_fat_per_100g'], 'g'),
            saturatedFat: makeNutrient(
              row['saturated_fat_per_serving'],
              row['saturated_fat_per_100g'],
              'g',
            ),
            transFat: makeNutrient(row['trans_fat_per_serving'], row['trans_fat_per_100g'], 'g'),
            carbohydrates: makeNutrient(
              row['carbohydrates_per_serving'],
              row['carbohydrates_per_100g'],
              'g',
            ),
            totalSugar: makeNutrient(
              row['total_sugar_per_serving'],
              row['total_sugar_per_100g'],
              'g',
            ),
            addedSugar: makeNutrient(
              row['added_sugar_per_serving'],
              row['added_sugar_per_100g'],
              'g',
            ),
            freeSugar: makeNutrient(
              row['free_sugar_per_serving'],
              row['free_sugar_per_100g'],
              'g',
            ),
            dietaryFibre: makeNutrient(
              row['dietary_fibre_per_serving'],
              row['dietary_fibre_per_100g'],
              'g',
            ),
            protein: makeNutrient(row['protein_per_serving'], row['protein_per_100g'], 'g'),
            sodium: makeNutrient(row['sodium_per_serving'], row['sodium_per_100g'], 'mg'),
            salt: makeNutrient(row['salt_per_serving'], row['salt_per_100g'], 'g'),
          }

          await dataStore.createProduct({
            slug: slugify(row['name']),
            name: row['name'],
            brand: row['brand'],
            brandSlug: row['brand_slug'],
            category: row['category'],
            categorySlug: row['category_slug'],
            description: row['description'] || null,
            parentCompany: row['parent_company'] || null,
            type: row['type'] || null,
            barcode: row['barcode'] || null,
            packSize: row['pack_size'] || null,
            servingSize: row['serving_size'] || null,
            servingUnit: row['serving_unit'] || null,
            imageUrl: row['image_url'] || null,
            tags: row['tags'] ? row['tags'].split(';').map((t) => t.trim()).filter(Boolean) : [],
            vegStatus: row['veg_status'] || null,
            sourceUrl: row['source_url'] || null,
            source: row['source'] || 'CSV import',
            nutrition: nutritionFacts,
            ingredients: row['ingredients'] || null,
            allergens: row['allergens']
              ? row['allergens'].split(';').map((a) => a.trim()).filter(Boolean)
              : [],
            lastVerified: null,
          })
          success++
        } catch (err: unknown) {
          failed++
          errors.push(
            `Line ${lineNumber}: ${
              err instanceof Error ? err.message : 'Unknown error'
            }`,
          )
        }
      }

      setResult({ success, failed, errors })
    } catch (err: unknown) {
      setResult({
        success: 0,
        failed: 0,
        errors: [`Import failed: ${err instanceof Error ? err.message : 'Unknown error'}`],
      })
    } finally {
      setUploading(false)
    }
  }

  return (
    <div className="max-w-2xl mx-auto space-y-6">
      <div>
        <h1 className="text-xl font-semibold text-foreground">Import CSV</h1>
        <p className="text-sm text-muted-foreground">
          Bulk import products from a CSV file. Download the template below
          to see the required columns.
        </p>
      </div>

      <Card>
        <CardHeader>
          <CardTitle>Upload CSV</CardTitle>
        </CardHeader>
        <CardContent className="space-y-4">
          <div className="border-2 border-dashed rounded-lg p-8 text-center hover:bg-muted transition-colors">
            <Upload className="w-8 h-8 mx-auto mb-2 text-muted-foreground" />
            <p className="text-sm text-muted-foreground">
              Click to upload or drag and drop a CSV file
            </p>
            <input
              type="file"
              accept=".csv"
              className="hidden"
              onChange={handleFileChange}
            />
            <button
              onClick={() => {
                const el = document.querySelector('input[type=file]')
                if (el instanceof HTMLInputElement) el.click()
              }}
              className="mt-2 text-sm text-primary underline decoration-primary underline-offset-4"
            >
              Browse files
            </button>
            {file && (
              <p className="mt-2 text-xs text-muted-foreground">
                {file.name} ({Math.round(file.size / 1024)} KB)
              </p>
            )}
          </div>

          <Separator />

          <div className="flex items-center gap-3">
            <Button
              onClick={handleImport}
              disabled={!file || uploading || !canEdit}
              className="flex-1"
            >
              {uploading ? 'Importing...' : 'Import products'}
            </Button>
            {canEdit && (
              <Button variant="outline" onClick={() => navigate('/admin/products')}>
                Cancel
              </Button>
            )}
          </div>
        </CardContent>
      </Card>

      {result && (
        <Card>
          <CardHeader>
            <CardTitle>Import results</CardTitle>
          </CardHeader>
          <CardContent className="space-y-3">
            <div className="grid gap-4 md:grid-cols-3">
              <div className="p-4 rounded bg-green-50 border border-green-100">
                <div className="text-2xl font-bold text-green-800">{result.success}</div>
                <div className="text-xs text-green-700">Imported</div>
              </div>
              <div className="p-4 rounded bg-red-50 border border-red-100">
                <div className="text-2xl font-bold text-red-800">{result.failed}</div>
                <div className="text-xs text-red-700">Failed</div>
              </div>
              <div className="p-4 rounded bg-muted border border-border">
                <div className="text-2xl font-bold text-foreground">
                  {result.success + result.failed}
                </div>
                <div className="text-xs text-muted-foreground">Total rows</div>
              </div>
            </div>

            {result.errors.length > 0 && (
              <div>
                <h3 className="text-sm font-medium text-foreground mb-2">Errors</h3>
                <ul className="text-sm text-red-700 list-disc list-inside space-y-1">
                  {result.errors.slice(0, 10).map((e, i) => (
                    <li key={i}>{e}</li>
                  ))}
                  {result.errors.length > 10 && (
                    <li className="text-muted-foreground">
                      ...and {result.errors.length - 10} more
                    </li>
                  )}
                </ul>
              </div>
            )}
          </CardContent>
        </Card>
      )}

      <div className="bg-muted rounded-lg p-6">
        <h3 className="text-sm font-semibold text-foreground mb-2">CSV template</h3>
        <p className="text-xs text-muted-foreground mb-4">
          Required columns: name, brand, brandSlug, category, categorySlug.
          Optional: description, parentCompany, type, barcode, packSize,
          servingSize, servingUnit, imageUrl, tags, vegStatus, sourceUrl,
          source, ingredients, allergens, plus nutrition columns like
          energy_per_serving, energy_per_100g, total_fat_per_serving,
          total_sugar_per_serving, sodium_per_serving, etc.
        </p>
        <pre className="text-xs text-muted-foreground overflow-x-auto">
          {`name,brand,brandSlug,category,categorySlug,description,type,barcode,packSize,servingSize,servingUnit,vegStatus,sourceUrl,source,tags,imageUrl,ingredients,allergens,energy_per_serving,energy_per_100g,total_fat_per_serving,total_sugar_per_serving,sodium_per_serving,salt_per_serving
Demo Cola,DemoBrand,demo-brand,Beverages,beverages,A demo cola.,beverage,8901234000001,330 ml,330,ml,Veg,https://example.com,Demo dataset,demo;soda,,Carbonated water, sugar,,140,420,0,0,10,40,0.03,0.01`}
        </pre>
      </div>
    </div>
  )
}

function slugify(name: string): string {
  return name
    .toLowerCase()
    .replace(/[^a-z0-9]+/g, '-')
    .replace(/-+/g, '-')
    .replace(/^-|-$/g, '')
}

function makeNutrient(
  perServing: string,
  per100g: string,
  unit: string,
): { label: string; unit: string; perServing: number | null; per100g: number | null } {
  return {
    label: unit,
    unit,
    perServing: perServing ? parseFloat(perServing) || null : null,
    per100g: per100g ? parseFloat(per100g) || null : null,
  }
}
