import { useState } from 'react'
import { Filter, X, ChevronDown, ChevronRight, Search } from 'lucide-react'
import { Button } from '@/components/ui/button'
import { Input } from '@/components/ui/input'
import { Badge } from '@/components/ui/badge'
import { CardTitle } from '@/components/ui/card'
import { cn } from '@/lib/utils'
import type { Severity, FilterParams } from '@/types'

interface FilterChipProps {
  label: string
  onRemove: () => void
}

export function FilterChip({ label, onRemove }: FilterChipProps) {
  return (
    <Badge
      variant="outline"
      className="flex items-center gap-1.5 cursor-pointer bg-accent border-accent hover:bg-accent/80 transition-colors"
      onClick={onRemove}
    >
      <span className="text-xs font-medium">{label}</span>
      <X className="w-3 h-3" />
    </Badge>
  )
}

interface FilterSectionProps {
  title: string
  children: React.ReactNode
}

export function FilterSection({ title, children }: FilterSectionProps) {
  return (
    <div className="space-y-2">
      <h3 className="text-xs font-semibold uppercase tracking-wider text-muted-foreground">
        {title}
      </h3>
      <div className="grid w-full grid-cols-1 gap-2">{children}</div>
    </div>
  )
}

interface SelectProps {
  value: string
  onChange: (value: string) => void
  options: { label: string; value: string }[]
  label?: string
}

export function Select({ value, onChange, options, label }: SelectProps) {
  return (
    <div className="space-y-1.5">
      {label && <span className="text-xs font-medium text-foreground/70">{label}</span>}
      <select
        value={value}
        onChange={(e) => onChange(e.target.value)}
        className="w-full h-9 rounded-md border border-input bg-background px-3 py-2 text-sm focus:outline-none focus:ring-1 focus:ring-ring disabled:cursor-not-allowed disabled:opacity-50"
      >
        {options.map((o) => (
          <option key={o.value} value={o.value}>
            {o.label}
          </option>
        ))}
      </select>
    </div>
  )
}

interface RangeInputProps {
  label: string
  min: number | null
  max: number | null
  onChange: (field: 'min' | 'max', value: number | null) => void
  unit: string
}

export function RangeInput({
  label,
  min,
  max,
  onChange,
  unit,
}: RangeInputProps) {
  return (
    <div className="space-y-1.5">
      <span className="text-xs font-medium text-foreground/70">{label}</span>
      <div className="grid w-full grid-cols-2 gap-2">
        <input
          type="number"
          value={min ?? ''}
          onChange={(e) => onChange('min', e.target.value ? Number(e.target.value) : null)}
          className="h-9 rounded-md border border-input bg-background px-3 text-sm focus:outline-none focus:ring-1 focus:ring-ring"
          placeholder="Min"
        />
        <input
          type="number"
          value={max ?? ''}
          onChange={(e) => onChange('max', e.target.value ? Number(e.target.value) : null)}
          className="h-9 rounded-md border border-input bg-background px-3 text-sm focus:outline-none focus:ring-1 focus:ring-ring"
          placeholder="Max"
        />
      </div>
      <span className="text-xs text-muted-foreground">({unit})</span>
    </div>
  )
}

interface FiltersPanelProps {
  params: FilterParams
  onParamsChange: (params: Partial<FilterParams>) => void
  activeCount: number
  categories: { label: string; value: string }[]
  brands: { label: string; value: string }[]
  onClearAll: () => void
}

