import { AlertTriangle, Clock, Info } from 'lucide-react'
import { Badge } from '@/components/ui/badge'
import { cn } from '@/lib/utils'
import {
  severityColor,
  severityLabel,
} from '@/lib/assessment'
import type { Severity } from '@/types'

interface AssessmentBadgeProps {
  severity: Severity | 'unknown'
  nutrient?: string
  showLabel?: boolean
}

export function AssessmentBadge({
  severity,
  nutrient,
  showLabel = true,
}: AssessmentBadgeProps) {
  const { bg, text, border } = severityColor(severity)
  const label = nutrient ? `${nutrient}: ${severityLabel(severity)}` : severityLabel(severity)

  return (
    <Badge variant="outline" className={cn(bg, text, border)}>
      <span className="flex items-center gap-1.5">
        <span
          className="inline-block w-2 h-2 rounded-full"
          style={{ backgroundColor: 'currentColor' }}
          aria-label={severityLabel(severity)}
        >
          ●
        </span>
        {showLabel && <span className="text-xs font-medium">{label}</span>}
      </span>
    </Badge>
  )
}

interface SeverityPillProps {
  severity: Severity | 'unknown'
}

export function SeverityPill({ severity }: SeverityPillProps) {
  const { bg, text, border } = severityColor(severity)
  return (
    <span className={cn('inline-flex items-center gap-1.5 rounded-full px-2.5 py-0.5', bg, text, border)}>
      <span className="inline-block w-2 h-2 rounded-full" />
      <span className="text-xs font-semibold uppercase tracking-wider">
        {severityLabel(severity)}
      </span>
    </span>
  )
}

interface WarningCalloutProps {
  title: string
  message: string
  type: 'high' | 'moderate' | 'info'
}

export function WarningCallout({ title, message, type }: WarningCalloutProps) {
  const variants = {
    high: {
      bg: 'bg-red-50',
      border: 'border-red-100',
      text: 'text-red-800',
      icon: <AlertTriangle className="w-5 h-5 flex-shrink-0" />,
    },
    moderate: {
      bg: 'bg-amber-50',
      border: 'border-amber-100',
      text: 'text-amber-800',
      icon: <Clock className="w-5 h-5 flex-shrink-0" />,
    },
    info: {
      bg: 'bg-blue-50',
      border: 'border-blue-100',
      text: 'text-blue-800',
      icon: <Info className="w-5 h-5 flex-shrink-0" />,
    },
  }
  const v = variants[type]

  return (
    <div className={cn('rounded-lg border p-4', v.bg, v.border)}>
      <div className="flex gap-3">
        {v.icon}
        <div>
          <h4 className={cn('font-semibold', v.text)}>{title}</h4>
          <p className="text-sm mt-0.5">{message}</p>
        </div>
      </div>
    </div>
  )
}
