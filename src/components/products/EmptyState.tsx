import { AlertCircle, Search } from 'lucide-react'
import { Button } from '@/components/ui/button'
import { Link } from 'react-router-dom'

interface EmptyStateProps {
  title: string
  description?: string
  icon?: React.ElementType
  action?: React.ReactNode
}

export function EmptyState({
  title,
  description,
  icon: Icon = AlertCircle,
  action,
}: EmptyStateProps) {
  return (
    <div className="flex flex-col items-center justify-center py-20 text-center">
      <div className="mb-4 rounded-full bg-muted p-3 text-muted-foreground">
        <Icon className="w-8 h-8" />
      </div>
      <h3 className="text-lg font-semibold">{title}</h3>
      {description && (
        <p className="text-sm text-muted-foreground mt-1 max-w-[400px]">
          {description}
        </p>
      )}
      {action && (
        <div className="mt-6 flex items-center gap-3">{action}</div>
      )}
    </div>
  )
}

export function EmptySearch() {
  return (
    <EmptyState
      icon={Search}
      title="No products found"
      description="Try adjusting your search or filters."
      action={
        <Link to="/products">
          <Button variant="outline">Clear filters</Button>
        </Link>
      }
    />
  )
}

export default EmptyState
