import { Link } from 'react-router-dom'
import { Flame, Droplets } from 'lucide-react'
import { Card, CardContent, CardFooter, CardTitle } from '@/components/ui/card'
import { Badge } from '@/components/ui/badge'
import { Button } from '@/components/ui/button'
import type { Product } from '@/types'

interface ProductCardProps {
  product: Product
  showAssessment?: boolean
}

export function ProductCard({ product, showAssessment = true }: ProductCardProps) {
  const imageUrl =
    product.imageUrl ??
    `https://ui-avatars.com/api/?name=${encodeURIComponent(product.name)}&background=random&color=fff&size=400`

  return (
    <Card className="overflow-hidden transition-shadow hover:shadow-md">
      <div className="relative aspect-video overflow-hidden bg-secondary">
        <img
          src={imageUrl}
          alt={product.name}
          className="h-full w-full object-cover"
        />
        <div className="absolute top-2 right-2">
          <Badge variant="outline" className="bg-background/90 backdrop-blur-sm">
            {product.tags[0] || product.category}
          </Badge>
        </div>
        <div className="absolute bottom-2 left-2 bg-black/60 backdrop-blur px-2 py-0.5 rounded text-xs text-white">
          {product.packSize ?? '—'}
        </div>
      </div>
      <CardContent className="pt-4">
        <div className="flex items-start gap-2 mb-1">
          <CardTitle className="line-clamp-1 text-base leading-none">{product.name}</CardTitle>
          {product.isDemo && (
            <Badge variant="outline" className="ml-auto">
              Demo
            </Badge>
          )}
        </div>
        <p className="text-xs text-muted-foreground line-clamp-1">{product.brand}</p>
        {product.vegStatus && (
          <Badge
            variant="outline"
            className={
              product.vegStatus === 'Veg'
                ? 'bg-green-50 text-green-700 border-green-100'
                : 'bg-orange-50 text-orange-700 border-orange-100'
            }
          >
            {product.vegStatus}
          </Badge>
        )}
        <div className="flex items-center gap-4 pt-2 text-xs">
          <div className="flex items-center gap-1 text-muted-foreground">
            <Flame className="w-3 h-3" />
            {product.nutrition?.energy.perServing != null
              ? `${Math.round(product.nutrition.energy.perServing)} kcal`
              : '— kcal'}
          </div>
          <div className="flex items-center gap-1 text-muted-foreground">
            <Droplets className="w-3 h-3" />
            {product.nutrition?.sodium.perServing != null
              ? `${Math.round(product.nutrition.sodium.perServing)} mg Na`
              : '— Na'}
          </div>
        </div>
      </CardContent>
      {showAssessment && product.nutrition && (
        <CardFooter className="pt-2">
          <div className="flex items-center gap-2">
            <span className="text-xs font-medium text-muted-foreground">Assessment</span>
            <span className="ml-auto text-xs font-medium">
              {product.nutrition.sodium.perServing != null &&
              product.nutrition.sodium.perServing > 400
                ? 'High sodium'
                : product.nutrition.sodium.perServing != null &&
                  product.nutrition.sodium.perServing > 200
                  ? 'Moderate sodium'
                  : 'Low sodium'}
            </span>
          </div>
        </CardFooter>
      )}
      <CardFooter>
        <Link to={`/products/${product.slug}`}>
          <Button variant="outline" size="sm" className="w-full">
            View details
          </Button>
        </Link>
      </CardFooter>
    </Card>
  )
}

export default ProductCard
