import { Link, useLoaderData } from 'react-router-dom'
import { ShieldAlert } from 'lucide-react'
import { PageHeader, PageContainer, Breadcrumbs, SectionTitle } from '@/components/layout'
import { Card, CardContent, CardHeader, CardTitle } from '@/components/ui/card'
import { Badge } from '@/components/ui/badge'
import { Separator } from '@/components/ui/separator'
import { Button } from '@/components/ui/button'
import { NutritionPanel } from '@/components/nutrition/NutritionPanel'
import { AssessmentBadge, WarningCallout } from '@/components/nutrition/AssessmentBadge'
import { ProductCard } from '@/components/products/ProductCard'
import { Grid } from '@/components/layout'
import type { Product } from '@/types'

type ProductDetailLoaderData = {
  product: Product | null
  related: Product[]
}

export function ProductDetail() {
  const { product, related } = useLoaderData<ProductDetailLoaderData>()

  if (!product) {
    return (
      <PageContainer>
        <PageHeader title="Product not found" />
        <p className="text-muted-foreground">The product you requested could not be found.</p>
        <Link to="/products">
          <Button variant="outline">Back to products</Button>
        </Link>
      </PageContainer>
    )
  }

  const nutrition = product.nutrition
  const hasNutrition = !!nutrition

  return (
    <PageContainer>
      <PageHeader
        title={product.name}
        description={product.description ?? undefined}
        action={
          <div className="flex items-center gap-2">
            <Badge variant="outline" className="capitalize">
              {product.category}
            </Badge>
            {product.isDemo && <Badge variant="secondary">Demo</Badge>}
          </div>
        }
      />

      <Breadcrumbs
        items={[
          { label: 'Home', to: '/' },
          { label: 'Categories', to: '/categories' },
          { label: product.category, to: `/categories/${product.categorySlug}` },
          { label: product.name },
        ]}
      />

      <div className="grid gap-6 lg:grid-cols-12">
        {/* Left: image + basic info */}
        <div className="lg:col-span-4 space-y-6">
          <div className="aspect-video rounded-xl border overflow-hidden bg-secondary relative">
            <img
              src={
                product.imageUrl ??
                `https://ui-avatars.com/api/?name=${encodeURIComponent(product.name)}&background=random&color=fff&size=600`
              }
              alt={product.name}
              className="h-full w-full object-cover"
            />
            {product.barcode && (
              <div className="absolute bottom-2 left-2 bg-black/70 backdrop-blur px-2 py-1 rounded text-xs text-white">
                Barcode: {product.barcode}
              </div>
            )}
          </div>

          <Card>
            <CardHeader>
              <CardTitle className="text-sm">Product info</CardTitle>
            </CardHeader>
            <CardContent className="space-y-3">
              <InfoRow label="Brand" value={product.brand} />
              {product.parentCompany && (
                <InfoRow label="Parent Company" value={product.parentCompany} />
              )}
              {product.type && (
                <InfoRow label="Type" value={product.type} />
              )}
              <InfoRow label="Category" value={product.category} />
              {product.barcode && <InfoRow label="Barcode" value={product.barcode} />}
              {product.packSize && <InfoRow label="Pack size" value={product.packSize} />}
              {product.servingSize && (
                <InfoRow
                  label="Serving size"
                  value={
                    product.servingUnit
                      ? `${product.servingSize} ${product.servingUnit}`
                      : product.servingSize
                  }
                />
              )}
              {product.vegStatus && (
                <InfoRow label="Veg status" value={product.vegStatus} />
              )}
              <InfoRow
                label="Added"
                value={
                  product.addedAt
                    ? new Date(product.addedAt).toLocaleDateString()
                    : '—'
                }
              />
              {product.lastVerified && (
                <InfoRow
                  label="Last verified"
                  value={new Date(product.lastVerified).toLocaleDateString()}
                />
              )}
              {product.source && (
                <InfoRow label="Data source" value={product.source} />
              )}
              {product.sourceUrl && (
                <InfoRow
                  label="Source URL"
                  value={product.sourceUrl}
                />
              )}
              {product.isDemo && (
                <div className="rounded-md bg-amber-50 border border-amber-100 p-3">
                  <p className="text-xs text-amber-800">
                    This is a demonstration record. Nutrition values are illustrative
                    and not verified real-world data.
                  </p>
                </div>
              )}
            </CardContent>
          </Card>

          <div className="flex gap-2">
            <Link to="/products">
              <Button variant="outline" size="sm" className="flex-1">
                ← Back to products
              </Button>
            </Link>
            <Link to={`/brands/${product.brandSlug}`}>
              <Button variant="outline" size="sm" className="flex-1">
                More from {product.brand}
              </Button>
            </Link>
          </div>
        </div>

        {/* Right: nutrition + ingredients + assessment */}
        <div className="lg:col-span-8 space-y-6">
          {/* Health assessment banner */}
          <Card className={hasNutrition ? '' : 'border-dashed'}>
            <CardHeader className="flex flex-row items-center justify-between py-4">
              <div className="flex items-center gap-2">
                <ShieldAlert className="w-5 h-5" />
                <CardTitle className="text-sm">Health indicators</CardTitle>
              </div>
              <div className="flex gap-2">
                {hasNutrition ? (
                  <>
                    <AssessmentBadge severity={assessSugarSeverity(product)} nutrient="Sugar" />
                    <AssessmentBadge severity={assessSodiumSeverity(product)} nutrient="Sodium" />
                  </>
                ) : (
                  <Badge variant="outline">Data unavailable</Badge>
                )}
              </div>
            </CardHeader>
            {hasNutrition ? (
              <CardContent className="pt-0 space-y-3">
                <AssessmentCallout
                  nutrient="Sugar"
                  value={nutrition.freeSugar.perServing ?? nutrition.addedSugar.perServing ?? nutrition.totalSugar.perServing}
                  unit="g"
                  severity={assessSugarSeverity(product)}
                  per100g={nutrition.freeSugar.per100g ?? nutrition.addedSugar.per100g ?? nutrition.totalSugar.per100g}
                />
                <Separator />
                <AssessmentCallout
                  nutrient="Sodium"
                  value={nutrition.sodium.perServing}
                  unit="mg"
                  severity={assessSodiumSeverity(product)}
                  per100g={nutrition.sodium.per100g}
                />
                <Separator />
                <p className="text-xs text-muted-foreground">
                  Product-level flags are screening indicators based on
                  demonstration thresholds — not medical diagnoses or personalised
                  dietary advice.
                </p>
              </CardContent>
            ) : (
              <CardContent className="pt-4 text-center">
                <p className="text-sm text-muted-foreground">
                  Nutrition information is not available for this product.
                </p>
              </CardContent>
            )}
          </Card>

          {/* Nutrition panel */}
          {hasNutrition && (
            <Card>
              <CardHeader>
                <CardTitle className="text-sm">Nutrition facts</CardTitle>
                <p className="text-xs text-muted-foreground">
                  Per {nutrition.servingSize} and per 100 g/ml
                </p>
              </CardHeader>
              <CardContent>
                <NutritionPanel nutrition={nutrition} />
              </CardContent>
            </Card>
          )}

          {/* Ingredients */}
          {product.ingredients && (
            <Card>
              <CardHeader>
                <CardTitle className="text-sm">Ingredients</CardTitle>
                <p className="text-xs text-muted-foreground">
                  Listed in packaging order
                </p>
              </CardHeader>
              <CardContent>
                <p className="text-sm text-muted-foreground">
                  {product.ingredients.toLowerCase() === 'data unavailable'
                    ? 'Ingredients information is not available.'
                    : product.ingredients}
                </p>
              </CardContent>
            </Card>
          )}

          {/* Allergens */}
          {product.allergens.length > 0 && (
            <Card>
              <CardHeader>
                <CardTitle className="text-sm">Allergen information</CardTitle>
              </CardHeader>
              <CardContent>
                {product.allergens.some((a) => a.toLowerCase() === 'data unavailable') ? (
                  <p className="text-sm text-muted-foreground">
                    Allergen information is not available for this product.
                  </p>
                ) : (
                  <div className="flex flex-wrap gap-2">
                    {product.allergens.map((a: string) => (
                      <Badge key={a} variant="destructive" className="capitalize">
                        {a}
                      </Badge>
                    ))}
                  </div>
                )}
              </CardContent>
            </Card>
          )}

          {/* Description */}
          {product.description && (
            <Card>
              <CardHeader>
                <CardTitle className="text-sm">About this product</CardTitle>
              </CardHeader>
              <CardContent>
                <p className="text-sm text-muted-foreground">
                  {product.description}
                </p>
              </CardContent>
            </Card>
          )}
        </div>
      </div>

      {/* Related products */}
      {related.length > 0 && (
        <section className="mt-12 border-t pt-8">
          <div className="flex items-center justify-between mb-4">
            <SectionTitle>Related products</SectionTitle>
            <Link to={`/brands/${product.brandSlug}`} className="text-sm text-primary hover:underline">
              View all from {product.brand}
            </Link>
          </div>
          <Grid>
            {related.map((p: Product) => (
              <ProductCard key={p.id} product={p} />
            ))}
          </Grid>
        </section>
      )}
    </PageContainer>
  )
}

