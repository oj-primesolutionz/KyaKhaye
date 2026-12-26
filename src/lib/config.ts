/*
 * Application configuration (Phase 2)
 * ----------------------------------
 * Reads environment variables and provides a single source of truth for
 * feature flags and runtime configuration.
 *
 * Create `.env.local` from `.env.example` and fill in your values.
 */

export const config = {
  // When true, the app uses the local in-memory demo data store instead of
  // Supabase. Controlled by VITE_USE_DEMO_DATA env var (default: true).
  useDemoData:
    import.meta.env.VITE_USE_DEMO_DATA !== 'false',

  supabaseUrl: import.meta.env.VITE_SUPABASE_URL ?? '',
  supabaseAnonKey: import.meta.env.VITE_SUPABASE_ANON_KEY ?? '',

  // Whether to show "Data unavailable" placeholder values in the UI
  showDataUnavailable: true,
} as const
