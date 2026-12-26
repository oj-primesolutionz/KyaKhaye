/*
 * AdminLayout (Phase 4)
 * ---------------------
 * Sidebar layout for admin pages. Requires authentication via AuthProvider.
 */

import { Outlet, useNavigate, useLocation } from 'react-router-dom'
import { useAuth } from '@/contexts/AuthContext'
import { ShieldAlert, LogOut, Home, Package, Users, Upload } from 'lucide-react'
import { Link } from 'react-router-dom'

interface NavItem {
  href: string
  label: string
  icon: React.ElementType
}

const NAV_ITEMS: NavItem[] = [
  { href: '/admin', label: 'Dashboard', icon: Home },
  { href: '/admin/products', label: 'Products', icon: Package },
  { href: '/admin/brands', label: 'Brands', icon: Users },
  { href: '/admin/categories', label: 'Categories', icon: Package },
  { href: '/admin/import', label: 'Import CSV', icon: Upload },
]

export function AdminLayout() {
  const { user, signOut } = useAuth()
  const navigate = useNavigate()
  const location = useLocation()

  const handleSignOut = async () => {
    await signOut()
    navigate('/auth/login')
  }

  if (!user) return null

  return (
    <div className="flex h-screen bg-background">
      {/* Sidebar */}
      <aside className="w-64 bg-border border-r border-border flex-shrink-0">
        <div className="p-4">
          <div className="flex items-center gap-2 mb-8">
            <ShieldAlert className="w-6 h-6 text-primary" />
            <span className="font-semibold text-foreground text-sm">Admin</span>
          </div>

          <nav className="space-y-1">
            {NAV_ITEMS.map((item) => {
              const Icon = item.icon
              return (
                <Link
                  key={item.href}
                  to={item.href}
                  className="flex items-center gap-3 px-3 py-2 rounded-md text-sm text-muted-foreground hover:bg-muted hover:text-foreground transition-colors"
                >
                  <Icon className="w-4 h-4" />
                  {item.label}
                </Link>
              )
            })}
          </nav>

          <div className="mt-8 pt-4 border-t border-border">
            <div className="flex items-center gap-2 px-3 py-2 text-sm">
              <LogOut className="w-4 h-4" />
              <span className="text-muted-foreground capitalize">{user.role}</span>
            </div>
            <button
              onClick={handleSignOut}
              className="w-full flex items-center gap-3 px-3 py-2 rounded-md text-sm text-destructive hover:bg-red-50 transition-colors"
            >
              <LogOut className="w-4 h-4" />
              Sign out
            </button>
          </div>
        </div>
      </aside>

      {/* Main content */}
      <div className="flex-1 overflow-y-auto bg-background p-6">
        <div className="flex items-center justify-between mb-6">
          <div>
            <h1 className="text-xl font-semibold text-foreground">
              {NAV_ITEMS.find((i) => location.pathname.startsWith(i.href))?.label ??
                'Admin'}
            </h1>
            <p className="text-sm text-muted-foreground">
              Manage your product catalogue
            </p>
          </div>
          <div className="flex items-center gap-2">
            <span className="px-2 py-1 rounded text-xs text-muted-foreground bg-muted">
              {user.email}
            </span>
          </div>
        </div>

        <Outlet />
      </div>
    </div>
  )
}

export default AdminLayout
