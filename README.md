# HealthCatalog

A searchable catalogue of packaged food and beverage products with transparent nutrition information and sugar/sodium health-assessment indicators.

> **Working name:** HealthCatalog  
> **Status:** Phase 1 (frontend) complete. Phase 2 (Supabase backend) complete — schema, migrations, Supabase client, async DataStore, lazy store selection via `VITE_USE_DEMO_DATA` ENV variable implemented. Phase 3-4 in progress — auth, admin dashboard, storage, testing, deployment prep.

## Tech stack

- React + TypeScript (Vite)
- Tailwind CSS
- React Router
- Supabase (@supabase/supabase-js) — Phase 2 backend
- TanStack Query (installed, wired via data-access layer)
- React Hook Form + Zod (installed, ready for forms)
- Lucide icons
- Vitest (unit testing)

## Getting started

```bash
# Install dependencies
npm install

# Copy environment variables
cp .env.example .env.local

# Run dev server (http://localhost:5173)
npm run dev

# Production build
npm run build

# Preview production build
npm run preview

# Type-check
npx tsc --noEmit

# Run unit tests
npm run test

# Lint
npm run lint
```

### Environment variables

Create `.env.local` from `.env.example`:

| Variable | Default | Purpose |
|---|---|---|
| `VITE_USE_DEMO_DATA` | `true` | When `true`, the app reads from the local in-memory demo data store. When `false`, it reads from Supabase (requires `VITE_SUPABASE_URL` and `VITE_SUPABASE_ANON_KEY`). |
| `VITE_SUPABASE_URL` | *(empty)* | Supabase project URL (only used when `VITE_USE_DEMO_DATA=false`). |
| `VITE_SUPABASE_ANON_KEY` | *(empty)* | Supabase public anon key (only used when `VITE_USE_DEMO_DATA=false`). |

Set `VITE_USE_DEMO_DATA=false` in `.env.local` to switch from demo data to Supabase.

## Deployment to Vercel

1. Push your code to a GitHub repository
2. Import the project in Vercel (Add New → Project → select your repo)
3. Add environment variables in Vercel project settings:
   - `VITE_USE_DEMO_DATA` = `true` (or `false` if connecting to Supabase)
   - `VITE_SUPABASE_URL` = your Supabase project URL
   - `VITE_SUPABASE_ANON_KEY` = your Supabase public anon key
4. Deploy — Vercel auto-detects Vite and builds to `dist/`
5. For Supabase, run `supabase/migrations/001_initial_schema.sql` in the Supabase SQL Editor, then create a `product-images` storage bucket (public) and run `supabase/migrations/002_storage.sql`

## Project structure

```
src/
├── App.tsx                 # App root (React Router provider)
├── index.css               # Design-system CSS (Tailwind + tokens)
├── main.tsx                # Entry point
├── vite-env.d.ts
├── lib/
│   ├── utils.ts            # cn() helper (clsx + tailwind-merge)
│   ├── assessment.ts       # Health assessment engine (demo rules)
│   └── supabase.ts         # Supabase client (Phase 2)
├── types/
│   ├── index.ts            # Shared TypeScript types
│   └── database.ts         # Supabase database types (Phase 2)
├── data/
│   ├── index.ts            # DataStore interface (swappable for Supabase)
│   ├── store.ts            # Local in-memory implementation (Phase 1)
│   ├── supabaseStore.ts    # Supabase-backed DataStore implementation (Phase 2)
│   └── demo.ts             # 23 demo products, 5 brands, 6 categories (all isDemo: true)
├── supabase/
│   └── migrations/
│       ├── 001_initial_schema.sql  # Database schema + RLS (Phase 2)
│       └── 002_storage.sql         # Supabase Storage policies (Phase 2)
├── components/
│   ├── layout/             # Layout, Navbar, page chrome helpers
│   ├── products/           # ProductCard, Skeleton, EmptyState
│   ├── nutrition/          # NutritionPanel, AssessmentBadge, WarningCallout
│   ├── filters/            # FiltersPanel, FilterChip, Select, RangeInput
│   ├── admin/              # Admin components (AuthForm, RequireAuth, AdminLayout)
│   └── ui/                 # Base UI (Button, Card, Badge, Input, Dialog, Label, etc.)
├── contexts/
│   └── AuthContext.tsx     # Supabase Auth provider (Phase 3/4)
├── pages/
│   ├── Home.tsx            # Homepage (hero, stats, quick access, featured)
│   ├── Products.tsx        # Catalogue listing + search/filters
│   ├── ProductDetail.tsx   # Product details, nutrition, ingredients
│   ├── Categories.tsx      # Category listing
│   ├── Category.tsx        # Category product listing
│   ├── Brands.tsx          # Brand listing
│   ├── Brand.tsx           # Brand product listing
│   ├── About.tsx           # About page
│   └── auth/
│       ├── Login.tsx       # Sign-in page (Phase 3)
│       └── Signup.tsx      # Sign-up page (Phase 3)
│   └── admin/
│       ├── Dashboard.tsx   # Admin overview (Phase 4)
│       ├── Products.tsx    # Product listing + CRUD (Phase 4)
│       ├── ProductForm.tsx # Add/edit product with image upload (Phase 4)
│       ├── Brands.tsx      # Brand CRUD listing (Phase 4)
│       ├── Categories.tsx  # Category CRUD listing (Phase 4)
│       └── Import.tsx      # CSV import page (Phase 4)
└── routes/
    └── index.tsx           # Route definitions (loaders, auth guards)
```