function InfoRow({ label, value }: { label: string; value: string }) {
  return (
    <div className="flex justify-between text-sm border-b pb-2 last:border-0">
      <span className="text-muted-foreground">{label}</span>
      <span className="text-foreground">{value}</span>
    </div>
  )
}

function assessSugarSeverity(p: Product): 'ok' | 'moderate' | 'high' | 'unknown' {
  if (!p.nutrition) return 'unknown'
  const v =
    p.nutrition.freeSugar.perServing ??
    p.nutrition.addedSugar.perServing ??
    p.nutrition.totalSugar.perServing
  if (v == null) return 'unknown'
  if (v >= 20) return 'high'
  if (v >= 10) return 'moderate'
  return 'ok'
}

function assessSodiumSeverity(p: Product): 'ok' | 'moderate' | 'high' | 'unknown' {
  if (!p.nutrition) return 'unknown'
  const v = p.nutrition.sodium.perServing
  if (v == null) return 'unknown'
  if (v >= 600) return 'high'
  if (v >= 300) return 'moderate'
  return 'ok'
}

function AssessmentCallout({
  nutrient,
  value,
  unit,
  severity,
  per100g,
}: {
  nutrient: string
  value: number | null
  unit: string
  severity: 'ok' | 'moderate' | 'high' | 'unknown'
  per100g: number | null
}) {
  const referenceLine =
    severity !== 'unknown' && per100g != null
      ? ` Reference: ${per100g}${unit === 'mg' ? ' mg' : ' g'} per 100 g/ml.`
      : ''

  const configs = {
    ok: {
      type: 'info' as const,
      title: `Low ${nutrient}`,
      message: `Per serving: ${value}${unit} — within demonstration reference range.${referenceLine}`,
    },
    moderate: {
      type: 'moderate' as const,
      title: `Moderate ${nutrient}`,
      message: `Per serving: ${value}${unit} — above the moderate demonstration threshold.${referenceLine}`,
    },
    high: {
      type: 'high' as const,
      title: `High ${nutrient}`,
      message: `Per serving: ${value}${unit} — exceeds the high demonstration threshold.${referenceLine}`,
    },
    unknown: {
      type: 'info' as const,
      title: `${nutrient} data unavailable`,
      message: 'No value provided — cannot assess against demonstration thresholds.',
    },
  }
  const c = configs[severity]

  return (
    <WarningCallout type={c.type} title={c.title} message={c.message} />
  )
}

export default ProductDetail
