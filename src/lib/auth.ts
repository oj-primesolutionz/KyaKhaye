/*
 * Supabase Auth helpers (Phase 4)
 * --------------------------------
 * Auth state management, sign-in/sign-up, and session helpers.
 * Only the public anon key is used — never the service-role key.
 */

import { supabase } from '@/lib/supabase'
import type { Database } from '@/types/database'

export type UserProfile = Database['public']['Tables']['user_profiles']['Row']
export type UserRole = UserProfile['role']

export interface AuthUser {
  id: string
  email: string | null
  full_name: string | null
  role: UserRole
}

/* ---------------------------------------------------------------- auth state */

export function getSession() {
  return supabase.auth.getSession()
}

export function signUp(email: string, password: string, fullName?: string) {
  return supabase.auth.signUp({
    email,
    password,
    options: { data: { full_name: fullName ?? null } },
  })
}

export function signIn(email: string, password: string) {
  return supabase.auth.signInWithPassword({ email, password })
}

export function signOut() {
  return supabase.auth.signOut()
}

export function onAuthStateChange(callback: (user: AuthUser | null) => void) {
  const { data: sub } = supabase.auth.onAuthStateChange(async (event, session) => {
    if (event === 'SIGNED_IN' || event === 'TOKEN_REFRESHED') {
      const profile = await fetchProfile(session?.user?.id ?? '')
      callback(profile ? toAuthUser(profile) : null)
    } else if (event === 'SIGNED_OUT') {
      callback(null)
    } else {
      callback(null)
    }
  })
  return sub
}

/* ---------------------------------------------------------------- profile helpers */

async function fetchProfile(userId: string): Promise<UserProfile | null> {
  const { data, error } = await supabase
    .from('user_profiles')
    .select('*')
    .eq('id', userId)
    .maybeSingle()

  if (error || !data) return null
  return data
}

export async function getCurrentUser(): Promise<AuthUser | null> {
  const { data } = await supabase.auth.getUser()
  if (!data.user) return null
  const profile = await fetchProfile(data.user.id)
  return profile ? toAuthUser(profile) : null
}

function toAuthUser(profile: UserProfile): AuthUser {
  return {
    id: profile.id,
    email: profile.email ?? null,
    full_name: profile.full_name ?? null,
    role: profile.role,
  }
}

export function isAdmin(user: AuthUser | null): boolean {
  return user?.role === 'admin'
}

export function isEditor(user: AuthUser | null): boolean {
  return user?.role === 'admin' || user?.role === 'editor'
}

/* ---------------------------------------------------------------- route guards */

export type AuthCallback = (user: AuthUser | null) => void
