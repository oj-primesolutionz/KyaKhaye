/*
 * RequireAuth (Phase 4)
 * ---------------------
 * Route wrapper that requires authentication. Redirects to /auth/login
 * when the user is not signed in. Shows a loading state while auth state
 * is being resolved by the AuthProvider.
 */

import { useEffect } from 'react'
import { useNavigate } from 'react-router-dom'
import { useAuth } from '@/contexts/AuthContext'
import { isAdmin, isEditor } from '@/lib/auth'

export function RequireAuth({ children }: { children: React.ReactNode }) {
  const { user, loading } = useAuth()
  const navigate = useNavigate()

  useEffect(() => {
    if (!loading && !user) {
      navigate('/auth/login')
    }
  }, [user, loading, navigate])

  if (loading || !user) return null

  return <>{children}</>
}

export function RequireRole({
  children,
  role,
}: {
  children: React.ReactNode
  role: 'admin' | 'editor'
}) {
  const { user } = useAuth()
  const navigate = useNavigate()

  const allowed = role === 'admin' ? isAdmin(user) : isEditor(user)

  useEffect(() => {
    if (!user || !allowed) {
      navigate('/auth/login')
    }
  }, [user, allowed, navigate])

  if (!user || !allowed) return null

  return <>{children}</>
}
