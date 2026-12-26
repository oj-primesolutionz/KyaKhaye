import { Link, useLocation, useSearchParams } from 'react-router-dom'
import { Search, Menu, X, ShoppingBag } from 'lucide-react'
import { useState } from 'react'
import { cn } from '@/lib/utils'
import { Button } from '@/components/ui/button'
import { Input } from '@/components/ui/input'

export const NAV_LINKS = [
  { to: '/', label: 'Home' },
  { to: '/products', label: 'Explore Products' },
  { to: '/categories', label: 'Categories' },
  { to: '/brands', label: 'Brands' },
  { to: '/about', label: 'About' },
] as const

interface NavbarProps {
  cartCount?: number
}

export function Navbar({ cartCount = 0 }: NavbarProps = {}) {
  const location = useLocation()
  const [searchParams] = useSearchParams()
  const [open, setOpen] = useState(false)
  const [query, setQuery] = useState(searchParams.get('q') ?? '')

  const handleSubmit = (e: React.FormEvent) => {
    e.preventDefault()
    if (!query.trim()) return
    // navigate handled by form action below
  }

  return (
    <nav className="sticky top-0 z-40 border-b bg-background/95 backdrop-blur supports-[backdrop-filter]:bg-background/80">
      <div className="flex flex-col lg:flex-row lg:items-center lg:justify-between w-full">
        <div className="flex items-center justify-between px-4 py-3 lg:px-6 lg:py-4">
          <Link
            to="/"
            className="flex items-center gap-2 font-bold text-xl tracking-tight text-primary"
          >
            <img
              src="/logo.png"
              alt="HC"
              className="h-8 w-8 rounded-md object-contain"
            />
            <span className="font-serif">KyaKhaye</span>
          </Link>

          <div className="flex items-center gap-2">
            <Button
              variant="outline"
              size="sm"
              onClick={() => setOpen(true)}
              aria-expanded={open}
              aria-controls="mobile-menu"
              aria-label="Open mobile menu"
            >
              <Menu className="w-4 h-4" />
              <span className="sr-only">Menu</span>
            </Button>
            <Link
              to="/cart"
              className="relative p-2 text-muted-foreground hover:text-foreground transition-colors"
              aria-label="Shopping bag"
            >
              <ShoppingBag className="w-5 h-5" />
              {cartCount > 0 && (
                <span className="absolute top-1 right-1 flex h-[18px] min-w-[18px] items-center justify-center rounded-full bg-red-500 px-1.5 text-xs font-bold text-red-500 ring-1 ring-offset-background">
                  {cartCount > 9 ? '9+' : cartCount}
                </span>
              )}
            </Link>
          </div>
        </div>

        {/* Desktop search bar */}
        <div className="lg:flex-1 lg:max-w-md mx-auto lg:mx-0">
          <form
            onSubmit={handleSubmit}
            className="relative"
            action="/products"
            method="get"
          >
            <div className="flex w-full items-center rounded-xl border bg-background">
              <Search className="absolute left-3.5 top-1/2 -translate-y-1/2 w-4 h-4 text-muted-foreground" />
              <Input
                value={query}
                onChange={(e) => setQuery(e.target.value)}
                placeholder="Search products, brands, ingredients…"
                aria-label="Search products"
                className="pl-10 pr-4 h-11"
              />
              {query && (
                <button
                  type="button"
                  onClick={() => setQuery('')}
                  className="absolute right-3 top-1/2 -translate-y-1/2 text-muted-foreground hover:text-foreground"
                >
                  <X className="w-4 h-4" />
                </button>
              )}
            </div>
          </form>
        </div>
      </div>

      {/* Mobile drawer */}
      <div
        id="mobile-menu"
        role="dialog"
        aria-modal="true"
        aria-labelledby="mobile-menu-title"
        className={cn(
          'fixed inset-0 z-50 flex h-full w-full flex-col lg:hidden',
          open ? 'translate-x-0' : 'translate-x-full',
          'transition-transform duration-300 ease-in-out',
        )}
      >
        <div className="flex items-center justify-between px-4 py-3 border-b bg-background">
          <Link
            to="/"
            className="font-bold text-xl tracking-tight text-primary"
          >
            KyaKhaye
          </Link>
          <button
            onClick={() => setOpen(false)}
            aria-label="Close menu"
            className="text-muted-foreground hover:text-foreground transition-colors"
          >
            <X className="w-5 h-5" />
          </button>
        </div>
        <div className="flex-1 overflow-y-auto px-4 py-4 space-y-2">
          {NAV_LINKS.map((link) => (
            <Link
              key={link.to}
              to={link.to}
              onClick={() => setOpen(false)}
              className={cn(
                'flex items-center gap-3 px-3 py-2.5 rounded-lg text-sm font-medium transition-colors',
                location.pathname === link.to
                  ? 'bg-accent text-accent-foreground'
                  : 'text-muted-foreground hover:bg-accent hover:text-accent-foreground',
              )}
            >
              {link.label}
            </Link>
          ))}
        </div>
      </div>
    </nav>
  )
}

export default Navbar
