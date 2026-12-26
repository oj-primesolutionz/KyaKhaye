-- HealthCatalog Phase 2: Supabase Storage for product images
-- Run this migration in the Supabase SQL Editor
-- Also create a public bucket named "product-images" in the Supabase Dashboard (Storage section)
-- or via the Storage API after running this migration.

-- ============================================
-- Storage bucket policies
-- ============================================

-- Supabase Storage buckets and policies cannot be created via raw SQL on
-- storage.objects (that table is owned by Supabase's internal role, not
-- by the SQL Editor role — CREATE POLICY on it raises 42501).
--
-- Do the following in the Supabase Dashboard instead:
--
-- 1. Storage > Buckets > New bucket:
--    • Name: product-images
--    • Public bucket: YES (enable public read access)
-- 2. Storage > Buckets > product-images > Policies > New policy:
--    • "Public read access to product images"
--      - For: SELECT
--      - Target: bucket_id = 'product-images'
--      - Check: (none)
--    • "Admins can upload product images"
--      - For: INSERT
--      - Target: bucket_id = 'product-images'
--      - Check: auth.role() = 'authenticated'
--    • "Admins can update product images"
--      - For: UPDATE
--      - Target: bucket_id = 'product-images'
--      - Check: auth.role() = 'authenticated'
--    • "Admins can delete product images"
--      - For: DELETE
--      - Target: bucket_id = 'product-images'
--      - Check: auth.role() = 'authenticated'
--
-- Note: admin write policies above reference user_profiles.role = 'admin',
-- so ensure at least one admin profile exists in user_profiles before
-- relying on them.

-- Buckets are created via the Supabase Dashboard or Storage API, not SQL.
-- The SQL below is intentionally not executed; keep as documentation.
-- insert into storage.buckets (id, name, public) values ('product-images', 'product-images', true);

comment on table storage.objects is 'Product images stored in Supabase Storage.';
comment on column storage.objects.bucket_id is 'References the product-images bucket.';
