-- HealthCatalog Phase 2: Initial database schema
-- Supabase PostgreSQL
-- Run this migration in the Supabase SQL Editor

-- ============================================
-- 1. Extensions
-- ============================================
create extension if not exists "pgcrypto";

-- ============================================
-- 2. Brands
-- ============================================
create table brands (
  id uuid primary key default gen_random_uuid(),
  slug text unique not null,
  name text not null,
  logo_url text,
  description text,
  is_demo boolean default false,
  created_at timestamptz default now(),
  updated_at timestamptz default now()
);

comment on table brands is 'Food and beverage brands in the catalogue.';
comment on column brands.is_demo is 'True for demonstration/fictional records.';

-- ============================================
-- 3. Categories
-- ============================================
create table categories (
  id uuid primary key default gen_random_uuid(),
  slug text unique not null,
  name text not null,
  description text,
  is_demo boolean default false,
  created_at timestamptz default now(),
  updated_at timestamptz default now()
);

comment on table categories is 'Product categories (beverages, snacks, dairy, etc.).';
comment on column categories.is_demo is 'True for demonstration/fictional records.';

-- ============================================
-- 4. Products
-- ============================================
create table products (
  id uuid primary key default gen_random_uuid(),
  slug text unique not null,
  name text not null,
  brand_id uuid references brands(id) on delete set null,
  category_id uuid references categories(id) on delete set null,
  parent_company text,
  type text check (type in ('food', 'beverage')),
  description text,
  barcode text unique,
  pack_size text,
  serving_size text,
  serving_unit text check (serving_unit in ('g', 'ml')),
  image_url text,
  tags text[] default '{}',
  veg_status text check (veg_status in ('Veg', 'Non-Veg')),
  source_url text,
  is_demo boolean default false,
  added_at timestamptz default now(),
  created_at timestamptz default now(),
  updated_at timestamptz default now()
);

comment on table products is 'Packaged food and beverage products.';
comment on column products.is_demo is 'True for demonstration/fictional records.';
comment on column products.barcode is 'Global Trade Item Number (GTIN/EAN)';
comment on column products.parent_company is 'Parent company of the brand (e.g., PepsiCo India).';
comment on column products.type is 'Product type: food or beverage.';
comment on column products.serving_size is 'Serving size as displayed on packaging (may be "Data unavailable").';
comment on column products.serving_unit is 'Unit of serving size: g or ml.';
comment on column products.veg_status is 'Vegetarian status: Veg or Non-Veg (FSSAI requirement for India).';
comment on column products.source_url is 'URL of the product source page.';

-- ============================================
-- 5. Nutrition Facts (one per product)
-- ============================================
create table nutrition_facts (
  id uuid primary key default gen_random_uuid(),
  product_id uuid unique references products(id) on delete cascade,
  serving_size text not null,
  serving_size_grams numeric not null check (serving_size_grams > 0),
  -- Energy (kcal)
  energy_kcal_per_serving numeric,
  energy_kcal_per_100g numeric,
  -- Fat
  total_fat_g_per_serving numeric,
  total_fat_g_per_100g numeric,
  saturated_fat_g_per_serving numeric,
  saturated_fat_g_per_100g numeric,
  trans_fat_g_per_serving numeric,
  trans_fat_g_per_100g numeric,
  -- Carbohydrates
  carbohydrates_g_per_serving numeric,
  carbohydrates_g_per_100g numeric,
  -- Sugars
  total_sugar_g_per_serving numeric,
  total_sugar_g_per_100g numeric,
  added_sugar_g_per_serving numeric,
  added_sugar_g_per_100g numeric,
  free_sugar_g_per_serving numeric,
  free_sugar_g_per_100g numeric,
  -- Fibre & Protein
  dietary_fibre_g_per_serving numeric,
  dietary_fibre_g_per_100g numeric,
  protein_g_per_serving numeric,
  protein_g_per_100g numeric,
  -- Sodium & Salt
  sodium_mg_per_serving numeric,
  sodium_mg_per_100g numeric,
  salt_g_per_serving numeric,
  salt_g_per_100g numeric,
  created_at timestamptz default now(),
  updated_at timestamptz default now()
);

comment on table nutrition_facts is 'Nutrition information per serving and per 100 g/ml.';
comment on column nutrition_facts.serving_size_grams is 'Serving size in grams (or ml for liquids).';
comment on column nutrition_facts.free_sugar_g_per_serving is 'Free sugars — distinct from total and added sugar. Null if unknown.';

-- ============================================
-- 6. Ingredients (master list)
-- ============================================
create table ingredients (
  id uuid primary key default gen_random_uuid(),
  name text unique not null,
  is_demo boolean default false,
  created_at timestamptz default now()
);

