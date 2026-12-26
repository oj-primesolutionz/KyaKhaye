import * as React from 'react'
import { cn } from '@/lib/utils'

export interface PopoverProps extends React.HTMLAttributes<HTMLDivElement> {
  children: React.ReactNode
}

export interface PopoverTriggerProps extends React.ButtonHTMLAttributes<HTMLButtonElement> {}

export interface PopoverContentProps extends React.HTMLAttributes<HTMLDivElement> {
  open?: boolean
  onClose?: () => void
  align?: 'start' | 'center' | 'end'
}

const Popover: React.FC<PopoverProps> = ({ children, ...props }) => (
  <div {...props}>{children}</div>
)
Popover.displayName = 'Popover'

const PopoverTrigger: React.FC<PopoverTriggerProps> = ({ children, ...props }) => (
  <button {...props}>{children}</button>
)
PopoverTrigger.displayName = 'PopoverTrigger'

const PopoverContent: React.FC<PopoverContentProps> = ({
  open = false,
  onClose,
  className,
  children,
  ...props
}) => {
  if (!open) return null
  return (
    <>
      <div
        className="fixed inset-0 z-40"
        onClick={onClose}
      />
      <div
        className={cn(
          'fixed z-50 w-64 rounded-md border bg-popover text-popover-foreground shadow-lg',
          className,
        )}
        {...props}
      >
        {children}
      </div>
    </>
  )
}
PopoverContent.displayName = 'PopoverContent'

export { Popover, PopoverTrigger, PopoverContent }
