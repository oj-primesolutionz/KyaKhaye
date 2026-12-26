import { Flame, Droplets } from 'lucide-react'
import { Card, CardContent, CardHeader, CardTitle } from '@/components/ui/card'
import { Separator } from '@/components/ui/separator'
import type { NutritionFacts } from '@/types'

function formatValue(value: number | null, unit: string): string {
  if (value === null) return 'Data unavailable'
  return `${value}${unit}`
}

interface NutritionRowProps {
  label: string
  value: string
  per100g: string
  Icon: React.ElementType
}

function NutritionRow({ label, value, per100g, Icon }: NutritionRowProps) {
  return (
    <tr className="border-b text-sm">
      <td className="py-3 text-left font-medium text-foreground">
        <span className="flex items-center gap-2">
          <Icon className="w-4 h-4 text-muted-foreground" />
          {label}
        </span>
      </td>
      <td className="py-3 text-right text-muted-foreground">{value}</td>
      <td className="py-3 text-right text-xs text-muted-foreground/80">
        {per100g}
      </td>
    </tr>
  )
}

interface NutritionPanelProps {
  nutrition: NutritionFacts
}

export function NutritionPanel({ nutrition }: NutritionPanelProps) {
  const serving = nutrition.servingSize

  return (
    <Card>
      <CardHeader>
        <CardTitle className="text-sm">Nutrition facts</CardTitle>
        <p className="text-xs text-muted-foreground">
          Values shown per {serving} and per 100 g/ml
        </p>
      </CardHeader>
      <CardContent>
        <div className="overflow-x-auto">
          <table className="w-full text-left text-sm">
            <thead>
              <tr className="text-xs text-muted-foreground/70 border-b">
                <th className="pb-3 font-medium">Nutrient</th>
                <th className="pb-3 text-right">Per serving</th>
                <th className="pb-3 text-right">Per 100 g/ml</th>
              </tr>
            </thead>
            <tbody className="divide-y">
              <NutritionRow
                label="Energy"
                value={formatValue(nutrition.energy.perServing, 'kcal')}
                per100g={formatValue(nutrition.energy.per100g, 'kcal')}
                Icon={Flame}
              />
              <NutritionRow
                label="Total fat"
                value={formatValue(nutrition.totalFat.perServing, 'g')}
                per100g={formatValue(nutrition.totalFat.per100g, 'g')}
                Icon={Droplets}
              />
              <NutritionRow
                label="Saturated fat"
                value={formatValue(nutrition.saturatedFat.perServing, 'g')}
                per100g={formatValue(nutrition.saturatedFat.per100g, 'g')}
                Icon={Droplets}
              />
              <NutritionRow
                label="Trans fat"
                value={formatValue(nutrition.transFat.perServing, 'g')}
                per100g={formatValue(nutrition.transFat.per100g, 'g')}
                Icon={Droplets}
              />
              <NutritionRow
                label="Carbohydrates"
                value={formatValue(nutrition.carbohydrates.perServing, 'g')}
                per100g={formatValue(nutrition.carbohydrates.per100g, 'g')}
                Icon={Droplets}
              />
              <NutritionRow
                label="Total sugar"
                value={formatValue(nutrition.totalSugar.perServing, 'g')}
                per100g={formatValue(nutrition.totalSugar.per100g, 'g')}
                Icon={Flame}
              />
              <NutritionRow
                label="Added sugar"
                value={formatValue(nutrition.addedSugar.perServing, 'g')}
                per100g={formatValue(nutrition.addedSugar.per100g, 'g')}
                Icon={Flame}
              />
              <NutritionRow
                label="Free sugar"
                value={formatValue(nutrition.freeSugar.perServing, 'g')}
                per100g={formatValue(nutrition.freeSugar.per100g, 'g')}
                Icon={Flame}
              />
              <NutritionRow
                label="Dietary fibre"
                value={formatValue(nutrition.dietaryFibre.perServing, 'g')}
                per100g={formatValue(nutrition.dietaryFibre.per100g, 'g')}
                Icon={Droplets}
              />
              <NutritionRow
                label="Protein"
                value={formatValue(nutrition.protein.perServing, 'g')}
                per100g={formatValue(nutrition.protein.per100g, 'g')}
                Icon={Droplets}
              />
              <NutritionRow
                label="Sodium"
                value={formatValue(nutrition.sodium.perServing, 'mg')}
                per100g={formatValue(nutrition.sodium.per100g, 'mg')}
                Icon={Droplets}
              />
              <NutritionRow
                label="Salt"
                value={formatValue(nutrition.salt.perServing, 'g')}
                per100g={formatValue(nutrition.salt.per100g, 'g')}
                Icon={Droplets}
              />
            </tbody>
          </table>
        </div>
        <Separator className="my-4" />
        <p className="text-xs text-muted-foreground">
          Per-100 g/ml values are reference densities; per-serving values are
          based on the stated serving size. 'Data unavailable' means the value
          was not provided — it is not estimated or assumed.
        </p>
      </CardContent>
    </Card>
  )
}
