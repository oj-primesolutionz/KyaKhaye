/*
 * Supabase client (Phase 2)
 * -------------------------
 * Single source of truth for the Supabase client instance.
 *
 * IMPORTANT: Only the public anon key is used here. The service-role key
 * must never be exposed in frontend code — it is used only by server-side
 * admin APIs (not part of this frontend repo).
 *
 * Create `.env.local` from `.env.example` and fill in your Supabase
 * project URL and anon key before running against a real project.
 */

import { createClient } from '@supabase/supabase-js'

const supabaseUrl = import.meta.env.VITE_SUPABASE_URL
const supabaseAnonKey = import.meta.env.VITE_SUPABASE_ANON_KEY

if (!supabaseUrl || !supabaseAnonKey) {
  // Fail loudly in development so misconfiguration is caught early.
  // In production these will always be set via the hosting platform.
  throw new Error(
    'Missing VITE_SUPABASE_URL or VITE_SUPABASE_ANON_KEY environment variables. ' +
    'Copy .env.example to .env.local and fill in your Supabase project values.',
  )
}

export const supabase = createClient(supabaseUrl, supabaseAnonKey, {
  auth: {
    persistSession: true,
    autoRefreshToken: true,
  },
})

export type { Database } from '@/types/database'

// ============================================================================
// Storage helpers — product images (Supabase Storage)
// ============================================================================

const STORAGE_BUCKET = 'product-images'

/** Upload a product image to Supabase Storage. Returns the public URL. */
export async function uploadProductImage(
  productSlug: string,
  file: File,
): Promise<string> {
  const fileExt = file.name.split('.').pop() ?? 'jpg'
  const fileName = `${productSlug}/${Date.now()}.${fileExt}`

  const { error } = await supabase.storage
    .from(STORAGE_BUCKET)
    .upload(fileName, file, {
      cacheControl: '3600',
      upsert: false,
    })

  if (error) throw error

  const { data } = supabase.storage.from(STORAGE_BUCKET).getPublicUrl(fileName)
  return data.publicUrl
}

/** Delete a product image from Supabase Storage by its public URL. */
export async function deleteProductImage(publicUrl: string): Promise<void> {
  // Extract the file path from the public URL
  const url = new URL(publicUrl)
  const pathParts = url.pathname.split('/')
  // Path format: /storage/v1/object/public/product-images/{productSlug}/{fileName}
  const bucketIndex = pathParts.indexOf(STORAGE_BUCKET)
  if (bucketIndex === -1) return
  const filePath = pathParts.slice(bucketIndex + 1).join('/')

  const { error } = await supabase.storage.from(STORAGE_BUCKET).remove([filePath])
  if (error) throw error
}