comment on table ingredients is 'Master list of ingredient names.';
comment on column ingredients.is_demo is 'True for demonstration/fictional records.';

-- ============================================
-- 7. Product Ingredients (junction, ordered)
-- ============================================
create table product_ingredients (
  id uuid primary key default gen_random_uuid(),
  product_id uuid references products(id) on delete cascade,
  ingredient_id uuid references ingredients(id) on delete cascade,
  position integer not null,
  unique (product_id, ingredient_id)
);

comment on table product_ingredients is 'Ingredients listed for a product, in packaging order.';
comment on column product_ingredients.position is 'Order in the ingredient list (1 = first).';

-- ============================================
-- 8. Allergens (master list)
-- ============================================
create table allergens (
  id uuid primary key default gen_random_uuid(),
  name text unique not null,
  is_demo boolean default false,
  created_at timestamptz default now()
);

comment on table allergens is 'Master list of allergen names.';
comment on column allergens.is_demo is 'True for demonstration/fictional records.';

-- ============================================
-- 9. Product Allergens (junction)
-- ============================================
create table product_allergens (
  id uuid primary key default gen_random_uuid(),
  product_id uuid references products(id) on delete cascade,
  allergen_id uuid references allergens(id) on delete cascade,
  unique (product_id, allergen_id)
);

comment on table product_allergens is 'Allergens declared for a product.';

-- ============================================
-- 10. Product Sources (data provenance)
-- ============================================
create table product_sources (
  id uuid primary key default gen_random_uuid(),
  product_id uuid references products(id) on delete cascade,
  source text not null,
  last_verified timestamptz,
  verification_status text default 'pending' check (verification_status in ('pending', 'verified', 'disputed', 'removed')),
  created_at timestamptz default now(),
  updated_at timestamptz default now()
);

comment on table product_sources is 'Data provenance and verification metadata for each product.';
comment on column product_sources.verification_status is 'Verification state of the product data.';

-- ============================================
-- 11. Health Rules (configurable assessment thresholds)
-- ============================================
create table health_rules (
  id uuid primary key default gen_random_uuid(),
  category_slug text not null,
  nutrient text not null check (nutrient in ('sugar', 'sodium', 'salt')),
  basis text not null check (basis in ('freeSugar', 'addedSugar', 'totalSugar', 'sodium', 'salt')),
  moderate_threshold numeric not null,
  high_threshold numeric not null check (high_threshold > moderate_threshold),
  version text default '1.0',
  source text,
  created_at timestamptz default now(),
  updated_at timestamptz default now()
);

comment on table health_rules is 'Configurable product-level screening thresholds per category and nutrient.';
comment on column health_rules.basis is 'Which nutrient value the thresholds apply to.';
comment on column health_rules.source is 'Reference standard (e.g., WHO SEAR Nutrient Profile Model).';

-- ============================================
-- 12. User Profiles
-- ============================================
create table user_profiles (
  id uuid references auth.users(id) primary key,
  email text,
  full_name text,
  role text default 'user' check (role in ('user', 'admin')),
  created_at timestamptz default now(),
  updated_at timestamptz default now()
);

comment on table user_profiles is 'Extended user profile data linked to Supabase Auth.';
comment on column user_profiles.role is 'User role for RBAC (user or admin).';

-- ============================================
-- 13. Indexes
-- ============================================
create index idx_products_brand_id on products(brand_id);
create index idx_products_category_id on products(category_id);
create index idx_products_slug on products(slug);
create index idx_products_barcode on products(barcode);
create index idx_products_is_demo on products(is_demo);
create index idx_products_added_at on products(added_at);

create index idx_nutrition_facts_product_id on nutrition_facts(product_id);

create index idx_product_ingredients_product_id on product_ingredients(product_id);
create index idx_product_ingredients_ingredient_id on product_ingredients(ingredient_id);

create index idx_product_allergens_product_id on product_allergens(product_id);
create index idx_product_allergens_allergen_id on product_allergens(allergen_id);

create index idx_product_sources_product_id on product_sources(product_id);

create index idx_health_rules_category_slug on health_rules(category_slug);
create index idx_health_rules_nutrient on health_rules(nutrient, basis);

-- ============================================
-- 14. Row Level Security (RLS)
-- ============================================
-- Read access for all (authenticated and anonymous) on public catalogue tables
alter table brands enable row level security;
alter table categories enable row level security;
alter table products enable row level security;
alter table nutrition_facts enable row level security;
alter table ingredients enable row level security;
alter table product_ingredients enable row level security;
alter table allergens enable row level security;
alter table product_allergens enable row level security;
alter table product_sources enable row level security;
alter table health_rules enable row level security;

