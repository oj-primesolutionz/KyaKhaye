/*
 * AuthContext (Phase 4)
 * ---------------------
 * React context that exposes the current auth user and sign-in/sign-out
 * functions to the rest of the app. Wraps the router so every route loader
 * and page can read auth state via useAuth().
 */

import { createContext, useContext, useEffect, useState, type ReactNode } from 'react'
import {
  getCurrentUser,
  onAuthStateChange,
  signIn,
  signOut,
  signUp,
  type AuthUser,
} from '@/lib/auth'

interface AuthContextType {
  user: AuthUser | null
  loading: boolean
  isAuthenticated: boolean
  signIn: (email: string, password: string) => Promise<void>
  signUp: (email: string, password: string, fullName?: string) => Promise<void>
  signOut: () => Promise<void>
  refetch: () => Promise<void>
}

const AuthContext = createContext<AuthContextType | null>(null)

export function AuthProvider({ children }: { children: ReactNode }) {
  const [user, setUser] = useState<AuthUser | null>(null)
  const [loading, setLoading] = useState(true)

  useEffect(() => {
    let mounted = true

    const init = async () => {
      const current = await getCurrentUser()
      if (mounted) setUser(current)
      if (mounted) setLoading(false)
    }

    init()

    const authState = onAuthStateChange((u) => {
      if (mounted) {
        setUser(u)
        if (!u) setLoading(false)
      }
    })
    const subscription = (authState as any).data?.subscription ?? (authState as any).subscription

    return () => {
      mounted = false
      subscription?.unsubscribe()
    }
  }, [])

  const handleSignIn = async (email: string, password: string) => {
    const { error } = await signIn(email, password)
    if (error) throw error
  }

  const handleSignUp = async (email: string, password: string, fullName?: string) => {
    const { error } = await signUp(email, password, fullName)
    if (error) throw error
  }

  const handleSignOut = async () => {
    const { error } = await signOut()
    if (error) throw error
    setUser(null)
  }

  const refetch = async () => {
    const current = await getCurrentUser()
    setUser(current)
  }

  const value: AuthContextType = {
    user,
    loading,
    isAuthenticated: !!user,
    signIn: handleSignIn,
    signUp: handleSignUp,
    signOut: handleSignOut,
    refetch,
  }

  return <AuthContext.Provider value={value}>{children}</AuthContext.Provider>
}

export function useAuth() {
  const ctx = useContext(AuthContext)
  if (!ctx) {
    throw new Error('useAuth must be used within an AuthProvider')
  }
  return ctx
}