## What's implemented (Phase 1–4)

- Vite + React + TypeScript scaffold with Tailwind CSS design system
- Minimal, premium light-theme UI (subtle borders, green accents, generous whitespace)
- Responsive desktop/mobile layouts (sticky navbar with mobile drawer)
- Home page: hero ("Know what you eat."), search field, quick access to high-sugar/high-sodium, featured & recently added sections
- Product catalogue: search by name/brand/barcode/ingredient, filters (category, brand, sugar level, sodium level, calorie range), sorting, active filter chips, clear-all, pagination-ready grid, empty & loading states
- Product details page: image, brand/category/barcode/pack size, description, nutrition per serving & per 100 g/ml, ingredient list, allergens, health indicators with severity labels & threshold explanations
- Health assessment engine: WHO-referenced demonstration rules (sodium <2,000 mg/day, salt <5 g/day, free sugars <10% energy), distinguishes total/added/free sugar, never fabricates missing data ("Data unavailable")
- Category and brand listing pages
- About page
- Data-access layer (`src/data`) so local data can be swapped for Supabase without touching UI
- Async DataStore interface — all methods return Promises, ready for Supabase
- Supabase client (`src/lib/supabase.ts`) with environment variable configuration + storage helpers (upload/delete product images)
- Supabase database types (`src/types/database.ts`) matching the schema
- SQL migrations (`supabase/migrations/001_initial_schema.sql`, `002_storage.sql`) with 12 tables, indexes, RLS, and Storage bucket policies
- Supabase-backed DataStore (`src/data/supabaseStore.ts`) — ready to activate by swapping the import in routes
- React Router loaders for async data fetching on all routes
- Supabase Auth: sign-up, sign-in, sign-out, auth state context, role-based access (admin/editor/user)
- Auth pages: Login, Signup
- Route guards: RequireAuth, RequireRole
- Admin layout with sidebar navigation
- Admin dashboard with stat cards and recent products
- Admin product CRUD (create, read, update, delete) with image upload via Supabase Storage
- Admin brand/category listing
- Admin CSV import page
- Structured demo dataset (`src/data/demo.ts`): 23 clearly-labelled fictional/demo products across 5 brands (NatureBite, PureDrop, DairyFresh, SavoryWorks, QuickMeal) and 6 categories (Beverages, Snacks, Breakfast Cereals, Dairy, Sauces & Spreads, Packaged Meals). Every record is marked `isDemo: true`; some nutrition fields are intentionally null to exercise "Data unavailable" paths.
- Unit tests: 22 tests covering health assessment engine (sugar/sodium/salt severity, data-unavailable handling, worst severity, labels)

## New fields added (from sample JSON data)

The following fields were added to the data model to match the sample JSON record (`Lay's Classic Salted Potato Chips`):

| Field | Type | Already existed? | Notes |
|---|---|---|---|
| `parentCompany` | `string \| null` | **No** | Manufacturer/parent company name. |
| `type` | `string \| null` | **No** | Product type: `"food"` or `"beverage"`. |
| `servingSize` | `string \| null` | **No** | Human-readable serving size (e.g. `"30 g"`). |
| `servingUnit` | `string \| null` | **No** | Serving unit: `"g"` or `"ml"`. |
| `vegStatus` | `string \| null` | **No** | Dietary preference: `"Veg"` or `"Non-Veg"`. |
| `sourceUrl` | `string \| null` | **No** | Source/product page URL. |

Fields that already existed and are populated from the same JSON record:

- `id`, `slug`, `name`, `brand`, `category`, `description`, `barcode`, `packSize`, `ingredients`, `allergens`, `nutrition.perServing`, `nutrition.per100g`, `imageUrl`, `tags`, `isDemo`, `addedAt`, `source`, `lastVerified`

**Where these fields appear:**

- `parentCompany`, `type`, `servingSize` + `servingUnit`, `vegStatus`, `sourceUrl` — rendered on the Product Detail page in the product info card
- `vegStatus` — shown as a badge on Product Card (green for Veg, orange for Non-Veg)
- All new fields are mapped in `supabaseStore.ts` (`mapProduct`) and stored in the `products` table in the Supabase migration

## What remains (Phase 5)

- Connect Supabase: copy `.env.example` to `.env.local`, add your project URL and anon key, set `VITE_USE_DEMO_DATA=false`, then the app reads from Supabase via the lazy data store in `src/routes/index.tsx`
- Run the migrations (`supabase/migrations/001_initial_schema.sql` then `002_storage.sql`) in the Supabase SQL Editor
- Create a `product-images` public storage bucket in Supabase Storage
- Wire CSV import to Supabase persistence (currently UI-only in demo mode)
- Brand/Category edit forms (currently "coming soon" placeholders)
- Product images via Supabase Storage on frontend product cards/detail pages
- Accessibility audit (ARIA labels, keyboard navigation, color contrast)
- Performance optimization (code-split routes to reduce main chunk below 500 kB)
- E2E testing with Playwright
- Deployment preparation for Vercel (vercel.json configured)

## Data provenance

All product and nutrition values in this preview are **demonstration/illustrative**. They are not verified real-world product data. Missing values are shown as "Data unavailable" — never estimated or assumed. Health-assessment thresholds are demonstration rules inspired by WHO references, labelled as such throughout the UI; they are screening indicators, not medical advice.