export function FiltersPanel({
  params,
  onParamsChange,
  activeCount,
  categories,
  brands,
  onClearAll,
}: FiltersPanelProps) {
  const [open, setOpen] = useState(true)

  const sugarOptions = [
    { label: 'Low', value: 'ok' },
    { label: 'Moderate', value: 'moderate' },
    { label: 'High', value: 'high' },
  ]
  const sodiumOptions = [
    { label: 'Low', value: 'ok' },
    { label: 'Moderate', value: 'moderate' },
    { label: 'High', value: 'high' },
  ]
  const sortOptions = [
    { label: 'Name (A–Z)', value: 'name' },
    { label: 'Calories (low → high)', value: 'calories' },
    { label: 'Sugar (low → high)', value: 'sugar' },
    { label: 'Sodium (low → high)', value: 'sodium' },
    { label: 'Recently added', value: 'added' },
  ]

  return (
    <aside className="hidden lg:flex flex-col h-full gap-6 border-r pr-6">
      <button
        onClick={() => setOpen(!open)}
        className="flex items-center gap-2 text-sm font-medium text-muted-foreground hover:text-foreground transition-colors lg:hidden"
      >
        {open ? <ChevronRight className="w-4 h-4" /> : <ChevronDown className="w-4 h-4" />}
        Filters
        {activeCount > 0 && (
          <Badge variant="secondary" className="ml-auto">
            {activeCount}
          </Badge>
        )}
      </button>

      {open && (
        <div className="space-y-6">
          <div className="flex items-center gap-2">
            <Filter className="w-4 h-4" />
            <CardTitle className="text-sm">Filters</CardTitle>
          </div>

          <SearchBox
            value={params.search}
            onChange={(v) => onParamsChange({ search: v })}
          />

          <FilterSection title="Category">
            {categories.map((c) => (
              <button
                key={c.value}
                onClick={() => onParamsChange({ category: c.value })}
                className={cn(
                  'flex w-full items-center gap-2 px-3 py-2 rounded-lg text-sm transition-colors',
                  params.category === c.value
                    ? 'bg-accent text-accent-foreground'
                    : 'text-muted-foreground hover:bg-secondary hover:text-foreground',
                )}
              >
                {c.label}
                {params.category === c.value && (
                  <span className="ml-auto w-4 h-4 flex items-center justify-center">
                    <ChevronDown className="w-3 h-3 fill-current" />
                  </span>
                )}
              </button>
            ))}
          </FilterSection>

          <FilterSection title="Brand">
            {brands.map((b) => (
              <button
                key={b.value}
                onClick={() => onParamsChange({ brand: b.value })}
                className={cn(
                  'flex w-full items-center gap-2 px-3 py-2 rounded-lg text-sm transition-colors',
                  params.brand === b.value
                    ? 'bg-accent text-accent-foreground'
                    : 'text-muted-foreground hover:bg-secondary hover:text-foreground',
                )}
              >
                {b.label}
                {params.brand === b.value && (
                  <span className="ml-auto w-4 h-4 flex items-center justify-center">
                    <ChevronDown className="w-3 h-3 fill-current" />
                  </span>
                )}
              </button>
            ))}
          </FilterSection>

          <FilterSection title="Sugar level">
            {sugarOptions.map((o) => (
              <button
                key={o.value}
                onClick={() => onParamsChange({ sugarLevel: o.value as Severity })}
                className={cn(
                  'flex w-full items-center gap-2 px-3 py-2 rounded-lg text-sm transition-colors',
                  params.sugarLevel === o.value
                    ? 'bg-accent text-accent-foreground'
                    : 'text-muted-foreground hover:bg-secondary hover:text-foreground',
                )}
              >
                {o.label}
                {params.sugarLevel === o.value && (
                  <span className="ml-auto w-4 h-4 flex items-center justify-center">
                    <ChevronDown className="w-3 h-3 fill-current" />
                  </span>
                )}
              </button>
            ))}
          </FilterSection>

          <FilterSection title="Sodium level">
            {sodiumOptions.map((o) => (
              <button
                key={o.value}
                onClick={() => onParamsChange({ sodiumLevel: o.value as Severity })}
                className={cn(
                  'flex w-full items-center gap-2 px-3 py-2 rounded-lg text-sm transition-colors',
                  params.sodiumLevel === o.value
                    ? 'bg-accent text-accent-foreground'
                    : 'text-muted-foreground hover:bg-secondary hover:text-foreground',
                )}
              >
                {o.label}
                {params.sodiumLevel === o.value && (
                  <span className="ml-auto w-4 h-4 flex items-center justify-center">
                    <ChevronDown className="w-3 h-3 fill-current" />
                  </span>
                )}
              </button>
            ))}
          </FilterSection>

          <RangeInput
            label="Calorie range"
            min={params.calories.min}
            max={params.calories.max}
            unit="kcal"
            onChange={(field, value) =>
              onParamsChange({
                calories: { ...params.calories, [field]: value },
              })
            }
          />

          <FilterSection title="Sort by">
            <Select
              value={params.sort}
              onChange={(v) => onParamsChange({ sort: v as FilterParams['sort'] })}
              options={sortOptions}
            />
          </FilterSection>

          <div className="pt-4 border-t flex gap-2">
            <Button variant="outline" size="sm" onClick={onClearAll} className="flex-1">
              Clear all
            </Button>
          </div>
        </div>
      )}
    </aside>
  )
}

function SearchBox({ value, onChange }: { value: string; onChange: (v: string) => void }) {
  return (
    <div className="relative mb-4">
      <Input
        value={value}
        onChange={(e) => onChange(e.target.value)}
        placeholder="Search products…"
        className="h-9 pl-8 pr-3 text-sm"
      />
      <div className="absolute left-3 top-1/2 -translate-y-1/2">
        <Search className="w-4 h-4 text-muted-foreground" />
      </div>
    </div>
  )
}
