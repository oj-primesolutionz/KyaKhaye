import * as React from 'react'
import { cn } from '@/lib/utils'

export interface ScrollAreaProps extends React.HTMLAttributes<HTMLDivElement> {}

const ScrollArea: React.FC<ScrollAreaProps> = ({
  className,
  children,
  ...props
}) => (
  <div
    className={cn('overflow-auto rounded-md border', className)}
    {...props}
  >
    {children}
  </div>
)
ScrollArea.displayName = 'ScrollArea'

export { ScrollArea }
