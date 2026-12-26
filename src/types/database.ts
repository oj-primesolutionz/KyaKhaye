/*
 * Supabase database types (Phase 2)
 * ---------------------------------
 * These types mirror the `supabase/migrations/001_initial_schema.sql` schema.
 * They are used by the Supabase client for type-safe queries.
 *
 * To regenerate from a live project, run:
 *   npx supabase gen types typescript --local > src/types/database.ts
 */

export type Database = {
  public: {
    Tables: {
      brands: {
        Row: {
          id: string
          slug: string
          name: string
          logo_url: string | null
          description: string | null
          is_demo: boolean
          created_at: string
          updated_at: string
        }
        Insert: {
          id?: string
          slug: string
          name: string
          logo_url?: string | null
          description?: string | null
          is_demo?: boolean
          created_at?: string
          updated_at?: string
        }
        Update: {
          id?: string
          slug?: string
          name?: string
          logo_url?: string | null
          description?: string | null
          is_demo?: boolean
          created_at?: string
          updated_at?: string
        }
      }
      categories: {
        Row: {
          id: string
          slug: string
          name: string
          description: string | null
          is_demo: boolean
          created_at: string
          updated_at: string
        }
        Insert: {
          id?: string
          slug: string
          name: string
          description?: string | null
          is_demo?: boolean
          created_at?: string
          updated_at?: string
        }
        Update: {
          id?: string
          slug?: string
          name?: string
          description?: string | null
          is_demo?: boolean
          created_at?: string
          updated_at?: string
        }
      }
      products: {
        Row: {
          id: string
          slug: string
          name: string
          brand_id: string | null
          category_id: string | null
          parent_company: string | null
          type: string | null
          description: string | null
          barcode: string | null
          pack_size: string | null
          serving_size: string | null
          serving_unit: string | null
          image_url: string | null
          tags: string[]
          veg_status: string | null
          source_url: string | null
          is_demo: boolean
          added_at: string
          created_at: string
          updated_at: string
        }
        Insert: {
          id?: string
          slug: string
          name: string
          brand_id?: string | null
          category_id?: string | null
          parent_company?: string | null
          type?: string | null
          description?: string | null
          barcode?: string | null
          pack_size?: string | null
          serving_size?: string | null
          serving_unit?: string | null
          image_url?: string | null
          tags?: string[]
          veg_status?: string | null
          source_url?: string | null
          is_demo?: boolean
          added_at?: string
          created_at?: string
          updated_at?: string
        }
        Update: {
          id?: string
          slug?: string
          name?: string
          brand_id?: string | null
          category_id?: string | null
          parent_company?: string | null
          type?: string | null
          description?: string | null
          barcode?: string | null
          pack_size?: string | null
          serving_size?: string | null
          serving_unit?: string | null
          image_url?: string | null
          tags?: string[]
          veg_status?: string | null
          source_url?: string | null
          is_demo?: boolean
          added_at?: string
          created_at?: string
          updated_at?: string
        }
      }
      nutrition_facts: {
        Row: {
          id: string
          product_id: string
          serving_size: string
          serving_size_grams: number
          energy_kcal_per_serving: number | null
          energy_kcal_per_100g: number | null
          total_fat_g_per_serving: number | null
          total_fat_g_per_100g: number | null
          saturated_fat_g_per_serving: number | null
          saturated_fat_g_per_100g: number | null
          trans_fat_g_per_serving: number | null
          trans_fat_g_per_100g: number | null
          carbohydrates_g_per_serving: number | null
          carbohydrates_g_per_100g: number | null
          total_sugar_g_per_serving: number | null
          total_sugar_g_per_100g: number | null
          added_sugar_g_per_serving: number | null
          added_sugar_g_per_100g: number | null
          free_sugar_g_per_serving: number | null
          free_sugar_g_per_100g: number | null
          dietary_fibre_g_per_serving: number | null
          dietary_fibre_g_per_100g: number | null
          protein_g_per_serving: number | null
          protein_g_per_100g: number | null
          sodium_mg_per_serving: number | null
          sodium_mg_per_100g: number | null
          salt_g_per_serving: number | null
          salt_g_per_100g: number | null
          created_at: string
          updated_at: string
        }
        Insert: {
          id?: string
          product_id: string
          serving_size: string
          serving_size_grams: number
          energy_kcal_per_serving?: number | null
          energy_kcal_per_100g?: number | null
          total_fat_g_per_serving?: number | null
          total_fat_g_per_100g?: number | null
          saturated_fat_g_per_serving?: number | null
          saturated_fat_g_per_100g?: number | null
          trans_fat_g_per_serving?: number | null
          trans_fat_g_per_100g?: number | null
          carbohydrates_g_per_serving?: number | null
          carbohydrates_g_per_100g?: number | null
          total_sugar_g_per_serving?: number | null
          total_sugar_g_per_100g?: number | null
          added_sugar_g_per_serving?: number | null
          added_sugar_g_per_100g?: number | null
          free_sugar_g_per_serving?: number | null
          free_sugar_g_per_100g?: number | null
          dietary_fibre_g_per_serving?: number | null
          dietary_fibre_g_per_100g?: number | null
          protein_g_per_serving?: number | null
          protein_g_per_100g?: number | null
          sodium_mg_per_serving?: number | null
          sodium_mg_per_100g?: number | null
          salt_g_per_serving?: number | null
          salt_g_per_100g?: number | null
          created_at?: string
          updated_at?: string
        }
        Update: {
          id?: string
          product_id?: string
          serving_size?: string
          serving_size_grams?: number
          energy_kcal_per_serving?: number | null
          energy_kcal_per_100g?: number | null
          total_fat_g_per_serving?: number | null
          total_fat_g_per_100g?: number | null
          saturated_fat_g_per_serving?: number | null
          saturated_fat_g_per_100g?: number | null
          trans_fat_g_per_serving?: number | null
          trans_fat_g_per_100g?: number | null
          carbohydrates_g_per_serving?: number | null
          carbohydrates_g_per_100g?: number | null
          total_sugar_g_per_serving?: number | null
          total_sugar_g_per_100g?: number | null
          added_sugar_g_per_serving?: number | null
          added_sugar_g_per_100g?: number | null
          free_sugar_g_per_serving?: number | null
          free_sugar_g_per_100g?: number | null
          dietary_fibre_g_per_serving?: number | null
          dietary_fibre_g_per_100g?: number | null
          protein_g_per_serving?: number | null
          protein_g_per_100g?: number | null
          sodium_mg_per_serving?: number | null
          sodium_mg_per_100g?: number | null
          salt_g_per_serving?: number | null
          salt_g_per_100g?: number | null
          created_at?: string
          updated_at?: string
        }
      }
      ingredients: {
        Row: {
          id: string
          name: string
          is_demo: boolean
          created_at: string
        }
        Insert: {
          id?: string
          name: string
          is_demo?: boolean
          created_at?: string
        }
        Update: {
          id?: string
          name?: string
          is_demo?: boolean
          created_at?: string
        }
      }
      product_ingredients: {
        Row: {
          id: string
          product_id: string
          ingredient_id: string
          position: number
        }
        Insert: {
          id?: string
          product_id: string
          ingredient_id: string
          position: number
        }
        Update: {
          id?: string
          product_id?: string
          ingredient_id?: string
          position?: number
        }
      }
      allergens: {
        Row: {
          id: string
          name: string
          is_demo: boolean
          created_at: string
        }
        Insert: {
          id?: string
          name: string
          is_demo?: boolean
          created_at?: string
        }
        Update: {
          id?: string
          name?: string
          is_demo?: boolean
          created_at?: string
        }
      }
      product_allergens: {
        Row: {
          id: string
          product_id: string
          allergen_id: string
        }
        Insert: {
          id?: string
          product_id: string
          allergen_id: string
        }
        Update: {
          id?: string
          product_id?: string
          allergen_id?: string
        }
      }
      product_sources: {
        Row: {
          id: string
          product_id: string
          source: string
          last_verified: string | null
          verification_status: string
          created_at: string
          updated_at: string
        }
        Insert: {
          id?: string
          product_id: string
          source: string
          last_verified?: string | null
          verification_status?: string
          created_at?: string
          updated_at?: string
        }
        Update: {
          id?: string
          product_id?: string
          source?: string | null
          last_verified?: string | null
          verification_status?: string
          created_at?: string
          updated_at?: string
        }
      }
      health_rules: {
        Row: {
          id: string
          category_slug: string
          nutrient: string
          basis: string
          moderate_threshold: number
          high_threshold: number
          version: string
          source: string | null
          created_at: string
          updated_at: string
        }
        Insert: {
          id?: string
          category_slug: string
          nutrient: string
          basis: string
          moderate_threshold: number
          high_threshold: number
          version?: string
          source?: string | null
          created_at?: string
          updated_at?: string
        }
        Update: {
          id?: string
          category_slug?: string
          nutrient?: string
          basis?: string
          moderate_threshold?: number
          high_threshold?: number
          version?: string
          source?: string | null
          created_at?: string
          updated_at?: string
        }
      }
      user_profiles: {
        Row: {
          id: string
          email: string | null
          full_name: string | null
          role: string
          created_at: string
          updated_at: string
        }
        Insert: {
          id: string
          email?: string | null
          full_name?: string | null
          role?: string
          created_at?: string
          updated_at?: string
        }
        Update: {
          id?: string
          email?: string | null
          full_name?: string | null
          role?: string
          created_at?: string
          updated_at?: string
        }
      }
    }
    Views: {
      [_ in never]: never
    }
    Functions: {
      [_ in never]: never
    }
    Enums: {
      [_ in never]: never
    }
    CompositeTypes: {
      [_ in never]: never
    }
  }
}
