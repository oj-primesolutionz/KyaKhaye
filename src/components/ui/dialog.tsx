import * as React from 'react'
import { cn } from '@/lib/utils'

export interface DialogProps extends React.HTMLAttributes<HTMLDivElement> {
  open: boolean
  onOpenChange: (open: boolean) => void
  children: React.ReactNode
}

export interface DialogTriggerProps extends React.ButtonHTMLAttributes<HTMLButtonElement> {}

export interface DialogContentProps extends React.HTMLAttributes<HTMLDivElement> {
  open?: boolean
  onClose?: () => void
}

export interface DialogOverlayProps extends React.HTMLAttributes<HTMLDivElement> {
  open?: boolean
}

const Dialog: React.FC<DialogProps> = ({ open, children, ...props }) => (
  <div {...props}>{open ? children : null}</div>
)
Dialog.displayName = 'Dialog'

const DialogTrigger: React.FC<DialogTriggerProps> = ({ children, ...props }) => (
  <button {...props}>{children}</button>
)
DialogTrigger.displayName = 'DialogTrigger'

const DialogContent: React.FC<DialogContentProps> = ({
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
        className={cn('fixed inset-0 z-50 bg-black/40 backdrop-blur-sm', className)}
        onClick={onClose}
        {...props}
      />
      <div
        className={cn(
          'fixed left-[50%] top-[50%] z-50 grid w-full max-w-lg translate-x-[-50%] translate-y-[-50%] gap-4 border bg-background p-6 shadow-lg sm:rounded-lg',
          className,
        )}
        role="dialog"
        aria-modal="true"
        onClick={(e) => e.stopPropagation()}
      >
        {children}
        <button
          onClick={onClose}
          className="absolute right-4 top-4 rounded-sm opacity-70 hover:opacity-100 focus:outline-none"
          aria-label="Close"
        >
          ✕
        </button>
      </div>
    </>
  )
}
DialogContent.displayName = 'DialogContent'

const DialogOverlay: React.FC<DialogOverlayProps> = ({ open = false, ...props }) => {
  if (!open) return null
  return (
    <div className="fixed inset-0 z-50 bg-black/40 backdrop-blur-sm" {...props} />
  )
}
DialogOverlay.displayName = 'DialogOverlay'

export {
  Dialog,
  DialogTrigger,
  DialogContent,
  DialogOverlay,
}
