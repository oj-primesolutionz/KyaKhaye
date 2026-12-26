/*
 * ProductForm (Phase 4)
 * ---------------------
 * Add or edit a product. Uses react-hook-form + zod for validation.
 */

import { useState } from 'react'
import { useNavigate, useParams } from 'react-router-dom'
import { useForm } from 'react-hook-form'
import { zodResolver } from '@hookform/resolvers/zod'
import * as z from 'zod'
import { Button } from '@/components/ui/button'
import { Input } from '@/components/ui/input'
import { Label } from '@/components/ui/label'
import { Separator } from '@/components/ui/separator'
import { Card, CardContent, CardHeader, CardTitle } from '@/components/ui/card'
import { dataStore } from '@/data/store'
import { uploadProductImage, deleteProductImage } from '@/lib/supabase'
import { useAuth } from '@/contexts/AuthContext'
import { isEditor } from '@/lib/auth'
import type { Product, NutritionFacts, Nutrient } from '@/types'
import { AlertCircle, Save, Upload } from 'lucide-react'

const productSchema = z.object({
  name: z.string().min(2, 'Product name is required'),
  brand: z.string().min(1, 'Brand is required'),
  brandSlug: z.string().min(1, 'Brand slug is required'),
  category: z.string().min(1, 'Category is required'),
  categorySlug: z.string().min(1, 'Category slug is required'),
  description: z.string().optional(),
  parentCompany: z.string().optional().or(z.literal('')),
  type: z.string().optional().or(z.literal('')),
  barcode: z.string().optional().or(z.literal('')),
  packSize: z.string().optional().or(z.literal('')),
  servingSize: z.string().optional().or(z.literal('')),
  servingUnit: z.enum(['g', 'ml']).optional().or(z.literal('')),
  imageUrl: z.string().optional().or(z.literal('')),
  tags: z.string().optional().or(z.literal('')),
  vegStatus: z.enum(['Veg', 'Non-Veg']).optional().or(z.literal('')),
  sourceUrl: z.string().optional().or(z.literal('')),
  source: z.string().optional().or(z.literal('')),
  // Nutrition
  energyPerServing: z.string().optional().or(z.literal('')),
  energyPer100g: z.string().optional().or(z.literal('')),
  totalFatPerServing: z.string().optional().or(z.literal('')),
  totalFatPer100g: z.string().optional().or(z.literal('')),
  saturatedFatPerServing: z.string().optional().or(z.literal('')),
  saturatedFatPer100g: z.string().optional().or(z.literal('')),
  transFatPerServing: z.string().optional().or(z.literal('')),
  transFatPer100g: z.string().optional().or(z.literal('')),
  carbsPerServing: z.string().optional().or(z.literal('')),
  carbsPer100g: z.string().optional().or(z.literal('')),
  totalSugarPerServing: z.string().optional().or(z.literal('')),
  totalSugarPer100g: z.string().optional().or(z.literal('')),
  addedSugarPerServing: z.string().optional().or(z.literal('')),
  addedSugarPer100g: z.string().optional().or(z.literal('')),
  freeSugarPerServing: z.string().optional().or(z.literal('')),
  freeSugarPer100g: z.string().optional().or(z.literal('')),
  fibrePerServing: z.string().optional().or(z.literal('')),
  fibrePer100g: z.string().optional().or(z.literal('')),
  proteinPerServing: z.string().optional().or(z.literal('')),
  proteinPer100g: z.string().optional().or(z.literal('')),
  sodiumPerServing: z.string().optional().or(z.literal('')),
  sodiumPer100g: z.string().optional().or(z.literal('')),
  saltPerServing: z.string().optional().or(z.literal('')),
  saltPer100g: z.string().optional().or(z.literal('')),
})

type ProductFormData = z.infer<typeof productSchema>

type ProductFormMode = 'create' | 'edit'

interface ProductFormProps {
  mode: ProductFormMode
  product?: Product | null
}

