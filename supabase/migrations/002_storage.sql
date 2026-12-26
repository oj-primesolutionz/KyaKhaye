-- HealthCatalog Phase 2: Supabase Storage for product images
-- Run this migration in the Supabase SQL Editor
-- Also create a public bucket named "product-images" in the Supabase Dashboard (Storage section)
-- or via the Storage API after running this migration.

-- ============================================
-- Storage bucket policies
-- ============================================

-- Enable storage
-- (Buckets are created via the Supabase Dashboard or Storage API, not SQL)

-- Public read access to product images bucket
-- Run this in the Supabase SQL Editor after creating the "product-images" bucket:
-- insert into storage.buckets (id, name, public) values ('product-images', 'product-images', true);

-- Allow public read access to product images
create policy if not exists "Public read access to product images"
on storage.objects for select
using ( bucket_id = 'product-images' );

-- Allow authenticated admins to upload product images
create policy if not exists "Admins can upload product images"
on storage.objects for insert
with check (
  bucket_id = 'product-images'
  and auth.role() = 'authenticated'
  and exists (
    select 1 from user_profiles up
    where up.id = auth.uid() and up.role = 'admin'
  )
);

-- Allow authenticated admins to update product images
create policy if not exists "Admins can update product images"
on storage.objects for update
using (
  bucket_id = 'product-images'
  and auth.role() = 'authenticated'
  and exists (
    select 1 from user_profiles up
    where up.id = auth.uid() and up.role = 'admin'
  )
);

-- Allow authenticated admins to delete product images
create policy if not exists "Admins can delete product images"
on storage.objects for delete
using (
  bucket_id = 'product-images'
  and auth.role() = 'authenticated'
  and exists (
    select 1 from user_profiles up
    where up.id = auth.uid() and up.role = 'admin'
  )
);

comment on table storage.objects is 'Product images stored in Supabase Storage.';
comment on column storage.objects.bucket_id is 'References the product-images bucket.';