-- Public read access to catalogue data
create policy "Public read access to brands" on brands for select using (true);
create policy "Public read access to categories" on categories for select using (true);
create policy "Public read access to products" on products for select using (true);
create policy "Public read access to nutrition_facts" on nutrition_facts for select using (true);
create policy "Public read access to ingredients" on ingredients for select using (true);
create policy "Public read access to product_ingredients" on product_ingredients for select using (true);
create policy "Public read access to allergens" on allergens for select using (true);
create policy "Public read access to product_allergens" on product_allergens for select using (true);
create policy "Public read access to product_sources" on product_sources for select using (true);
create policy "Public read access to health_rules" on health_rules for select using (true);

-- User profiles: users can read their own, admins can read all
create policy "Users can read own profile" on user_profiles for select using (auth.uid() = id);
create policy "Admins can read all profiles" on user_profiles for select using (
  exists (select 1 from user_profiles up where up.id = auth.uid() and up.role = 'admin')
);

-- Write access: only authenticated admins
create policy "Admins can insert brands" on brands for insert with check (
  exists (select 1 from user_profiles up where up.id = auth.uid() and up.role = 'admin')
);
create policy "Admins can update brands" on brands for update using (
  exists (select 1 from user_profiles up where up.id = auth.uid() and up.role = 'admin')
);
create policy "Admins can delete brands" on brands for delete using (
  exists (select 1 from user_profiles up where up.id = auth.uid() and up.role = 'admin')
);

create policy "Admins can insert categories" on categories for insert with check (
  exists (select 1 from user_profiles up where up.id = auth.uid() and up.role = 'admin')
);
create policy "Admins can update categories" on categories for update using (
  exists (select 1 from user_profiles up where up.id = auth.uid() and up.role = 'admin')
);
create policy "Admins can delete categories" on categories for delete using (
  exists (select 1 from user_profiles up where up.id = auth.uid() and up.role = 'admin')
);

create policy "Admins can insert products" on products for insert with check (
  exists (select 1 from user_profiles up where up.id = auth.uid() and up.role = 'admin')
);
create policy "Admins can update products" on products for update using (
  exists (select 1 from user_profiles up where up.id = auth.uid() and up.role = 'admin')
);
create policy "Admins can delete products" on products for delete using (
  exists (select 1 from user_profiles up where up.id = auth.uid() and up.role = 'admin')
);

create policy "Admins can manage nutrition_facts" on nutrition_facts for all using (
  exists (select 1 from user_profiles up where up.id = auth.uid() and up.role = 'admin')
);

create policy "Admins can manage product_ingredients" on product_ingredients for all using (
  exists (select 1 from user_profiles up where up.id = auth.uid() and up.role = 'admin')
);

create policy "Admins can manage product_allergens" on product_allergens for all using (
  exists (select 1 from user_profiles up where up.id = auth.uid() and up.role = 'admin')
);

create policy "Admins can manage product_sources" on product_sources for all using (
  exists (select 1 from user_profiles up where up.id = auth.uid() and up.role = 'admin')
);

create policy "Admins can manage health_rules" on health_rules for all using (
  exists (select 1 from user_profiles up where up.id = auth.uid() and up.role = 'admin')
);

-- ============================================
-- Table privileges for the Supabase anon role
-- ============================================
-- The frontend reads catalogue data via the anon role. RLS policies above
-- allow public read, but table-level SELECT privileges must also be granted.
grant select on brands to anon;
grant select on categories to anon;
grant select on products to anon;
grant select on nutrition_facts to anon;
grant select on ingredients to anon;
grant select on product_ingredients to anon;
grant select on allergens to anon;
grant select on product_allergens to anon;
grant select on product_sources to anon;
grant select on health_rules to anon;
grant select on user_profiles to anon;

-- ============================================
-- 15. Updated-at triggers
-- ============================================
-- Helper function to auto-update updated_at columns
create or replace function update_updated_at_column()
returns trigger as $$
begin
  new.updated_at = now();
  return new;
end;
$$ language plpgsql;

do $$
declare tbl text;
begin
  for tbl in
    select tablename from pg_tables where schemaname = 'public'
      and tablename in (
        'brands', 'categories', 'products', 'nutrition_facts',
        'ingredients', 'product_ingredients', 'allergens',
        'product_allergens', 'product_sources', 'health_rules',
        'user_profiles'
      )
  loop
    execute format(
      'create trigger update_%I_updated_at before update on %I for each row execute function update_updated_at_column()',
      tbl, tbl
    );
  end loop;
end $$;