export function ProductForm({ mode, product }: ProductFormProps) {
  const navigate = useNavigate()
  const params = useParams<{ id?: string }>()
  const { user } = useAuth()
  const canEdit = isEditor(user)
  const [error, setError] = useState<string | null>(null)
  const [saving, setSaving] = useState(false)
  const [imageFile, setImageFile] = useState<File | null>(null)
  const [uploading, setUploading] = useState(false)
  const [imagePreview, setImagePreview] = useState<string | null>(null)

  const defaultValues: ProductFormData = {
    name: '',
    brand: '',
    brandSlug: '',
    category: '',
    categorySlug: '',
    description: '',
    parentCompany: '',
    type: '',
    barcode: '',
    packSize: '',
    servingSize: '',
    servingUnit: '',
    imageUrl: '',
    tags: '',
    vegStatus: '',
    sourceUrl: '',
    source: '',
    energyPerServing: '',
    energyPer100g: '',
    totalFatPerServing: '',
    totalFatPer100g: '',
    saturatedFatPerServing: '',
    saturatedFatPer100g: '',
    transFatPerServing: '',
    transFatPer100g: '',
    carbsPerServing: '',
    carbsPer100g: '',
    totalSugarPerServing: '',
    totalSugarPer100g: '',
    addedSugarPerServing: '',
    addedSugarPer100g: '',
    freeSugarPerServing: '',
    freeSugarPer100g: '',
    fibrePerServing: '',
    fibrePer100g: '',
    proteinPerServing: '',
    proteinPer100g: '',
    sodiumPerServing: '',
    sodiumPer100g: '',
    saltPerServing: '',
    saltPer100g: '',
  }

  if (mode === 'edit' && product) {
    const n = product.nutrition
    defaultValues.name = product.name
    defaultValues.brand = product.brand
    defaultValues.brandSlug = product.brandSlug
    defaultValues.category = product.category
    defaultValues.categorySlug = product.categorySlug
    defaultValues.description = product.description ?? ''
    defaultValues.parentCompany = product.parentCompany ?? ''
    defaultValues.type = product.type ?? ''
    defaultValues.barcode = product.barcode ?? ''
    defaultValues.packSize = product.packSize ?? ''
    defaultValues.servingSize = product.servingSize ?? ''
    defaultValues.servingUnit = (product.servingUnit ?? '') as
      | ''
      | 'g'
      | 'ml'
    defaultValues.imageUrl = product.imageUrl ?? ''
    defaultValues.tags = product.tags.join(', ')
    defaultValues.vegStatus = (product.vegStatus ?? '') as
      | ''
      | 'Veg'
      | 'Non-Veg'
    defaultValues.sourceUrl = product.sourceUrl ?? ''
    defaultValues.source = product.source ?? ''
    if (product.imageUrl) {
      setImagePreview(product.imageUrl)
    }
    defaultValues.energyPerServing = n?.energy.perServing?.toString() ?? ''
    defaultValues.energyPer100g = n?.energy.per100g?.toString() ?? ''
    defaultValues.totalFatPerServing = n?.totalFat.perServing?.toString() ?? ''
    defaultValues.totalFatPer100g = n?.totalFat.per100g?.toString() ?? ''
    defaultValues.saturatedFatPerServing = n?.saturatedFat.perServing?.toString() ?? ''
    defaultValues.saturatedFatPer100g = n?.saturatedFat.per100g?.toString() ?? ''
    defaultValues.transFatPerServing = n?.transFat.perServing?.toString() ?? ''
    defaultValues.transFatPer100g = n?.transFat.per100g?.toString() ?? ''
    defaultValues.carbsPerServing = n?.carbohydrates.perServing?.toString() ?? ''
    defaultValues.carbsPer100g = n?.carbohydrates.per100g?.toString() ?? ''
    defaultValues.totalSugarPerServing = n?.totalSugar.perServing?.toString() ?? ''
    defaultValues.totalSugarPer100g = n?.totalSugar.per100g?.toString() ?? ''
    defaultValues.addedSugarPerServing = n?.addedSugar.perServing?.toString() ?? ''
    defaultValues.addedSugarPer100g = n?.addedSugar.per100g?.toString() ?? ''
    defaultValues.freeSugarPerServing = n?.freeSugar.perServing?.toString() ?? ''
    defaultValues.freeSugarPer100g = n?.freeSugar.per100g?.toString() ?? ''
    defaultValues.fibrePerServing = n?.dietaryFibre.perServing?.toString() ?? ''
    defaultValues.fibrePer100g = n?.dietaryFibre.per100g?.toString() ?? ''
    defaultValues.proteinPerServing = n?.protein.perServing?.toString() ?? ''
    defaultValues.proteinPer100g = n?.protein.per100g?.toString() ?? ''
    defaultValues.sodiumPerServing = n?.sodium.perServing?.toString() ?? ''
    defaultValues.sodiumPer100g = n?.sodium.per100g?.toString() ?? ''
    defaultValues.saltPerServing = n?.salt.perServing?.toString() ?? ''
    defaultValues.saltPer100g = n?.salt.per100g?.toString() ?? ''
  }

  const form = useForm<ProductFormData>({
    resolver: zodResolver(productSchema),
    defaultValues,
  })

  const onSubmit = async (data: ProductFormData) => {
    setError(null)
    setSaving(true)
    try {
      let imageUrl = data.imageUrl || null

      // Upload new image if one was selected
      if (imageFile && mode === 'create') {
        setUploading(true)
        try {
          imageUrl = await uploadProductImage(slugify(data.name), imageFile)
        } finally {
          setUploading(false)
        }
      } else if (imageFile && mode === 'edit' && params.id) {
        // Replace existing image
        if (data.imageUrl) {
          await deleteProductImage(data.imageUrl)
        }
        setUploading(true)
        try {
          imageUrl = await uploadProductImage(slugify(data.name), imageFile)
        } finally {
          setUploading(false)
        }
      }

      const nutrition: NutritionFacts = {
        servingSize: data.servingSize || '1 serving',
        servingSizeGrams: 100,
        energy: makeNutrient(data.energyPerServing, data.energyPer100g, 'kcal'),
        totalFat: makeNutrient(data.totalFatPerServing, data.totalFatPer100g, 'g'),
        saturatedFat: makeNutrient(data.saturatedFatPerServing, data.saturatedFatPer100g, 'g'),
        transFat: makeNutrient(data.transFatPerServing, data.transFatPer100g, 'g'),
        carbohydrates: makeNutrient(data.carbsPerServing, data.carbsPer100g, 'g'),
        totalSugar: makeNutrient(data.totalSugarPerServing, data.totalSugarPer100g, 'g'),
        addedSugar: makeNutrient(data.addedSugarPerServing, data.addedSugarPer100g, 'g'),
        freeSugar: makeNutrient(data.freeSugarPerServing, data.freeSugarPer100g, 'g'),
        dietaryFibre: makeNutrient(data.fibrePerServing, data.fibrePer100g, 'g'),
        protein: makeNutrient(data.proteinPerServing, data.proteinPer100g, 'g'),
        sodium: makeNutrient(data.sodiumPerServing, data.sodiumPer100g, 'mg'),
        salt: makeNutrient(data.saltPerServing, data.saltPer100g, 'g'),
      }

      const productInput = {
        slug: slugify(data.name),
        name: data.name,
        brand: data.brand,
        brandSlug: data.brandSlug,
        category: data.category,
        categorySlug: data.categorySlug,
        description: data.description || null,
        parentCompany: data.parentCompany || null,
        type: data.type || null,
        barcode: data.barcode || null,
        packSize: data.packSize || null,
        servingSize: data.servingSize || null,
        servingUnit: data.servingUnit || null,
        imageUrl,
        tags: data.tags ? data.tags.split(',').map((t) => t.trim()).filter(Boolean) : [],
        vegStatus: data.vegStatus || null,
        sourceUrl: data.sourceUrl || null,
        source: data.source || 'Admin form',
        nutrition,
        ingredients: null,
        allergens: [],
        lastVerified: null,
      }

      if (mode === 'create') {
        const created = await dataStore.createProduct(productInput)
        navigate(`/admin/products/${created.id}/edit`)
      } else if (mode === 'edit' && params.id) {
        await dataStore.updateProduct(params.id, productInput)
        navigate('/admin/products')
      }
    } catch (err: unknown) {
      const message = err instanceof Error ? err.message : 'Save failed'
      setError(message)
    } finally {
      setSaving(false)
    }
  }

  return (
    <div className="max-w-2xl mx-auto">
      <div className="flex items-center justify-between mb-6">
        <h1 className="text-xl font-semibold text-foreground">
          {mode === 'create' ? 'Add Product' : 'Edit Product'}
        </h1>
        <Button onClick={() => navigate('/admin/products')}>Cancel</Button>
      </div>

      {error && (
        <Card className="border-red-200 bg-red-50">
          <CardContent className="p-4">
            <AlertCircle className="w-4 h-4 mr-2" />
            {error}
          </CardContent>
        </Card>
      )}

      <form onSubmit={form.handleSubmit(onSubmit)} className="space-y-6">
        <Card>
          <CardHeader>
            <CardTitle>Product details</CardTitle>
          </CardHeader>
          <CardContent className="space-y-4">
            <div className="grid gap-4 md:grid-cols-2">
              <FormField
                field={form.register('name')}
                label="Product name"
                placeholder="e.g. Lay's Classic Salted"
              />
              <FormField
                field={form.register('brand')}
                label="Brand"
                placeholder="e.g. Lay's India"
              />
              <FormField
                field={form.register('brandSlug')}
                label="Brand slug"
                placeholder="e.g. lays-india"
              />
              <FormField
                field={form.register('category')}
                label="Category"
                placeholder="e.g. Snacks"
              />
              <FormField
                field={form.register('categorySlug')}
                label="Category slug"
                placeholder="e.g. snacks"
              />
              <FormField
                field={form.register('barcode')}
                label="Barcode"
                placeholder="e.g. 8901234000017"
              />
              <FormField
                field={form.register('packSize')}
                label="Pack size"
                placeholder="e.g. 30 g"
              />
              <FormField
                field={form.register('servingSize')}
                label="Serving size"
                placeholder="e.g. 30"
              />
              <FormField
                field={form.register('servingUnit')}
                label="Serving unit"
                placeholder="g or ml"
              />
              <FormField
                field={form.register('vegStatus')}
                label="Veg status"
                placeholder="Veg"
              />
              <FormField
                field={form.register('parentCompany')}
                label="Parent company"
                placeholder="e.g. PepsiCo India"
              />
              <FormField
                field={form.register('type')}
                label="Type"
                placeholder="food or beverage"
              />
              <FormField
                field={form.register('sourceUrl')}
                label="Source URL"
                placeholder="https://example.com/product"
              />
              <FormField
                field={form.register('source')}
                label="Data source"
                placeholder="e.g. Admin import"
              />
              <FormField
                field={form.register('tags')}
                label="Tags (comma-separated)"
                placeholder="e.g. chips, salted, demo"
              />
              <FormField
                field={form.register('description')}
                as="textarea"
                label="Description"
                placeholder="Product description..."
                className="min-h-[80px]"
              />
            </div>
          </CardContent>
        </Card>

        {/* Image upload */}
        <Card>
          <CardHeader>
            <CardTitle>Product image</CardTitle>
          </CardHeader>
          <CardContent className="space-y-4">
            <div className="flex items-center gap-4">
              {imagePreview ? (
                <div className="relative">
                  <img
                    src={imagePreview}
                    alt="Product preview"
                    className="w-32 h-32 object-cover rounded-lg border border-border"
                  />
                  <button
                    type="button"
                    onClick={() => {
                      setImageFile(null)
                      setImagePreview(null)
                    }}
                    className="absolute -top-2 -right-2 p-1 hover:bg-red-100 rounded-full"
                  >
                    ×
                  </button>
                </div>
              ) : (
                <div className="w-32 h-32 rounded-lg border border-dashed border-border flex items-center justify-center text-muted-foreground">
                  <Upload className="w-8 h-8" />
                </div>
              )}
              <div className="flex-1">
                <input
                  type="file"
                  accept="image/*"
                  disabled={!canEdit}
                  onChange={(e) => {
                    const file = e.target.files?.[0] ?? null
                    setImageFile(file)
                    if (file) {
                      setImagePreview(URL.createObjectURL(file))
                    }
                  }}
                  className="block w-full text-sm text-foreground file:mr-4 file:py-2 file:px-4 file:rounded-md file:border-0 file:text-sm file:font-semibold file:bg-primary file:text-primary-foreground hover:file:bg-primary/90"
                />
                {uploading && (
                  <p className="text-xs text-muted-foreground mt-1">Uploading image...</p>
                )}
                <p className="text-xs text-muted-foreground">
                  Image will be stored in Supabase Storage.
                </p>
              </div>
            </div>
          </CardContent>
        </Card>

        <Card>
          <CardHeader>
            <CardTitle>Nutrition facts</CardTitle>
            <p className="text-xs text-muted-foreground">
              Enter values per serving and per 100 g/ml. Leave blank for
              unavailable data.
            </p>
          </CardHeader>
          <CardContent className="space-y-4">
            <NutritionRow
              field={form}
              label="Energy"
              unit="kcal"
              perServing="energyPerServing"
              per100g="energyPer100g"
            />
            <Separator />
            <NutritionRow
              field={form}
              label="Total Fat"
              unit="g"
              perServing="totalFatPerServing"
              per100g="totalFatPer100g"
            />
            <NutritionRow
              field={form}
              label="Saturated Fat"
              unit="g"
              perServing="saturatedFatPerServing"
              per100g="saturatedFatPer100g"
            />
            <NutritionRow
              field={form}
              label="Trans Fat"
              unit="g"
              perServing="transFatPerServing"
              per100g="transFatPer100g"
            />
            <Separator />
            <NutritionRow
              field={form}
              label="Carbohydrates"
              unit="g"
              perServing="carbsPerServing"
              per100g="carbsPer100g"
            />
            <Separator />
            <NutritionRow
              field={form}
              label="Total Sugar"
              unit="g"
              perServing="totalSugarPerServing"
              per100g="totalSugarPer100g"
            />
            <NutritionRow
              field={form}
              label="Added Sugar"
              unit="g"
              perServing="addedSugarPerServing"
              per100g="addedSugarPer100g"
            />
            <NutritionRow
              field={form}
              label="Free Sugar"
              unit="g"
              perServing="freeSugarPerServing"
              per100g="freeSugarPer100g"
            />
            <Separator />
            <NutritionRow
              field={form}
              label="Dietary Fibre"
              unit="g"
              perServing="fibrePerServing"
              per100g="fibrePer100g"
            />
            <NutritionRow
              field={form}
              label="Protein"
              unit="g"
              perServing="proteinPerServing"
              per100g="proteinPer100g"
            />
            <Separator />
            <NutritionRow
              field={form}
              label="Sodium"
              unit="mg"
              perServing="sodiumPerServing"
              per100g="sodiumPer100g"
            />
            <NutritionRow
              field={form}
              label="Salt"
              unit="g"
              perServing="saltPerServing"
              per100g="saltPer100g"
            />
          </CardContent>
        </Card>

        <div className="flex justify-end">
          <Button
            type="submit"
            disabled={!canEdit || saving}
            className="flex items-center gap-2"
          >
            {saving ? (
              <>
                <Save className="w-4 h-4 animate-spin" />
                Saving...
              </>
            ) : (
              <>
                <Save className="w-4 h-4" />
                {mode === 'create' ? 'Create product' : 'Save changes'}
              </>
            )}
          </Button>
        </div>
      </form>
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
  perServing: string | undefined,
  per100g: string | undefined,
  unit: string,
): Nutrient {
  return {
    label: unit,
    unit,
    perServing: perServing ? parseFloat(perServing) : null,
    per100g: per100g ? parseFloat(per100g) : null,
  }
}

interface FormFieldProps {
  field: any
  label: string
  placeholder?: string
  as?: 'input' | 'textarea'
  className?: string
}

function FormField({
  field,
  label,
  placeholder,
  as = 'input',
  className,
}: FormFieldProps) {
  return (
    <div className="space-y-1">
      <Label htmlFor={field.name}>{label}</Label>
      {as === 'textarea' ? (
        <textarea
          id={field.name}
          {...field}
          placeholder={placeholder}
          className="flex h-12 w-full rounded-md border border-input bg-background px-3 py-2 text-sm ring-offset-white file:border-0 file:text-transparent file:mr-2 file:py-2 file:mr-4 last:mb-0 focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-ring focus-visible:ring-offset-2 disabled:cursor-not-allowed disabled:opacity-50"
        />
      ) : (
        <Input
          id={field.name}
          {...field}
          placeholder={placeholder}
          className={className}
        />
      )}
    </div>
  )
}

interface NutritionRowProps {
  field: any
  label: string
  unit: string
  perServing: string
  per100g: string
}

function NutritionRow({
  field,
  label,
  unit,
  perServing,
  per100g,
}: NutritionRowProps) {
  return (
    <div className="grid grid-cols-3 gap-4 items-end">
      <div className="space-y-1">
        <span className="text-xs font-medium text-muted-foreground">{label}</span>
        <span className="text-xs text-muted-foreground">{unit}</span>
      </div>
      <Input
        id={perServing}
        {...field.register(perServing)}
        placeholder="Per serving"
        className="text-right"
      />
      <Input
        id={per100g}
        {...field.register(per100g)}
        placeholder="Per 100 g/ml"
        className="text-right"
      />
    </div>
  )
}
