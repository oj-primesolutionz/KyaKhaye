-- HealthCatalog Seed Data: Real-world packaged food & beverage products
-- Source: pasted product dataset (id="dc26") ~90+ Indian products
-- All records are real-world products with source URLs — NOT demo data.
-- is_demo = false on all records. is_demo = true only for the fictional
-- demo dataset in src/data/demo.ts.
--
-- Run order: 001_initial_schema.sql -> this file -> 002_storage.sql
-- Run in Supabase SQL Editor.

-- ============================================
-- Brands (real brands, is_demo = false)
-- ============================================

INSERT INTO brands (slug, name, description, is_demo) VALUES
  ('lays-india', 'Lay''s India', 'Potato chips brand by PepsiCo India.', false),
  ('kurkure', 'Kurkure', 'Extruded corn/rice snack brand by PepsiCo India.', false),
  ('doritos-india', 'Doritos India', 'Tortilla chip brand by PepsiCo India.', false),
  ('bingo-itc', 'Bingo! (ITC)', 'Snack brand by ITC Limited.', false),
  ('balaji-wafers', 'Balaji Wafers', 'Potato wafer and namkeen brand.', false),
  ('haldirams', 'Haldiram''s', 'Indian sweets, namkeen and snacks brand.', false),
  ('bikaji', 'Bikaji', 'Bikaneri bhujia and namkeen brand.', false),
  ('maggi-nestle-india', 'Maggi (Nestlé India)', 'Instant noodles and seasonings by Nestlé India.', false),
  ('sunfeast-yippee-itc', 'Sunfeast Yippee! (ITC)', 'Instant noodles by ITC Limited.', false),
  ('chings-secret', 'Ching''s Secret', 'Instant noodles and Desi Chinese products by Capital Foods.', false),
  ('top-ramen', 'Top Ramen', 'Instant noodles by Indo Nissin Foods.', false),
  ('knorr-india', 'Knorr India', 'Soups and noodles by Hindustan Unilever Limited.', false),
  ('kelloggs-india', 'Kellogg''s India', 'Breakfast cereals by Kellogg India Pvt. Ltd.', false),
  ('quaker-india', 'Quaker India', 'Oats and breakfast products by PepsiCo India.', false),
  ('tata-soulfull', 'Tata Soulfull', 'Millet-based breakfast foods by Tata Consumer Soulfull.', false),
  ('saffola-oats', 'Saffola Oats', 'Oats and breakfast products by Marico Limited.', false),
  ('parle', 'Parle', 'Biscuits and confectionery by Parle Products Pvt. Ltd.', false),
  ('britannia', 'Britannia', 'Biscuits and dairy products by Britannia Industries Ltd.', false),
  ('sunfeast', 'Sunfeast', 'Biscuits by ITC Limited.', false),
  ('oreo', 'Oreo', 'Sandwich cookies by Mondelez India Foods.', false),
  ('cadbury', 'Cadbury', 'Chocolate and confectionery by Mondelez India Foods.', false),
  ('nestle', 'Nestlé', 'Chocolate, coffee and dairy by Nestlé India Ltd.', false),
  ('amul', 'Amul', 'Dairy products by GCMMF.', false),
  ('mother-dairy', 'Mother Dairy', 'Dairy products by Mother Dairy Fruit & Vegetable Pvt. Ltd.', false),
  ('epigamia', 'Epigamia', 'Greek yoghurt and dairy by Drums Food International.', false),
  ('pepsi', 'Pepsi', 'Carbonated soft drink by PepsiCo India.', false),
  ('mountain-dew', 'Mountain Dew', 'Citrus carbonated soft drink by PepsiCo India.', false),
  ('7up', '7UP', 'Lemon-lime carbonated soft drink by PepsiCo India.', false),
  ('mirinda', 'Mirinda', 'Orange carbonated soft drink by PepsiCo India.', false),
  ('coca-cola-india', 'Coca-Cola India', 'Cola soft drink by The Coca-Cola Company.', false),
  ('thums-up', 'Thums Up', 'Cola soft drink by The Coca-Cola Company.', false),
  ('sprite', 'Sprite', 'Lemon-lime carbonated soft drink by The Coca-Cola Company.', false),
  ('fanta', 'Fanta', 'Orange carbonated soft drink by The Coca-Cola Company.', false),
  ('limca', 'Limca', 'Lime-lemon carbonated soft drink by The Coca-Cola Company.', false),
  ('appy-fizz', 'Appy Fizz', 'Apple sparkling drink by Parle Agro.', false),
  ('tropicana-india', 'Tropicana India', 'Fruit juices by PepsiCo India.', false),
  ('slice', 'Slice', 'Mango fruit drink by PepsiCo India.', false),
  ('maaza', 'Maaza', 'Mango fruit drink by The Coca-Cola Company.', false),
  ('minute-maid', 'Minute Maid', 'Fruit juice drinks by The Coca-Cola Company.', false),
  ('b-natural-itc', 'B Natural (ITC)', 'Fruit beverages by ITC Limited.', false),
  ('real-dabur', 'Real (Dabur)', 'Fruit juices by Dabur India Ltd.', false),
  ('paper-boat', 'Paper Boat', 'Traditional Indian beverages by Hector Beverages.', false),
  ('frooti', 'Frooti', 'Mango drink by Parle Agro.', false),
  ('sting', 'Sting', 'Energy drink by PepsiCo India.', false),
  ('red-bull-india', 'Red Bull India', 'Energy drink by Red Bull GmbH.', false),
  ('monster-energy', 'Monster Energy', 'Energy drink by Monster Beverage Corporation.', false),
  ('gatorade', 'Gatorade', 'Sports drink by PepsiCo India.', false),
  ('horlicks', 'Horlicks', 'Malted nutrition drink by Hindustan Unilever Limited.', false),
  ('complan', 'Complan', 'Dairy-based nutrition beverage by Zydus Wellness.', false),
  ('nescafe-classic', 'Nescafé Classic', 'Instant coffee by Nestlé India.', false),
  ('bru-instant', 'Bru Instant', 'Instant coffee-chicory blend by Hindustan Unilever Limited.', false),
  ('tata-tea-gold', 'Tata Tea Gold', 'Black tea blend by Tata Consumer Products.', false),
  ('kissan', 'Kissan', 'Jam, ketchup and spreads by Hindustan Unilever Limited.', false),
  ('sundrop', 'Sundrop', 'Peanut butter by Agro Tech Foods Limited.', false),
  ('pintola', 'Pintola', 'Peanut butter by Das Foodtech Pvt. Ltd.', false),
  ('nutella-india', 'Nutella India', 'Hazelnut cocoa spread by Ferrero.', false),
  ('aashirvaad-atta', 'Aashirvaad Atta', 'Whole wheat flour by ITC Limited.', false)
ON CONFLICT (slug) DO NOTHING;

-- ============================================
-- Categories (real categories, is_demo = false)
-- ============================================

INSERT INTO categories (slug, name, description, is_demo) VALUES
  ('snacks-chips', 'Snacks & Chips', 'Potato chips, extruded snacks and crisps.', false),
  ('namkeen-savoury', 'Namkeen & Savoury', 'Indian savoury snacks and mixtures.', false),
  ('instant-noodles-pasta', 'Instant Noodles & Pasta', 'Instant noodles and pasta products.', false),
  ('breakfast-oats', 'Breakfast & Oats', 'Breakfast cereals, oats and muesli.', false),
  ('biscuits-cookies', 'Biscuits & Cookies', 'Sweet and savoury biscuits and cookies.', false),
  ('chocolates-confectionery', 'Chocolates & Confectionery', 'Chocolate bars, candies and confectionery.', false),
  ('dairy-frozen', 'Dairy & Frozen', 'Milk, curd, cheese, butter and ice cream.', false),
  ('carbonated-drinks', 'Carbonated Drinks', 'Cola, lemon-lime and orange soft drinks.', false),
  ('juices-fruit-drinks', 'Juices & Fruit Drinks', 'Fruit juices and fruit-based beverages.', false),
  ('energy-sports-drinks', 'Energy & Sports Drinks', 'Energy drinks and electrolyte sports drinks.', false),
  ('health-hot-beverages', 'Health & Hot Beverages', 'Malted drinks, coffee and tea.', false),
  ('sauces-spreads-staples', 'Sauces, Spreads & Staples', 'Jams, ketchup, peanut butter and flour.', false)
ON CONFLICT (slug) DO NOTHING;

-- ============================================
-- Products (real products, is_demo = false)
-- brand_id / category_id resolved by slug lookup
-- barcode set to NULL when "Data unavailable" (unique constraint)
-- serving_size_grams = 100 when serving size unknown (nutrition basis is per 100g)
-- ============================================

-- Snacks & Chips: Lay's

INSERT INTO products (slug, name, brand_id, category_id, parent_company, type, description, barcode, pack_size, serving_size, serving_unit, tags, veg_status, source_url, is_demo, added_at)
SELECT 'lays-classic-salted', $$Lay's Classic Salted Potato Chips$$, b.id, c.id, $$PepsiCo India$$, $$food$$, $$Thinly sliced farm-grown potato chips lightly seasoned with iodised salt.$$, NULL, $$82 g$$, $$Data unavailable$$, $$g$$, '{}'::text[], $$Veg$$, $$https://www.bigbasket.com/pd/40202283/lays-potato-chips-classic-salted-best-quality-115-g/$$, false, now()
FROM brands b, categories c
WHERE b.slug = 'lays-india' AND c.slug = 'snacks-chips';

INSERT INTO products (slug, name, brand_id, category_id, parent_company, type, description, barcode, pack_size, serving_size, serving_unit, tags, veg_status, source_url, is_demo, added_at)
SELECT 'lays-indias-magic-masala', $$Lay's India's Magic Masala$$, b.id, c.id, $$PepsiCo India$$, $$food$$, $$Flavoured Indian potato crisps seasoned with spicy masala blend.$$, $$8901491502023$$, $$11 g$$, $$Data unavailable$$, $$g$$, '{}'::text[], NULL, $$https://world.openfoodfacts.org/product/8901491502023/lay-s-india-s-magic-masala-inc$$, false, now()
FROM brands b, categories c
WHERE b.slug = 'lays-india' AND c.slug = 'snacks-chips';

INSERT INTO products (slug, name, brand_id, category_id, parent_company, type, description, barcode, pack_size, serving_size, serving_unit, tags, veg_status, source_url, is_demo, added_at)
SELECT 'lays-american-style-cream-and-onion', $$Lay's American Style Cream & Onion Flavour$$, b.id, c.id, $$PepsiCo India$$, $$food$$, $$Potato chips seasoned with onion, cheese powder, milk solids, and spices.$$, NULL, $$2x90 g$$, $$20 g$$, $$g$$, '{}'::text[], NULL, $$https://flowcery.com/products/lays-potato-chips-american-style-cream-onion-flavour$$, false, now()
FROM brands b, categories c
WHERE b.slug = 'lays-india' AND c.slug = 'snacks-chips';

-- Snacks & Chips: Kurkure

INSERT INTO products (slug, name, brand_id, category_id, parent_company, type, description, barcode, pack_size, serving_size, serving_unit, tags, veg_status, source_url, is_demo, added_at)
SELECT 'kurkure-masala-munch', $$Kurkure Masala Munch Crisps$$, b.id, c.id, $$PepsiCo India$$, $$food$$, $$Crunchy puffed snack made from rice meal, corn meal, and gram meal with tangy masala seasoning.$$, $$8901491361026$$, $$Data unavailable$$, $$20 g$$, $$g$$, '{}'::text[], $$Veg$$, $$https://blinkit.com/prn/kurkure-masala-munch-crisps/prid/67372$$, false, now()
FROM brands b, categories c
WHERE b.slug = 'kurkure' AND c.slug = 'snacks-chips';

INSERT INTO products (slug, name, brand_id, category_id, parent_company, type, description, barcode, pack_size, serving_size, serving_unit, tags, veg_status, source_url, is_demo, added_at)
SELECT 'kurkure-green-chutney', $$Kurkure Green Chutney Style$$, b.id, c.id, $$PepsiCo India$$, $$food$$, $$Puffed corn and rice snack seasoned with green chutney spices, tamarind, and spearmint flavour.$$, $$8901491103046$$, $$33 g$$, $$Data unavailable$$, $$g$$, '{}'::text[], NULL, $$https://world.openfoodfacts.org/product/8901491103046/kurkure-green-chutney$$, false, now()
FROM brands b, categories c
WHERE b.slug = 'kurkure' AND c.slug = 'snacks-chips';

INSERT INTO products (slug, name, brand_id, category_id, parent_company, type, description, barcode, pack_size, serving_size, serving_unit, tags, veg_status, source_url, is_demo, added_at)
SELECT 'kurkure-chilli-chatka', $$Kurkure Chilli Chatka Corn Snacks Namkeen$$, b.id, c.id, $$PepsiCo India$$, $$food$$, $$Spicy extruded snack made from rice meal, corn meal, and gram meal with chilli seasoning.$$, NULL, $$110 g$$, $$Data unavailable$$, $$g$$, '{}'::text[], NULL, $$https://www.bigbasket.com/pd/40382191/kurkure-chilli-chatka-corn-snacks-namkeen-110-g/$$, false, now()
FROM brands b, categories c
WHERE b.slug = 'kurkure' AND c.slug = 'snacks-chips';

-- Snacks & Chips: Doritos

INSERT INTO products (slug, name, brand_id, category_id, parent_company, type, description, barcode, pack_size, serving_size, serving_unit, tags, veg_status, source_url, is_demo, added_at)
SELECT 'doritos-nacho-cheese', $$Doritos Nacho Cheese Flavours$$, b.id, c.id, $$PepsiCo India$$, $$food$$, $$Fried tortilla corn chips seasoned with nacho cheese flavouring.$$, $$8901491990080$$, $$75 g$$, $$Data unavailable$$, $$g$$, '{}'::text[], NULL, $$https://in-hi.openfoodfacts.org/product/8901491990080/doritos-nacho-cheese-flavours$$, false, now()
FROM brands b, categories c
WHERE b.slug = 'doritos-india' AND c.slug = 'snacks-chips';

INSERT INTO products (slug, name, brand_id, category_id, parent_company, type, description, barcode, pack_size, serving_size, serving_unit, tags, veg_status, source_url, is_demo, added_at)
SELECT 'doritos-sweet-chilli', $$Doritos Sweet Chilli Flavour$$, b.id, c.id, $$PepsiCo India$$, $$food$$, $$Crunchy corn tortilla chips seasoned with sweet and spicy chilli flavouring.$$, $$8901491990028$$, $$39 g$$, $$Data unavailable$$, $$g$$, '{}'::text[], NULL, $$https://world.openfoodfacts.org/product/8901491990028/doritos-sweet-chilli-flavour$$, false, now()
FROM brands b, categories c
WHERE b.slug = 'doritos-india' AND c.slug = 'snacks-chips';

-- Snacks & Chips: Bingo! (ITC)

INSERT INTO products (slug, name, brand_id, category_id, parent_company, type, description, barcode, pack_size, serving_size, serving_unit, tags, veg_status, source_url, is_demo, added_at)
SELECT 'bingo-mad-angles-achaari-masti', $$Bingo! Mad Angles Achaari Masti$$, b.id, c.id, $$ITC Limited$$, $$food$$, $$Triangular rice and corn crisps flavoured with tangy Indian mango pickle spices.$$, $$8901725013677$$, $$100 g$$, $$20 g$$, $$g$$, '{}'::text[], $$Veg$$, $$https://www.bigbasket.com/pd/40172829/bingo-mad-angles-chips-achaari-masti-130-g/$$, false, now()
FROM brands b, categories c
WHERE b.slug = 'bingo-itc' AND c.slug = 'snacks-chips';

INSERT INTO products (slug, name, brand_id, category_id, parent_company, type, description, barcode, pack_size, serving_size, serving_unit, tags, veg_status, source_url, is_demo, added_at)
SELECT 'bingo-tedhe-medhe-masala-tadka', $$Bingo! Tedhe Medhe Masala Tadka$$, b.id, c.id, $$ITC Limited$$, $$food$$, $$Twisted crunchy corn, rice, and dal snack seasoned with bold masala tadka spices.$$, $$8901725118938$$, $$70 g$$, $$20 g$$, $$g$$, '{}'::text[], NULL, $$https://www.bigbasket.com/pd/40226709/bingo-tedhe-medhe-snacks-with-corn-rice-dal-masala-tadka-90-g/$$, false, now()
FROM brands b, categories c
WHERE b.slug = 'bingo-itc' AND c.slug = 'snacks-chips';

-- Snacks & Chips: Balaji Wafers

INSERT INTO products (slug, name, brand_id, category_id, parent_company, type, description, barcode, pack_size, serving_size, serving_unit, tags, veg_status, source_url, is_demo, added_at)
SELECT 'balaji-wafers-simply-salted', $$Balaji Wafers Simply Salted$$, b.id, c.id, $$Balaji Wafers Pvt. Ltd.$$, $$food$$, $$Crispy potato wafers fried in palmolein oil and lightly seasoned with iodised salt.$$, $$8906010500016$$, $$30 g$$, $$Data unavailable$$, $$g$$, '{}'::text[], $$Veg$$, $$https://world.openfoodfacts.org/product/8906010500016/simply-salted-balaji-wafers$$, false, now()
FROM brands b, categories c
WHERE b.slug = 'balaji-wafers' AND c.slug = 'snacks-chips';

-- Namkeen & Savoury: Balaji Wafers

INSERT INTO products (slug, name, brand_id, category_id, parent_company, type, description, barcode, pack_size, serving_size, serving_unit, tags, veg_status, source_url, is_demo, added_at)
SELECT 'balaji-chataka-pataka-tangy-tomato', $$Balaji Namkeen Chataka Pataka Tangy Tomato$$, b.id, c.id, $$Balaji Wafers Pvt. Ltd.$$, $$food$$, $$Twisted rice and corn snack sticks seasoned with tangy tomato and chilli spices.$$, NULL, $$50 g$$, $$Data unavailable$$, $$g$$, '{}'::text[], $$Veg$$, $$https://www.bigbasket.com/pd/40053590/balaji-namkeen-chataka-pataka-tangy-tomato-55-g-pouch/$$, false, now()
FROM brands b, categories c
WHERE b.slug = 'balaji-wafers' AND c.slug = 'namkeen-savoury';

INSERT INTO products (slug, name, brand_id, category_id, parent_company, type, description, barcode, pack_size, serving_size, serving_unit, tags, veg_status, source_url, is_demo, added_at)
SELECT 'balaji-aloo-sev', $$Balaji Namkeen Aloo Sev$$, b.id, c.id, $$Balaji Wafers Pvt. Ltd.$$, $$food$$, $$Fried slim savoury sev strands seasoned with spices.$$, NULL, $$3x45 g$$, $$Data unavailable$$, $$g$$, '{}'::text[], $$Veg$$, $$https://www.bigbasket.com/pd/1227406/balaji-namkeen-aloo-sev-3x45-g-pouch/$$, false, now()
FROM brands b, categories c
WHERE b.slug = 'balaji-wafers' AND c.slug = 'namkeen-savoury';

-- Namkeen & Savoury: Haldiram's

INSERT INTO products (slug, name, brand_id, category_id, parent_company, type, description, barcode, pack_size, serving_size, serving_unit, tags, veg_status, source_url, is_demo, added_at)
SELECT 'haldirams-aloo-bhujia', $$Haldiram's Aloo Bhujia Namkeen$$, b.id, c.id, $$Haldiram Snacks Food Private Limited$$, $$food$$, $$Crispy potato and gram flour sev seasoned with traditional Indian spices.$$, $$8904063231567$$, $$200 g$$, $$Data unavailable$$, $$g$$, '{}'::text[], $$Veg$$, $$https://www.bigbasket.com/pd/70000800/haldirams-namkeen-aloo-bhujia-del-200-g-pouch/$$, false, now()
FROM brands b, categories c
WHERE b.slug = 'haldirams' AND c.slug = 'namkeen-savoury';

INSERT INTO products (slug, name, brand_id, category_id, parent_company, type, description, barcode, pack_size, serving_size, serving_unit, tags, veg_status, source_url, is_demo, added_at)
SELECT 'haldirams-bhujia-sev', $$Haldiram's Bhujia Namkeen$$, b.id, c.id, $$Haldiram Snacks Food Private Limited$$, $$food$$, $$Classic Bikaner-style crispy tepary bean and gram flour savoury sev.$$, $$8904004400083$$, $$200 g$$, $$Data unavailable$$, $$g$$, '{}'::text[], $$Veg$$, $$https://www.bigbasket.com/pd/70000801/haldirams-namkeen-bhujia-del-200-g-pouch/$$, false, now()
FROM brands b, categories c
WHERE b.slug = 'haldirams' AND c.slug = 'namkeen-savoury';

INSERT INTO products (slug, name, brand_id, category_id, parent_company, type, description, barcode, pack_size, serving_size, serving_unit, tags, veg_status, source_url, is_demo, added_at)
SELECT 'haldirams-moong-dal', $$Haldiram's Moong Dal Namkeen$$, b.id, c.id, $$Haldiram Snacks Food Private Limited$$, $$food$$, $$Crispy fried split green gram lightly seasoned with iodised salt.$$, $$8904004403718$$, $$400 g$$, $$Data unavailable$$, $$g$$, '{}'::text[], $$Veg$$, $$https://www.bigbasket.com/pd/70000822/haldirams-namkeen-moong-dal-del-400-g-pouch/$$, false, now()
FROM brands b, categories c
WHERE b.slug = 'haldirams' AND c.slug = 'namkeen-savoury';

INSERT INTO products (slug, name, brand_id, category_id, parent_company, type, description, barcode, pack_size, serving_size, serving_unit, tags, veg_status, source_url, is_demo, added_at)
SELECT 'haldirams-navrattan-namkeen', $$Haldiram's Navrattan Namkeen$$, b.id, c.id, $$Haldiram Snacks Food Private Limited$$, $$food$$, $$Traditional nine-ingredient savoury mixture with lentils, peanuts, rice flakes, and spices.$$, NULL, $$400 g$$, $$Data unavailable$$, $$g$$, '{}'::text[], $$Veg$$, $$https://www.bigbasket.com/pd/70000815/haldirams-namkeen-navrattan-del-400-g-pouch/$$, false, now()
FROM brands b, categories c
WHERE b.slug = 'haldirams' AND c.slug = 'namkeen-savoury';

INSERT INTO products (slug, name, brand_id, category_id, parent_company, type, description, barcode, pack_size, serving_size, serving_unit, tags, veg_status, source_url, is_demo, added_at)
SELECT 'haldirams-khatta-meetha', $$Haldiram's Namkeen Khatta Meetha$$, b.id, c.id, $$Haldiram Foods International Private Ltd$$, $$food$$, $$Sweet and tangy namkeen mixture of rice flakes, chickpea flour sev, peanuts, lentils, and sago.$$, $$8904004401172$$, $$25 g$$, $$Data unavailable$$, $$g$$, '{}'::text[], $$Veg$$, $$https://www.bigbasket.com/pd/20003281/haldirams-namkeen-khatta-meetha-25-g-pouch/$$, false, now()
FROM brands b, categories c
WHERE b.slug = 'haldirams' AND c.slug = 'namkeen-savoury';

-- Namkeen & Savoury: Bikaji

INSERT INTO products (slug, name, brand_id, category_id, parent_company, type, description, barcode, pack_size, serving_size, serving_unit, tags, veg_status, source_url, is_demo, added_at)
SELECT 'bikaji-bikaneri-bhujia', $$Bikaji Bikaneri Bhujia Namkeen$$, b.id, c.id, $$Bikaji Foods International Ltd.$$, $$food$$, $$Authentic Bikaneri crispy moth bean and gram flour savoury bhujia strands.$$, $$8906005500052$$, $$400 g$$, $$Data unavailable$$, $$g$$, '{}'::text[], $$Veg$$, $$https://www.bigbasket.com/pd/30011828/bikaji-namkeen-bikaneri-bhujia-400-g-pouch/$$, false, now()
FROM brands b, categories c
WHERE b.slug = 'bikaji' AND c.slug = 'namkeen-savoury';

INSERT INTO products (slug, name, brand_id, category_id, parent_company, type, description, barcode, pack_size, serving_size, serving_unit, tags, veg_status, source_url, is_demo, added_at)
SELECT 'bikaji-tana-tan-aloo-bhujia', $$Bikaji Tana-Tan Aloo Bhujia$$, b.id, c.id, $$Bikaji Foods International Ltd.$$, $$food$$, $$Spiced fried potato flakes and gram flour namkeen noodles.$$, $$8906005500397$$, $$1000 g$$, $$Data unavailable$$, $$g$$, '{}'::text[], $$Veg$$, $$https://www.bigbasket.com/pd/30011827/bikaji-namkeen-alu-bhujia-tana-tan-1-kg-pouch/$$, false, now()
FROM brands b, categories c
WHERE b.slug = 'bikaji' AND c.slug = 'namkeen-savoury';

-- Instant Noodles & Pasta: Maggi

INSERT INTO products (slug, name, brand_id, category_id, parent_company, type, description, barcode, pack_size, serving_size, serving_unit, tags, veg_status, source_url, is_demo, added_at)
SELECT 'maggi-2-minute-masala-noodles', $$MAGGI 2-Minute Masala Noodles$$, b.id, c.id, $$Nestlé India Limited$$, $$food$$, $$India's flagship instant noodles served with signature masala tastemaker.$$, NULL, $$Data unavailable$$, $$75 g$$, $$g$$, '{}'::text[], NULL, $$https://www.maggi.in/en/product/maggi-2-minute-noodles/ $$, false, now()
FROM brands b, categories c
WHERE b.slug = 'maggi-nestle-india' AND c.slug = 'instant-noodles-pasta';

INSERT INTO products (slug, name, brand_id, category_id, parent_company, type, description, barcode, pack_size, serving_size, serving_unit, tags, veg_status, source_url, is_demo, added_at)
SELECT 'maggi-nutri-licious-veg-atta-noodles', $$Maggi Nutri-Licious Veg Atta Instant Noodles$$, b.id, c.id, $$Nestlé India Limited$$, $$food$$, $$Whole wheat atta-based instant noodles with colourful vegetables and masala tastemaker.$$, $$8901058904055$$, $$290 g$$, $$72.5 g$$, $$g$$, '{}'::text[], $$Veg$$, $$https://www.bigbasket.com/pd/266096/maggi-nutri-licious-masala-veg-atta-noodles-pouch-290-g-pouch/ $$, false, now()
FROM brands b, categories c
WHERE b.slug = 'maggi-nestle-india' AND c.slug = 'instant-noodles-pasta';

-- Instant Noodles & Pasta: Sunfeast Yippee!

INSERT INTO products (slug, name, brand_id, category_id, parent_company, type, description, barcode, pack_size, serving_size, serving_unit, tags, veg_status, source_url, is_demo, added_at)
SELECT 'sunfeast-yippee-magic-masala-noodles', $$Sunfeast YiPPee! Magic Masala Instant Noodles$$, b.id, c.id, $$ITC Limited$$, $$food$$, $$Round-block instant noodles with dehydrated veggies and aromatic masala spice mix.$$, NULL, $$405 g$$, $$67.5 g$$, $$g$$, '{}'::text[], $$Veg$$, $$https://www.bigbasket.com/pd/40103368/sunfeast-yippee-noodles-magic-masala-360-g-pouch/ $$, false, now()
FROM brands b, categories c
WHERE b.slug = 'sunfeast-yippee-itc' AND c.slug = 'instant-noodles-pasta';

INSERT INTO products (slug, name, brand_id, category_id, parent_company, type, description, barcode, pack_size, serving_size, serving_unit, tags, veg_status, source_url, is_demo, added_at)
SELECT 'sunfeast-yippee-mood-masala-noodles', $$Sunfeast YiPPee! Mood Masala Noodles$$, b.id, c.id, $$ITC Limited$$, $$food$$, $$Double-sachet instant noodles with customizable masala spice blend.$$, $$8901725012557$$, $$Data unavailable$$, $$30 g$$, $$g$$, '{}'::text[], $$Veg$$, $$https://sunfeastyippee.com/product-listing/mood-masala.html$$, false, now()
FROM brands b, categories c
WHERE b.slug = 'sunfeast-yippee-itc' AND c.slug = 'instant-noodles-pasta';

-- Instant Noodles & Pasta: Ching's Secret

INSERT INTO products (slug, name, brand_id, category_id, parent_company, type, description, barcode, pack_size, serving_size, serving_unit, tags, veg_status, source_url, is_demo, added_at)
SELECT 'chings-secret-schezwan-instant-noodles', $$Ching's Secret Schezwan Instant Noodles$$, b.id, c.id, $$Capital Foods Pvt. Ltd.$$, $$food$$, $$Instant wheat noodles with spicy Schezwan seasoning.$$, NULL, $$240 g$$, $$Data unavailable$$, $$g$$, '{}'::text[], $$Veg$$, $$https://www.bigbasket.com/pd/270510/chings-secret-schezwan-instant-noodles-240-g-pouch/ $$, false, now()
FROM brands b, categories c
WHERE b.slug = 'chings-secret' AND c.slug = 'instant-noodles-pasta';

INSERT INTO products (slug, name, brand_id, category_id, parent_company, type, description, barcode, pack_size, serving_size, serving_unit, tags, veg_status, source_url, is_demo, added_at)
SELECT 'chings-secret-hot-garlic-instant-noodles', $$Ching's Secret Hot Garlic Instant Noodles$$, b.id, c.id, $$Capital Foods Pvt. Ltd.$$, $$food$$, $$Instant noodles with spicy garlic seasoning mix.$$, NULL, $$240 g$$, $$60 g$$, $$g$$, '{}'::text[], $$Veg$$, $$https://www.bigbasket.com/pd/270508/chings-secret-hot-garlic-instant-noodles-240-g-pouch/ $$, false, now()
FROM brands b, categories c
WHERE b.slug = 'chings-secret' AND c.slug = 'instant-noodles-pasta';

INSERT INTO products (slug, name, brand_id, category_id, parent_company, type, description, barcode, pack_size, serving_size, serving_unit, tags, veg_status, source_url, is_demo, added_at)
SELECT 'chings-secret-manchurian-cup-noodles', $$Ching's Secret Manchurian Cup Noodles$$, b.id, c.id, $$Capital Foods Pvt. Ltd.$$, $$food$$, $$Instant cup noodles with Desi Chinese Manchurian seasoning.$$, NULL, $$70 g$$, $$70 g$$, $$g$$, '{}'::text[], $$Veg$$, $$https://www.bigbasket.com/pd/40367383/chings-secret-manchurian-cup-noodle-70-g/ $$, false, now()
FROM brands b, categories c
WHERE b.slug = 'chings-secret' AND c.slug = 'instant-noodles-pasta';

-- Instant Noodles & Pasta: Top Ramen

INSERT INTO products (slug, name, brand_id, category_id, parent_company, type, description, barcode, pack_size, serving_size, serving_unit, tags, veg_status, source_url, is_demo, added_at)
SELECT 'top-ramen-curry-instant-noodles', $$Top Ramen Curry Instant Noodles$$, b.id, c.id, $$Indo Nissin Foods Pvt. Ltd.$$, $$food$$, $$Flat vegetarian instant noodles with curry seasoning.$$, NULL, $$280 g$$, $$70 g$$, $$g$$, '{}'::text[], $$Veg$$, $$https://www.bigbasket.com/pd/263515/top-ramen-noodles-curry-veg-280-g-pouch/ $$, false, now()
FROM brands b, categories c
WHERE b.slug = 'top-ramen' AND c.slug = 'instant-noodles-pasta';

INSERT INTO products (slug, name, brand_id, category_id, parent_company, type, description, barcode, pack_size, serving_size, serving_unit, tags, veg_status, source_url, is_demo, added_at)
SELECT 'top-ramen-masala-instant-noodles', $$Top Ramen Masala Instant Noodles$$, b.id, c.id, $$Indo Nissin Foods Pvt. Ltd.$$, $$food$$, $$Vegetarian masala instant noodles with a 14-spice blend.$$, NULL, $$480 g$$, $$70 g$$, $$g$$, '{}'::text[], $$Veg$$, $$https://www.bigbasket.com/pd/40001598/top-ramen-noodles-masala-560-g-pouch/ $$, false, now()
FROM brands b, categories c
WHERE b.slug = 'top-ramen' AND c.slug = 'instant-noodles-pasta';

-- Instant Noodles & Pasta: Knorr

INSERT INTO products (slug, name, brand_id, category_id, parent_company, type, description, barcode, pack_size, serving_size, serving_unit, tags, veg_status, source_url, is_demo, added_at)
SELECT 'knorr-soupy-noodles-mast-masala', $$Knorr Soupy Noodles - Mast Masala$$, b.id, c.id, $$Hindustan Unilever Limited$$, $$food$$, $$Instant noodles paired with spiced vegetable soup powder.$$, $$8901030537813$$, $$150 g$$, $$Data unavailable$$, $$g$$, '{}'::text[], $$Veg$$, $$https://www.bigbasket.com/pd/265578/knorr-mast-masala-soupy-noodles-150-g/ $$, false, now()
FROM brands b, categories c
WHERE b.slug = 'knorr-india' AND c.slug = 'instant-noodles-pasta';

-- Breakfast & Oats: Kellogg's

INSERT INTO products (slug, name, brand_id, category_id, parent_company, type, description, barcode, pack_size, serving_size, serving_unit, tags, veg_status, source_url, is_demo, added_at)
SELECT 'kelloggs-corn-flakes-original', $$Kellogg's Original Corn Flakes$$, b.id, c.id, $$Kellogg India Pvt. Ltd.$$, $$food$$, $$Toasted corn breakfast cereal enriched with 7 vitamins and iron.$$, NULL, $$900 g$$, $$Data unavailable$$, $$g$$, '{}'::text[], $$Veg$$, $$https://www.bigbasket.com/pd/40015688/kelloggs-corn-flakes-875-g/ $$, false, now()
FROM brands b, categories c
WHERE b.slug = 'kelloggs-india' AND c.slug = 'breakfast-oats';

INSERT INTO products (slug, name, brand_id, category_id, parent_company, type, description, barcode, pack_size, serving_size, serving_unit, tags, veg_status, source_url, is_demo, added_at)
SELECT 'kelloggs-multigrain-chocos-crunchy-bites', $$Kellogg's Multi Grain Chocos - Crunchy Bites$$, b.id, c.id, $$Kellogg India Pvt. Ltd.$$, $$food$$, $$Chocolate-flavoured multigrain cereal fortified with vitamins and minerals.$$, NULL, $$21 g$$, $$Data unavailable$$, $$g$$, '{}'::text[], $$Veg$$, $$https://www.bigbasket.com/pd/40071466/kelloggs-chocos-crunchy-bites-26-g/ $$, false, now()
FROM brands b, categories c
WHERE b.slug = 'kelloggs-india' AND c.slug = 'breakfast-oats';

INSERT INTO products (slug, name, brand_id, category_id, parent_company, type, description, barcode, pack_size, serving_size, serving_unit, tags, veg_status, source_url, is_demo, added_at)
SELECT 'kelloggs-muesli-fruit-nut-seeds', $$Kellogg's Muesli Fruit, Nut & Seeds$$, b.id, c.id, $$Kellogg India Pvt. Ltd.$$, $$food$$, $$Multigrain breakfast muesli with dried fruits, almonds, and seeds.$$, $$8901499023339$$, $$75 g$$, $$Data unavailable$$, $$g$$, '{}'::text[], $$Veg$$, $$https://in-hi.openfoodfacts.org/product/8901499023339/muesli-fruit-nut-seeds-kellogg-s$$, false, now()
FROM brands b, categories c
WHERE b.slug = 'kelloggs-india' AND c.slug = 'breakfast-oats';

-- Breakfast & Oats: Quaker

INSERT INTO products (slug, name, brand_id, category_id, parent_company, type, description, barcode, pack_size, serving_size, serving_unit, tags, veg_status, source_url, is_demo, added_at)
SELECT 'quaker-oats-rolled-oats', $$Quaker Oats$$, b.id, c.id, $$PepsiCo India$$, $$food$$, $$Plain wholegrain rolled oats for breakfast porridge.$$, $$8901491103794$$, $$400 g$$, $$40 g$$, $$g$$, '{}'::text[], $$Veg$$, $$https://world.openfoodfacts.org/product/8901491103794/quaker-oats-pepsico$$, false, now()
FROM brands b, categories c
WHERE b.slug = 'quaker-india' AND c.slug = 'breakfast-oats';

INSERT INTO products (slug, name, brand_id, category_id, parent_company, type, description, barcode, pack_size, serving_size, serving_unit, tags, veg_status, source_url, is_demo, added_at)
SELECT 'quaker-oats-homestyle-masala', $$Quaker Oats - Homestyle Masala$$, b.id, c.id, $$PepsiCo India$$, $$food$$, $$Savoury wholegrain oats with Indian spices and dried carrots.$$, NULL, $$400 g$$, $$Data unavailable$$, $$g$$, '{}'::text[], $$Veg$$, $$https://www.bigbasket.com/pd/40040350/quaker-oats-homestyle-masala-400-g/ $$, false, now()
FROM brands b, categories c
WHERE b.slug = 'quaker-india' AND c.slug = 'breakfast-oats';

-- Breakfast & Oats: Tata Soulfull

INSERT INTO products (slug, name, brand_id, category_id, parent_company, type, description, barcode, pack_size, serving_size, serving_unit, tags, veg_status, source_url, is_demo, added_at)
SELECT 'tata-soulfull-ragi-bites-choco-fills', $$Tata Soulfull Choco Fills Ragi Bites$$, b.id, c.id, $$Tata Consumer Soulfull Pvt. Ltd.$$, $$food$$, $$Ragi-based crunchy cereal pillows with chocolate creme filling.$$, $$8908002984194$$, $$500 g$$, $$Data unavailable$$, $$g$$, '{}'::text[], $$Veg$$, $$https://www.bigbasket.com/pd/40057564/soulfull-ragi-bites-choco-fills-500-g/ $$, false, now()
FROM brands b, categories c
WHERE b.slug = 'tata-soulfull' AND c.slug = 'breakfast-oats';

INSERT INTO products (slug, name, brand_id, category_id, parent_company, type, description, barcode, pack_size, serving_size, serving_unit, tags, veg_status, source_url, is_demo, added_at)
SELECT 'tata-soulfull-masala-oats-desi-veggie', $$Tata Soulfull Desi Veggie Masala Oats+ With Millets$$, b.id, c.id, $$Tata Consumer Soulfull Pvt. Ltd.$$, $$food$$, $$Savoury instant masala oats with foxtail millet and vegetables.$$, NULL, $$33 g$$, $$Data unavailable$$, $$g$$, '{}'::text[], $$Veg$$, $$https://www.bigbasket.com/pd/40258873/tata-soulfull-masala-oats-desi-veggie-ready-in-4-minutes-25-millets-like-jowar-navane-100-real-vegetables-38-g-pouch/ $$, false, now()
FROM brands b, categories c
WHERE b.slug = 'tata-soulfull' AND c.slug = 'breakfast-oats';

INSERT INTO products (slug, name, brand_id, category_id, parent_company, type, description, barcode, pack_size, serving_size, serving_unit, tags, veg_status, source_url, is_demo, added_at)
SELECT 'tata-soulfull-high-protein-millet-muesli', $$Tata Soulfull High Protein Millet Muesli$$, b.id, c.id, $$Tata Consumer Soulfull Pvt. Ltd.$$, $$food$$, $$No-added-sugar muesli with rolled oats, ragi flakes, seeds, raisins, and almonds.$$, $$8908002984958$$, $$500 g$$, $$Data unavailable$$, $$g$$, '{}'::text[], $$Veg$$, $$https://www.bigbasket.com/pd/40256659/tata-soulfull-millet-muesli-0-added-sugar-90-whole-grains-fruits-nuts-source-of-protein-500-g-pouch/ $$, false, now()
FROM brands b, categories c
WHERE b.slug = 'tata-soulfull' AND c.slug = 'breakfast-oats';

-- Breakfast & Oats: Saffola

INSERT INTO products (slug, name, brand_id, category_id, parent_company, type, description, barcode, pack_size, serving_size, serving_unit, tags, veg_status, source_url, is_demo, added_at)
SELECT 'saffola-rolled-oats', $$Saffola Soft & Creamy Instant Rolled Oats$$, b.id, c.id, $$Marico Limited$$, $$food$$, $$Plain natural rolled oats high in protein and dietary fibre.$$, NULL, $$1 kg (Pack of 2)$$, $$Data unavailable$$, $$g$$, '{}'::text[], $$Veg$$, $$https://www.bigbasket.com/pd/40259473/saffola-rolled-oats-100-natural-with-high-protein-fibre-healthy-cereals-2-kg-pouch/ $$, false, now()
FROM brands b, categories c
WHERE b.slug = 'saffola-oats' AND c.slug = 'breakfast-oats';

INSERT INTO products (slug, name, brand_id, category_id, parent_company, type, description, barcode, pack_size, serving_size, serving_unit, tags, veg_status, source_url, is_demo, added_at)
SELECT 'saffola-masala-oats-karara-crunch-classic-masala', $$Saffola Masala Oats - Karara Crunch, Classic Masala$$, b.id, c.id, $$Marico Limited$$, $$food$$, $$Instant masala oats with Indian millets, dried vegetables, and multigrain bits.$$, NULL, $$10x42 g$$, $$42 g$$, $$g$$, '{}'::text[], $$Veg$$, $$https://www.bigbasket.com/pd/1226834/saffola-masala-oats-karara-crunch-classic-masala-tasty-recipe-42gmx10/ $$, false, now()
FROM brands b, categories c
WHERE b.slug = 'saffola-oats' AND c.slug = 'breakfast-oats';

-- Biscuits & Cookies: Parle

INSERT INTO products (slug, name, brand_id, category_id, parent_company, type, description, barcode, pack_size, serving_size, serving_unit, tags, veg_status, source_url, is_demo, added_at)
SELECT 'parle-g-original-gluco', $$Parle-G Original Gluco Biscuits$$, b.id, c.id, $$Parle Products Pvt. Ltd.$$, $$food$$, $$Classic Indian glucose and milk biscuit made primarily from refined wheat flour and sugar, widely consumed as a tea-time snack.$$, $$8901719123870$$, $$250 g$$, $$15 g$$, $$g$$, '{}'::text[], $$Veg$$, $$https://www.bigbasket.com/pd/20004286/parle-glucos-biscuits-parle-g-250-g/ $$, false, now()
FROM brands b, categories c
WHERE b.slug = 'parle' AND c.slug = 'biscuits-cookies';

INSERT INTO products (slug, name, brand_id, category_id, parent_company, type, description, barcode, pack_size, serving_size, serving_unit, tags, veg_status, source_url, is_demo, added_at)
SELECT 'parle-monaco-classic-salted', $$Parle Monaco Classic Regular Salted Biscuits$$, b.id, c.id, $$Parle Products Pvt. Ltd.$$, $$food$$, $$Light, crisp savoury cracker biscuit lightly sprinkled with salt for everyday snacking.$$, $$8901719135125$$, $$52.2 g$$, $$Data unavailable$$, $$g$$, '{}'::text[], $$Veg$$, $$https://www.bigbasket.com/pd/1215845/parle-monaco-biscuits-salted-snack-10x667-g-pouch/ $$, false, now()
FROM brands b, categories c
WHERE b.slug = 'parle' AND c.slug = 'biscuits-cookies';

INSERT INTO products (slug, name, brand_id, category_id, parent_company, type, description, barcode, pack_size, serving_size, serving_unit, tags, veg_status, source_url, is_demo, added_at)
SELECT 'parle-krackjack-original', $$Parle Krackjack Original Sweet & Salty Crackers$$, b.id, c.id, $$Parle Products Pvt. Ltd.$$, $$food$$, $$Crisp sweet-and-salty cracker biscuit marketed as a tea-time snack.$$, $$8901719135217$$, $$28.35 g$$, $$Data unavailable$$, $$g$$, '{}'::text[], $$Veg$$, $$https://nutriscan.app/calories-nutrition/parle-krackjack-original$$, false, now()
FROM brands b, categories c
WHERE b.slug = 'parle' AND c.slug = 'biscuits-cookies';

INSERT INTO products (slug, name, brand_id, category_id, parent_company, type, description, barcode, pack_size, serving_size, serving_unit, tags, veg_status, source_url, is_demo, added_at)
SELECT 'parle-hide-and-seek-black-bourbon', $$Parle Hide & Seek Black Bourbon Vanilla Creme Sandwich Biscuits$$, b.id, c.id, $$Parle Products Pvt. Ltd.$$, $$food$$, $$Dark chocolatey sandwich biscuits layered with vanilla creme filling and sprinkled sugar crystals.$$, NULL, $$100 g$$, $$Data unavailable$$, $$g$$, '{}'::text[], $$Veg$$, $$https://www.bigbasket.com/pd/40007120/parle-hide-seek-black-bourbon-vanilla-100-g-pouch/ $$, false, now()
FROM brands b, categories c
WHERE b.slug = 'parle' AND c.slug = 'biscuits-cookies';

INSERT INTO products (slug, name, brand_id, category_id, parent_company, type, description, barcode, pack_size, serving_size, serving_unit, tags, veg_status, source_url, is_demo, added_at)
SELECT 'parle-milano-choco-chip', $$Parle Platina Hide & Seek Milano Choco Chip Biscuits$$, b.id, c.id, $$Parle Products Pvt. Ltd.$$, $$food$$, $$Premium crunchy baked cookies loaded with chocolate chips from Parle's Platina range.$$, $$8901719137037$$, $$60 g$$, $$Data unavailable$$, $$g$$, '{}'::text[], $$Veg$$, $$https://www.bigbasket.com/pd/100590731/parle-milano-choco-chip-cookies-75-g-pouch/ $$, false, now()
FROM brands b, categories c
WHERE b.slug = 'parle' AND c.slug = 'biscuits-cookies';

-- Biscuits & Cookies: Britannia

INSERT INTO products (slug, name, brand_id, category_id, parent_company, type, description, barcode, pack_size, serving_size, serving_unit, tags, veg_status, source_url, is_demo, added_at)
SELECT 'britannia-good-day-butter', $$Britannia Good Day Butter Cookies$$, b.id, c.id, $$Britannia Industries Ltd.$$, $$food$$, $$Iconic Indian crunchy butter-flavoured cookies baked with refined wheat flour and butter.$$, NULL, $$150 g$$, $$Data unavailable$$, $$g$$, '{}'::text[], $$Veg$$, $$https://www.bigbasket.com/pd/263586/britannia-good-day-butter-cookies-150-g/ $$, false, now()
FROM brands b, categories c
WHERE b.slug = 'britannia' AND c.slug = 'biscuits-cookies';

INSERT INTO products (slug, name, brand_id, category_id, parent_company, type, description, barcode, pack_size, serving_size, serving_unit, tags, veg_status, source_url, is_demo, added_at)
SELECT 'britannia-good-day-cashew', $$Britannia Good Day Cashew Cookies$$, b.id, c.id, $$Britannia Industries Ltd.$$, $$food$$, $$Crisp golden cookies baked with cashew and almond bits for a rich nutty flavour.$$, $$8901063093089$$, $$52.6 g$$, $$Data unavailable$$, $$g$$, '{}'::text[], $$Veg$$, $$https://www.bigbasket.com/pd/270729/britannia-good-day-cashew-cookies-60-g/ $$, false, now()
FROM brands b, categories c
WHERE b.slug = 'britannia' AND c.slug = 'biscuits-cookies';

INSERT INTO products (slug, name, brand_id, category_id, parent_company, type, description, barcode, pack_size, serving_size, serving_unit, tags, veg_status, source_url, is_demo, added_at)
SELECT 'britannia-marie-gold', $$Britannia Marie Gold Biscuits$$, b.id, c.id, $$Britannia Industries Ltd.$$, $$food$$, $$Light, crisp tea-time Marie biscuits fortified with essential vitamins and minerals.$$, $$8901063371064$$, $$68.9 g$$, $$Data unavailable$$, $$g$$, '{}'::text[], $$Veg$$, $$https://www.bigbasket.com/pd/100012370/britannia-marie-gold-biscuits-light-crisp-tea-time-snack-no-trans-fat-78-g-pouch/ $$, false, now()
FROM brands b, categories c
WHERE b.slug = 'britannia' AND c.slug = 'biscuits-cookies';

INSERT INTO products (slug, name, brand_id, category_id, parent_company, type, description, barcode, pack_size, serving_size, serving_unit, tags, veg_status, source_url, is_demo, added_at)
SELECT 'britannia-bourbon-original', $$Britannia The Original Bourbon Creme Biscuit$$, b.id, c.id, $$Britannia Industries Ltd.$$, $$food$$, $$Chocolate sandwich biscuits filled with chocolate creme and topped with sugar crystals.$$, $$8901063139336$$, $$120 g$$, $$Data unavailable$$, $$g$$, '{}'::text[], $$Veg$$, $$https://www.bigbasket.com/pd/40001603/britannia-bourbon-chocolate-cream-biscuits-100-g/ $$, false, now()
FROM brands b, categories c
WHERE b.slug = 'britannia' AND c.slug = 'biscuits-cookies';

INSERT INTO products (slug, name, brand_id, category_id, parent_company, type, description, barcode, pack_size, serving_size, serving_unit, tags, veg_status, source_url, is_demo, added_at)
SELECT 'britannia-tiger-glucose', $$Britannia Tiger Glucose Biscuits$$, b.id, c.id, $$Britannia Industries Ltd.$$, $$food$$, $$Fortified crunchy glucose biscuits formulated with iron and vitamins as an everyday snack.$$, $$8901063163430$$, $$85.3 g$$, $$Data unavailable$$, $$g$$, '{}'::text[], $$Veg$$, $$https://www.bigbasket.com/pd/100012383/britannia-tiger-glucose-biscuits-115-g/ $$, false, now()
FROM brands b, categories c
WHERE b.slug = 'britannia' AND c.slug = 'biscuits-cookies';

INSERT INTO products (slug, name, brand_id, category_id, parent_company, type, description, barcode, pack_size, serving_size, serving_unit, tags, veg_status, source_url, is_demo, added_at)
SELECT 'britannia-nutrichoice-digestive', $$Britannia NutriChoice Digestive High Fibre Biscuits$$, b.id, c.id, $$Britannia Industries Ltd.$$, $$food$$, $$High-fibre digestive biscuits made with whole wheat flour and wheat bran.$$, $$8901063372016$$, $$100 g$$, $$Data unavailable$$, $$g$$, '{}'::text[], $$Veg$$, $$https://www.bigbasket.com/pd/100012345/britannia-nutrichoice-digestive-high-fibre-biscuits-100-g/ $$, false, now()
FROM brands b, categories c
WHERE b.slug = 'britannia' AND c.slug = 'biscuits-cookies';

INSERT INTO products (slug, name, brand_id, category_id, parent_company, type, description, barcode, pack_size, serving_size, serving_unit, tags, veg_status, source_url, is_demo, added_at)
SELECT 'britannia-little-hearts-classic', $$Britannia Little Hearts Classic Crunch Biscuits$$, b.id, c.id, $$Britannia Industries Ltd.$$, $$food$$, $$Bite-sized, heart-shaped puffed biscuits dusted with sugar crystals.$$, $$8901063019225$$, $$29 g$$, $$Data unavailable$$, $$g$$, '{}'::text[], $$Veg$$, $$https://www.bigbasket.com/pd/100012372/britannia-little-hearts-classic-sugar-sprinkled-heart-shaped-biscuits-32-g/ $$, false, now()
FROM brands b, categories c
WHERE b.slug = 'britannia' AND c.slug = 'biscuits-cookies';

INSERT INTO products (slug, name, brand_id, category_id, parent_company, type, description, barcode, pack_size, serving_size, serving_unit, tags, veg_status, source_url, is_demo, added_at)
SELECT 'britannia-treat-jim-jam', $$Britannia Treat Jim Jam Sandwich Biscuits$$, b.id, c.id, $$Britannia Industries Ltd.$$, $$food$$, $$Sweet sandwich biscuits layered with vanilla creme, a fruit-flavoured jam dollop, and sugar crystals.$$, $$8901063029422$$, $$100 g$$, $$Data unavailable$$, $$g$$, '{}'::text[], $$Veg$$, $$https://www.bigbasket.com/pd/100012363/britannia-treat-jim-jam-cream-biscuits-100-g/ $$, false, now()
FROM brands b, categories c
WHERE b.slug = 'britannia' AND c.slug = 'biscuits-cookies';

-- Biscuits & Cookies: Sunfeast

INSERT INTO products (slug, name, brand_id, category_id, parent_company, type, description, barcode, pack_size, serving_size, serving_unit, tags, veg_status, source_url, is_demo, added_at)
SELECT 'sunfeast-dark-fantasy-choco-fills', $$Sunfeast Dark Fantasy Choco Fills Cookies$$, b.id, c.id, $$ITC Limited$$, $$food$$, $$Crisp baked golden cookie shells filled with smooth, molten chocolate creme.$$, NULL, $$230 g$$, $$Data unavailable$$, $$g$$, '{}'::text[], $$Veg$$, $$https://www.bigbasket.com/pd/40077104/sunfeast-dark-fantasy-biscuits-cookies-choco-fills-300-g/ $$, false, now()
FROM brands b, categories c
WHERE b.slug = 'sunfeast' AND c.slug = 'biscuits-cookies';

INSERT INTO products (slug, name, brand_id, category_id, parent_company, type, description, barcode, pack_size, serving_size, serving_unit, tags, veg_status, source_url, is_demo, added_at)
SELECT 'sunfeast-moms-magic-cashew-almond', $$Sunfeast Mom's Magic Cashew & Almond Cookies$$, b.id, c.id, $$ITC Limited$$, $$food$$, $$Rich butter cookies baked with roasted cashew bits and almond flakes.$$, NULL, $$116 g$$, $$Data unavailable$$, $$g$$, '{}'::text[], $$Veg$$, $$https://www.bigbasket.com/pd/30008743/sunfeast-moms-magic-cookies-cashew-almond-biscuits-120-g/ $$, false, now()
FROM brands b, categories c
WHERE b.slug = 'sunfeast' AND c.slug = 'biscuits-cookies';

INSERT INTO products (slug, name, brand_id, category_id, parent_company, type, description, barcode, pack_size, serving_size, serving_unit, tags, veg_status, source_url, is_demo, added_at)
SELECT 'sunfeast-bounce-orange-creme', $$Sunfeast Bounce Orange Creme Flavoured Biscuits$$, b.id, c.id, $$ITC Limited$$, $$food$$, $$Crunchy sandwich biscuits filled with tangy orange-flavoured creme.$$, $$8909081001185$$, $$58 g$$, $$20 g$$, $$g$$, '{}'::text[], $$Veg$$, $$https://www.bigbasket.com/pd/40019269/sunfeast-sunfeast-creme-biscuits-bounce-tangy-orange-78-gm-pouch/ $$, false, now()
FROM brands b, categories c
WHERE b.slug = 'sunfeast' AND c.slug = 'biscuits-cookies';

INSERT INTO products (slug, name, brand_id, category_id, parent_company, type, description, barcode, pack_size, serving_size, serving_unit, tags, veg_status, source_url, is_demo, added_at)
SELECT 'sunfeast-farmlite-digestive-high-fibre', $$Sunfeast Farmlite Digestive High Fibre Biscuits$$, b.id, c.id, $$ITC Limited$$, $$food$$, $$High-fibre digestive biscuits prepared with refined wheat flour, whole wheat atta, and wheat bran.$$, NULL, $$Data unavailable$$, $$20 g$$, $$g$$, '{}'::text[], $$Veg$$, $$https://flowcery.com/products/sunfeast-farmlite-digestive-high-fibre$$, false, now()
FROM brands b, categories c
WHERE b.slug = 'sunfeast' AND c.slug = 'biscuits-cookies';

-- Biscuits & Cookies: Oreo

INSERT INTO products (slug, name, brand_id, category_id, parent_company, type, description, barcode, pack_size, serving_size, serving_unit, tags, veg_status, source_url, is_demo, added_at)
SELECT 'oreo-vanilla-creme-india', $$Cadbury Oreo Original Vanilla Creme Sandwich Biscuits$$, b.id, c.id, $$Mondelez India Foods Pvt. Ltd.$$, $$food$$, $$Two crunchy cocoa sandwich biscuits filled with sweet vanilla-flavoured creme.$$, NULL, $$125.25 g$$, $$Data unavailable$$, $$g$$, '{}'::text[], $$Veg$$, $$https://www.bigbasket.com/pd/100423120/cadbury-oreo-creame-biscuit-vanilla-463-g/ $$, false, now()
FROM brands b, categories c
WHERE b.slug = 'oreo' AND c.slug = 'biscuits-cookies';

INSERT INTO products (slug, name, brand_id, category_id, parent_company, type, description, barcode, pack_size, serving_size, serving_unit, tags, veg_status, source_url, is_demo, added_at)
SELECT 'oreo-choco-creme-india', $$Cadbury Oreo Choco Creme Sandwich Biscuits$$, b.id, c.id, $$Mondelez India Foods Pvt. Ltd.$$, $$food$$, $$Crunchy cocoa biscuit shells sandwiched with a chocolate-flavoured creme filling.$$, NULL, $$125.25 g$$, $$Data unavailable$$, $$g$$, '{}'::text[], $$Veg$$, $$https://www.bigbasket.com/pd/100609530/cadbury-oreo-creme-biscuit-chocolate-120-g/ $$, false, now()
FROM brands b, categories c
WHERE b.slug = 'oreo' AND c.slug = 'biscuits-cookies';

-- Chocolates & Confectionery: Cadbury

INSERT INTO products (slug, name, brand_id, category_id, parent_company, type, description, barcode, pack_size, serving_size, serving_unit, tags, veg_status, source_url, is_demo, added_at)
SELECT 'cadbury-dairy-milk', $$Cadbury Dairy Milk Chocolate Bar$$, b.id, c.id, $$Mondelez India Foods Pvt. Ltd.$$, $$food$$, $$India's flagship milk chocolate bar made with sugar, milk solids, cocoa butter, and cocoa solids.$$, $$7622202346385$$, $$46 g$$, $$Data unavailable$$, $$g$$, '{}'::text[], $$Veg$$, $$https://www.bigbasket.com/pd/40075989/cadbury-dairy-milk-chocolate-50-g/ $$, false, now()
FROM brands b, categories c
WHERE b.slug = 'cadbury' AND c.slug = 'chocolates-confectionery';

INSERT INTO products (slug, name, brand_id, category_id, parent_company, type, description, barcode, pack_size, serving_size, serving_unit, tags, veg_status, source_url, is_demo, added_at)
SELECT 'cadbury-dairy-milk-silk', $$Cadbury Dairy Milk Silk Chocolate Bar$$, b.id, c.id, $$Mondelez India Foods Pvt. Ltd.$$, $$food$$, $$Richer, smoother, creamier milk chocolate bar variant from the Cadbury Dairy Milk range.$$, NULL, $$144 g$$, $$20 g$$, $$g$$, '{}'::text[], $$Veg$$, $$https://www.bigbasket.com/pd/40019373/cadbury-dairy-milk-silk-chocolate-bar-150-g/ $$, false, now()
FROM brands b, categories c
WHERE b.slug = 'cadbury' AND c.slug = 'chocolates-confectionery';

INSERT INTO products (slug, name, brand_id, category_id, parent_company, type, description, barcode, pack_size, serving_size, serving_unit, tags, veg_status, source_url, is_demo, added_at)
SELECT 'cadbury-5-star', $$Cadbury 5 Star Chocolatey Bar$$, b.id, c.id, $$Mondelez India Foods Pvt. Ltd.$$, $$food$$, $$Chewy chocolate-coated bar featuring soft nougat and smooth caramel.$$, $$7622202818462$$, $$35.2 g$$, $$35.2 g$$, $$g$$, '{}'::text[], $$Veg$$, $$https://www.bigbasket.com/pd/40017792/cadbury-5-star-chocolate-bar-40-g/ $$, false, now()
FROM brands b, categories c
WHERE b.slug = 'cadbury' AND c.slug = 'chocolates-confectionery';

INSERT INTO products (slug, name, brand_id, category_id, parent_company, type, description, barcode, pack_size, serving_size, serving_unit, tags, veg_status, source_url, is_demo, added_at)
SELECT 'cadbury-perk', $$Cadbury Perk Choco Coated Wafer Bar$$, b.id, c.id, $$Mondelez India Foods Pvt. Ltd.$$, $$food$$, $$Light, crisp wafer bar coated in a thin layer of chocolatey covering.$$, $$7622202334511$$, $$115.5 g$$, $$5.5 g$$, $$g$$, '{}'::text[], $$Veg$$, $$https://ecommarkt.com/product/cadbury-perk-chocolate-coated-wafers-mini-treats-pack-4594$$, false, now()
FROM brands b, categories c
WHERE b.slug = 'cadbury' AND c.slug = 'chocolates-confectionery';

INSERT INTO products (slug, name, brand_id, category_id, parent_company, type, description, barcode, pack_size, serving_size, serving_unit, tags, veg_status, source_url, is_demo, added_at)
SELECT 'cadbury-gems', $$Cadbury Gems Chocolatey Treats$$, b.id, c.id, $$Mondelez India Foods Pvt. Ltd.$$, $$food$$, $$Colourful sugar-coated button-shaped chocolatey confectionery.$$, $$7622201798260$$, $$16.16 g$$, $$Data unavailable$$, $$g$$, '{}'::text[], $$Veg$$, $$https://www.bigbasket.com/pd/100021029/cadbury-gems-sugar-coated-chocolate-79-g-pouch/ $$, false, now()
FROM brands b, categories c
WHERE b.slug = 'cadbury' AND c.slug = 'chocolates-confectionery';

INSERT INTO products (slug, name, brand_id, category_id, parent_company, type, description, barcode, pack_size, serving_size, serving_unit, tags, veg_status, source_url, is_demo, added_at)
SELECT 'cadbury-bournvita', $$Cadbury Bournvita Chocolate Nutrition Drink Mix$$, b.id, c.id, $$Mondelez India Foods Pvt. Ltd.$$, $$food$$, $$Malted chocolate-flavoured cereal-based milk drink mix fortified with 14 vitamins and minerals.$$, NULL, $$1 kg$$, $$Data unavailable$$, $$g$$, '{}'::text[], $$Veg$$, $$https://www.bigbasket.com/pd/40206344/cadbury-bournvita-chocolate-health-drink-1-kg-pouch/?nc=l2category$$, false, now()
FROM brands b, categories c
WHERE b.slug = 'cadbury' AND c.slug = 'chocolates-confectionery';

-- ============================================
-- Products 66-117 (real products, is_demo = false)
-- brand_id / category_id resolved by slug lookup
-- barcode set to NULL when "Data unavailable" (unique constraint)
-- serving_size_grams = 100 when serving size unknown (nutrition basis is per 100g/ml)
-- per_100g columns transcribed from the pasted source dataset; each row carries its source_url
-- per_serving columns are populated only where serving_size_grams = 100
-- ============================================
INSERT INTO products (slug, name, brand_id, category_id, parent_company, type, description, barcode, pack_size, serving_size, serving_unit, tags, veg_status, source_url, is_demo, added_at)
SELECT 'nestle-kitkat', 'Nestlé KitKat Choco Coated Wafer Bar', b.id, c.id, 'Nestlé India Ltd.', 'food', 'Crispy wafer fingers coated in smooth chocolate-flavoured covering.', '8901058015171', '38.5 g', 'Data unavailable', 'g', '{}'::text[], 'Veg', 'https://www.bigbasket.com/pd/100532699/nestle-kitkat-crispy-wafer-bar-2-pcs/', false, now()
FROM brands b, categories c
WHERE b.slug = 'nestle' AND c.slug = 'chocolates-confectionery';

INSERT INTO products (slug, name, brand_id, category_id, parent_company, type, description, barcode, pack_size, serving_size, serving_unit, tags, veg_status, source_url, is_demo, added_at)
SELECT 'nestle-munch-bites', 'Nestlé Munch Bites Chocolate Coated Wafer', b.id, c.id, 'Nestlé India Ltd.', 'food', 'Crunchy layered wafer snack coated in a light chocolate-flavoured layer.', NULL, '139.2 g', '8.7 g', 'g', '{}'::text[], 'Veg', 'https://www.bigbasket.com/pd/40122232/nestle-munch-chocolate-coated-crunchy-wafer-share-pack-208-g/', false, now()
FROM brands b, categories c
WHERE b.slug = 'nestle' AND c.slug = 'chocolates-confectionery';

INSERT INTO products (slug, name, brand_id, category_id, parent_company, type, description, barcode, pack_size, serving_size, serving_unit, tags, veg_status, source_url, is_demo, added_at)
SELECT 'nestle-milkybar', 'Nestlé Milkybar White Chocolate', b.id, c.id, 'Nestlé India Ltd.', 'food', 'Creamy white confectionery bar with milk solids as its primary ingredient.', NULL, '12.5 g', '12.5 g', 'g', '{}'::text[], 'Veg', 'https://www.bigbasket.com/pd/40090019/nestle-milkybar-bar-125-g/', false, now()
FROM brands b, categories c
WHERE b.slug = 'nestle' AND c.slug = 'chocolates-confectionery';

INSERT INTO products (slug, name, brand_id, category_id, parent_company, type, description, barcode, pack_size, serving_size, serving_unit, tags, veg_status, source_url, is_demo, added_at)
SELECT 'amul-pasteurised-butter', 'Amul Pasteurised Butter', b.id, c.id, 'Gujarat Co-operative Milk Marketing Federation Ltd. (GCMMF)', 'food', 'Salted pasteurised table butter made from fresh milk cream, an iconic Indian breakfast staple.', NULL, '100 g', 'Data unavailable', 'g', '{}'::text[], 'Veg', 'https://www.bigbasket.com/pd/104860/amul-butter-pasteurised-100-g-carton/', false, now()
FROM brands b, categories c
WHERE b.slug = 'amul' AND c.slug = 'dairy-frozen';

INSERT INTO products (slug, name, brand_id, category_id, parent_company, type, description, barcode, pack_size, serving_size, serving_unit, tags, veg_status, source_url, is_demo, added_at)
SELECT 'amul-gold-full-cream-milk', 'Amul Gold Full Cream Milk', b.id, c.id, 'Gujarat Co-operative Milk Marketing Federation Ltd. (GCMMF)', 'food', 'Pasteurised full cream milk with 6% milk fat for rich everyday dairy nutrition.', '8901262260107', '1 L', 'Data unavailable', 'ml', '{}'::text[], 'Veg', 'https://world.openfoodfacts.org/product/8901262260107/amul-gold-milky-milk', false, now()
FROM brands b, categories c
WHERE b.slug = 'amul' AND c.slug = 'dairy-frozen';

INSERT INTO products (slug, name, brand_id, category_id, parent_company, type, description, barcode, pack_size, serving_size, serving_unit, tags, veg_status, source_url, is_demo, added_at)
SELECT 'amul-taaza-toned-milk', 'Amul Taaza Toned Milk', b.id, c.id, 'Gujarat Co-operative Milk Marketing Federation Ltd. (GCMMF)', 'beverage', 'Homogenised toned milk with 3.0% fat and 8.5% solids-not-fat, suitable for tea, coffee, and daily use.', '3948262150088', '1 L', 'Data unavailable', 'ml', '{}'::text[], 'Veg', 'https://www.bigbasket.com/pd/40239253/amul-taaza-toned-milk-pasteurised-pure-fresh-no-preservatives-2-l-pouch/', false, now()
FROM brands b, categories c
WHERE b.slug = 'amul' AND c.slug = 'dairy-frozen';

INSERT INTO products (slug, name, brand_id, category_id, parent_company, type, description, barcode, pack_size, serving_size, serving_unit, tags, veg_status, source_url, is_demo, added_at)
SELECT 'amul-cheese-slices', 'Amul Cheese Slices', b.id, c.id, 'Gujarat Co-operative Milk Marketing Federation Ltd. (GCMMF)', 'food', 'Individually wrapped processed cheese slices made from graded milk and microbial rennet.', NULL, '100 g', 'Data unavailable', 'g', '{}'::text[], 'Veg', 'https://flowcery.com/products/amul-cheese-slices', false, now()
FROM brands b, categories c
WHERE b.slug = 'amul' AND c.slug = 'dairy-frozen';

INSERT INTO products (slug, name, brand_id, category_id, parent_company, type, description, barcode, pack_size, serving_size, serving_unit, tags, veg_status, source_url, is_demo, added_at)
SELECT 'amul-kool-elaichi', 'Amul Kool Royal Flavoured Elaichi Milk', b.id, c.id, 'Gujarat Co-operative Milk Marketing Federation Ltd. (GCMMF)', 'beverage', 'Ready-to-drink cardamom-flavoured sweetened toned milk beverage.', '8901262152334', '180 ml', '180 ml', 'ml', '{}'::text[], 'Veg', 'https://www.bigbasket.com/pd/40005027/amul-kool-elaichi-200-ml-pet-bottle/', false, now()
FROM brands b, categories c
WHERE b.slug = 'amul' AND c.slug = 'dairy-frozen';

INSERT INTO products (slug, name, brand_id, category_id, parent_company, type, description, barcode, pack_size, serving_size, serving_unit, tags, veg_status, source_url, is_demo, added_at)
SELECT 'amul-masti-dahi', 'Amul Masti Dahi', b.id, c.id, 'Gujarat Co-operative Milk Marketing Federation Ltd. (GCMMF)', 'food', 'Fresh pasteurised curd made from toned milk with no added sugar.', '8901262201070', '400 g', 'Data unavailable', 'g', '{}'::text[], 'Veg', 'https://www.bigbasket.com/pd/40006925/amul-masti-dahi-400-g-cup/', false, now()
FROM brands b, categories c
WHERE b.slug = 'amul' AND c.slug = 'dairy-frozen';

INSERT INTO products (slug, name, brand_id, category_id, parent_company, type, description, barcode, pack_size, serving_size, serving_unit, tags, veg_status, source_url, is_demo, added_at)
SELECT 'amul-vanilla-magic-ice-cream', 'Amul Vanilla Magic Ice Cream', b.id, c.id, 'Gujarat Co-operative Milk Marketing Federation Ltd. (GCMMF)', 'food', 'Classic vanilla-flavoured dairy ice cream tub crafted with real milk solids and sugar.', NULL, '1 L', 'Data unavailable', 'g', '{}'::text[], 'Veg', 'https://blinkit.com/prn/amul-vanilla-magic-ice-cream/prid/438914', false, now()
FROM brands b, categories c
WHERE b.slug = 'amul' AND c.slug = 'dairy-frozen';

INSERT INTO products (slug, name, brand_id, category_id, parent_company, type, description, barcode, pack_size, serving_size, serving_unit, tags, veg_status, source_url, is_demo, added_at)
SELECT 'amul-elaichi-shrikhand', 'Amul Elaichi Shrikhand', b.id, c.id, 'Gujarat Co-operative Milk Marketing Federation Ltd. (GCMMF)', 'food', 'Traditional sweetened, cardamom-flavoured Indian strained curd dessert.', NULL, '500 g', '50 g', 'g', '{}'::text[], 'Veg', 'https://www.bigbasket.com/pd/104833/amul-elaichi-shrikhand-500-g-cup/', false, now()
FROM brands b, categories c
WHERE b.slug = 'amul' AND c.slug = 'dairy-frozen';

INSERT INTO products (slug, name, brand_id, category_id, parent_company, type, description, barcode, pack_size, serving_size, serving_unit, tags, veg_status, source_url, is_demo, added_at)
SELECT 'mother-dairy-toned-milk', 'Mother Dairy Toned Milk', b.id, c.id, 'Mother Dairy Fruit & Vegetable Pvt. Ltd.', 'beverage', 'Vitamin A and D2 fortified toned milk with minimum 3% fat and 8.5% SNF.', NULL, '1 L', 'Data unavailable', 'ml', '{}'::text[], 'Veg', 'https://www.bigbasket.com/pd/40160355/mother-dairy-toned-milk-1-l-pouch/', false, now()
FROM brands b, categories c
WHERE b.slug = 'mother-dairy' AND c.slug = 'dairy-frozen';

INSERT INTO products (slug, name, brand_id, category_id, parent_company, type, description, barcode, pack_size, serving_size, serving_unit, tags, veg_status, source_url, is_demo, added_at)
SELECT 'mother-dairy-classic-dahi', 'Mother Dairy Classic Dahi', b.id, c.id, 'Mother Dairy Fruit & Vegetable Pvt. Ltd.', 'food', 'Thick, creamy plain curd made from milk with no added sugar or preservatives.', NULL, '80 g', '80 g', 'g', '{}'::text[], 'Veg', 'https://www.bigbasket.com/pd/40181061/mother-dairy-classic-dahi-85-g-cup/', false, now()
FROM brands b, categories c
WHERE b.slug = 'mother-dairy' AND c.slug = 'dairy-frozen';

INSERT INTO products (slug, name, brand_id, category_id, parent_company, type, description, barcode, pack_size, serving_size, serving_unit, tags, veg_status, source_url, is_demo, added_at)
SELECT 'mother-dairy-malai-paneer', 'Mother Dairy Ultimate Malai Paneer', b.id, c.id, 'Mother Dairy Fruit & Vegetable Pvt. Ltd.', 'food', 'Fresh, soft non-melting Indian cottage cheese made from cow''s milk with no added sugar.', NULL, '200 g', '20 g', 'g', '{}'::text[], 'Veg', 'https://www.bigbasket.com/pd/40189284/mother-dairy-ultimate-paneer-fresh-high-protein-200-g/?nc=ps', false, now()
FROM brands b, categories c
WHERE b.slug = 'mother-dairy' AND c.slug = 'dairy-frozen';

INSERT INTO products (slug, name, brand_id, category_id, parent_company, type, description, barcode, pack_size, serving_size, serving_unit, tags, veg_status, source_url, is_demo, added_at)
SELECT 'epigamia-greek-yogurt-natural', 'Epigamia Natural Greek Yogurt', b.id, c.id, 'Drums Food International Pvt. Ltd.', 'food', 'Thick, strained high-protein unsweetened Greek yogurt with live active cultures and no added sugar.', '8906059635007', '400 g', 'Data unavailable', 'g', '{}'::text[], 'Veg', 'https://bbnow.bigbasket.com/pd/40103424/epigamia-greek-yogurt-natural-low-fat-400-g-cup/?nc=l2category', false, now()
FROM brands b, categories c
WHERE b.slug = 'epigamia' AND c.slug = 'dairy-frozen';

INSERT INTO products (slug, name, brand_id, category_id, parent_company, type, description, barcode, pack_size, serving_size, serving_unit, tags, veg_status, source_url, is_demo, added_at)
SELECT 'pepsi-soft-drink', 'Pepsi Soft Drink', b.id, c.id, 'PepsiCo India', 'beverage', 'Carbonated cola-flavoured soft drink sweetened with sugar and containing caffeine.', '8902080104024', '750 ml', '200 ml', 'ml', '{}'::text[], 'Veg', 'https://www.bigbasket.com/pd/251047/pepsi-soft-drink-750-ml/', false, now()
FROM brands b, categories c
WHERE b.slug = 'pepsi' AND c.slug = 'carbonated-drinks';

INSERT INTO products (slug, name, brand_id, category_id, parent_company, type, description, barcode, pack_size, serving_size, serving_unit, tags, veg_status, source_url, is_demo, added_at)
SELECT 'pepsi-black', 'Pepsi Black', b.id, c.id, 'PepsiCo India', 'beverage', 'Zero-sugar carbonated cola-flavoured beverage sweetened with sucralose and acesulfame K.', '8902080001354', 'Data unavailable', 'Data unavailable', 'ml', '{}'::text[], NULL, 'https://in-hi.openfoodfacts.org/product/8902080001354/pepsi-black', false, now()
FROM brands b, categories c
WHERE b.slug = 'pepsi' AND c.slug = 'carbonated-drinks';

INSERT INTO products (slug, name, brand_id, category_id, parent_company, type, description, barcode, pack_size, serving_size, serving_unit, tags, veg_status, source_url, is_demo, added_at)
SELECT 'mountain-dew', 'Mountain Dew Soft Drink', b.id, c.id, 'PepsiCo India', 'beverage', 'Citrus-flavoured caffeinated carbonated soft drink bottled in India by Varun Beverages for PepsiCo.', '8902080364053', '750 ml', 'Data unavailable', 'ml', '{}'::text[], 'Veg', 'https://www.bigbasket.com/pd/1214207/mountain-dew-soft-drink-8x250-ml/', false, now()
FROM brands b, categories c
WHERE b.slug = 'mountain-dew' AND c.slug = 'carbonated-drinks';

INSERT INTO products (slug, name, brand_id, category_id, parent_company, type, description, barcode, pack_size, serving_size, serving_unit, tags, veg_status, source_url, is_demo, added_at)
SELECT '7up-soft-drink', '7UP Lemon Soft Drink', b.id, c.id, 'PepsiCo India', 'beverage', 'Caffeine-free lemon-lime carbonated soft drink without synthetic colours or artificial sweeteners.', '0012000520327', '750 ml', 'Data unavailable', 'ml', '{}'::text[], 'Veg', 'https://world.openfoodfacts.org/product/0012000520327/7up', false, now()
FROM brands b, categories c
WHERE b.slug = '7up' AND c.slug = 'carbonated-drinks';

INSERT INTO products (slug, name, brand_id, category_id, parent_company, type, description, barcode, pack_size, serving_size, serving_unit, tags, veg_status, source_url, is_demo, added_at)
SELECT 'mirinda-orange', 'Mirinda Orange Soft Drink', b.id, c.id, 'PepsiCo India', 'beverage', 'Carbonated orange-flavoured soft drink sweetened with sugar and containing permitted synthetic colour INS 110.', '8902080204588', '750 ml', 'Data unavailable', 'ml', '{}'::text[], 'Veg', 'https://quickcommercedata.com/products/bigbasket--mirinda--soft-drink-with-added-orange-flavour--40130831', false, now()
FROM brands b, categories c
WHERE b.slug = 'mirinda' AND c.slug = 'carbonated-drinks';

INSERT INTO products (slug, name, brand_id, category_id, parent_company, type, description, barcode, pack_size, serving_size, serving_unit, tags, veg_status, source_url, is_demo, added_at)
SELECT 'coca-cola-original', 'Coca-Cola Original Taste Soft Drink', b.id, c.id, 'The Coca-Cola Company', 'beverage', 'Classic carbonated cola-flavoured soft drink manufactured in India by Hindustan Coca-Cola Beverages.', NULL, '300 ml', 'Data unavailable', 'ml', '{}'::text[], 'Veg', 'https://www.bigbasket.com/pd/100401160/coca-cola-soft-drink-original-taste-300-ml-can/', false, now()
FROM brands b, categories c
WHERE b.slug = 'coca-cola-india' AND c.slug = 'carbonated-drinks';

INSERT INTO products (slug, name, brand_id, category_id, parent_company, type, description, barcode, pack_size, serving_size, serving_unit, tags, veg_status, source_url, is_demo, added_at)
SELECT 'coca-cola-zero-sugar', 'Coca-Cola Zero Sugar', b.id, c.id, 'The Coca-Cola Company', 'beverage', 'Zero-calorie, zero-sugar carbonated cola beverage sweetened with non-nutritive sweeteners.', '8992761002060', 'Data unavailable', '390 ml', 'ml', '{}'::text[], NULL, 'https://world.openfoodfacts.org/product/8992761002060/coca-cola-zero-sugar', false, now()
FROM brands b, categories c
WHERE b.slug = 'coca-cola-india' AND c.slug = 'carbonated-drinks';

INSERT INTO products (slug, name, brand_id, category_id, parent_company, type, description, barcode, pack_size, serving_size, serving_unit, tags, veg_status, source_url, is_demo, added_at)
SELECT 'thums-up', 'Thums Up', b.id, c.id, 'The Coca-Cola Company', 'beverage', 'Strong, fizzy Indian cola-flavoured carbonated soft drink with added caffeine.', '8901764042300', '750 ml', '200 ml', 'ml', '{}'::text[], NULL, 'https://www.coca-cola.com/in/en/brands/thums-up/products-thums-up', false, now()
FROM brands b, categories c
WHERE b.slug = 'thums-up' AND c.slug = 'carbonated-drinks';

INSERT INTO products (slug, name, brand_id, category_id, parent_company, type, description, barcode, pack_size, serving_size, serving_unit, tags, veg_status, source_url, is_demo, added_at)
SELECT 'sprite-india', 'Sprite', b.id, c.id, 'The Coca-Cola Company', 'beverage', 'Clear lemon-lime carbonated soft drink made with natural flavouring substances.', '3948764032301', 'Data unavailable', 'Data unavailable', 'ml', '{}'::text[], NULL, 'https://world.openfoodfacts.org/product/3948764032301/sprite', false, now()
FROM brands b, categories c
WHERE b.slug = 'sprite' AND c.slug = 'carbonated-drinks';

INSERT INTO products (slug, name, brand_id, category_id, parent_company, type, description, barcode, pack_size, serving_size, serving_unit, tags, veg_status, source_url, is_demo, added_at)
SELECT 'sprite-zero-sugar', 'Sprite Zero Sugar', b.id, c.id, 'The Coca-Cola Company', 'beverage', 'Zero-sugar, zero-calorie lemon-lime carbonated beverage sweetened with steviol glycosides and sucralose.', NULL, '750 ml', 'Data unavailable', 'ml', '{}'::text[], NULL, 'https://www.bigbasket.com/pd/40359226/sprite-zero-sugar-lemon-lime-flavoured-carbonated-water-750-ml-pet-bottle/', false, now()
FROM brands b, categories c
WHERE b.slug = 'sprite' AND c.slug = 'carbonated-drinks';

INSERT INTO products (slug, name, brand_id, category_id, parent_company, type, description, barcode, pack_size, serving_size, serving_unit, tags, veg_status, source_url, is_demo, added_at)
SELECT 'fanta-orange', 'Fanta Orange', b.id, c.id, 'The Coca-Cola Company', 'beverage', 'Orange-flavoured carbonated soft drink with permitted colour (110) and added sugars.', NULL, 'Data unavailable', '200 ml', 'ml', '{}'::text[], NULL, 'https://www.coca-cola.com/in/en/brands/fanta', false, now()
FROM brands b, categories c
WHERE b.slug = 'fanta' AND c.slug = 'carbonated-drinks';

INSERT INTO products (slug, name, brand_id, category_id, parent_company, type, description, barcode, pack_size, serving_size, serving_unit, tags, veg_status, source_url, is_demo, added_at)
SELECT 'limca', 'Limca', b.id, c.id, 'The Coca-Cola Company', 'beverage', 'Indian lime-and-lemon flavoured carbonated soft drink with a cloudy citrus profile.', '3948764052910', 'Data unavailable', '200 ml', 'ml', '{}'::text[], NULL, 'https://www.coca-cola.com/in/en/brands/limca/products-limca', false, now()
FROM brands b, categories c
WHERE b.slug = 'limca' AND c.slug = 'carbonated-drinks';

INSERT INTO products (slug, name, brand_id, category_id, parent_company, type, description, barcode, pack_size, serving_size, serving_unit, tags, veg_status, source_url, is_demo, added_at)
SELECT 'appy-fizz', 'Appy Fizz Apple Flavoured Sparkling Drink', b.id, c.id, 'Parle Agro', 'beverage', 'Carbonated apple-flavoured sparkling beverage manufactured in India by Parle Agro.', '8902579002442', '1 L', '100 ml', 'ml', '{}'::text[], 'Veg', 'https://www.bigbasket.com/pd/265692/appy-fizz-apple-juice-based-drink-1-l-bottle/?nc=l3category', false, now()
FROM brands b, categories c
WHERE b.slug = 'appy-fizz' AND c.slug = 'carbonated-drinks';

INSERT INTO products (slug, name, brand_id, category_id, parent_company, type, description, barcode, pack_size, serving_size, serving_unit, tags, veg_status, source_url, is_demo, added_at)
SELECT 'tropicana-orange-100', 'Tropicana Premium Gold Orange Juice', b.id, c.id, 'PepsiCo India', 'beverage', '100% orange juice with no added sugar, preservatives, or artificial flavours.', NULL, '1 L', 'Data unavailable', 'ml', '{}'::text[], 'Veg', 'https://www.bigbasket.com/pd/229787/tropicana-100-orange-juice-1-l/', false, now()
FROM brands b, categories c
WHERE b.slug = 'tropicana-india' AND c.slug = 'juices-fruit-drinks';

INSERT INTO products (slug, name, brand_id, category_id, parent_company, type, description, barcode, pack_size, serving_size, serving_unit, tags, veg_status, source_url, is_demo, added_at)
SELECT 'slice-mango', 'Slice Mango Drink', b.id, c.id, 'PepsiCo India', 'beverage', 'Mango-flavoured fruit drink made with 5.1% concentrated mango pulp, sugar, and steviol glycoside.', '8902080404179', '1.75 L', '200 ml', 'ml', '{}'::text[], NULL, 'https://blinkit.com/prn/slice-mango-drink/prid/32790', false, now()
FROM brands b, categories c
WHERE b.slug = 'slice' AND c.slug = 'juices-fruit-drinks';

INSERT INTO products (slug, name, brand_id, category_id, parent_company, type, description, barcode, pack_size, serving_size, serving_unit, tags, veg_status, source_url, is_demo, added_at)
SELECT 'maaza-mango', 'Maaza Original Mango Drink', b.id, c.id, 'The Coca-Cola Company', 'beverage', 'Still mango fruit drink made with 18.8% mango pulp including Alphonso mango.', NULL, '200 ml', 'Data unavailable', 'ml', '{}'::text[], NULL, 'https://www.coca-cola.com/in/en/brands/maaza', false, now()
FROM brands b, categories c
WHERE b.slug = 'maaza' AND c.slug = 'juices-fruit-drinks';

INSERT INTO products (slug, name, brand_id, category_id, parent_company, type, description, barcode, pack_size, serving_size, serving_unit, tags, veg_status, source_url, is_demo, added_at)
SELECT 'minute-maid-pulpy-orange', 'Minute Maid Pulpy Orange', b.id, c.id, 'The Coca-Cola Company', 'beverage', 'Sweetened orange juice drink sold in India under the Minute Maid brand.', '8901764362750', 'Data unavailable', 'Data unavailable', 'ml', '{}'::text[], NULL, 'https://world.openfoodfacts.org/product/8901764362750/pulpy-orange-minute-maid', false, now()
FROM brands b, categories c
WHERE b.slug = 'minute-maid' AND c.slug = 'juices-fruit-drinks';

INSERT INTO products (slug, name, brand_id, category_id, parent_company, type, description, barcode, pack_size, serving_size, serving_unit, tags, veg_status, source_url, is_demo, added_at)
SELECT 'b-natural-mixed-fruit', 'B Natural Mixed Fruit', b.id, c.id, 'ITC Limited', 'beverage', 'Mixed fruit beverage made with Indian fruit pulp, added polydextrose fibre, and vitamin C, with no concentrate or preservatives.', '8901725100025', '180 ml', 'Data unavailable', 'ml', '{}'::text[], 'Veg', 'https://bnatural.in/fruits-fibre/mixed-fruit.html', false, now()
FROM brands b, categories c
WHERE b.slug = 'b-natural-itc' AND c.slug = 'juices-fruit-drinks';

INSERT INTO products (slug, name, brand_id, category_id, parent_company, type, description, barcode, pack_size, serving_size, serving_unit, tags, veg_status, source_url, is_demo, added_at)
SELECT 'real-fruit-power-mixed-fruit', 'Real Fruit Power Mixed Fruit', b.id, c.id, 'Dabur India Ltd.', 'beverage', 'Mixed fruit juice beverage fortified with vitamins A, C, and E from blended fruit purees and concentrates.', '8901207043185', '1 L', 'Data unavailable', 'ml', '{}'::text[], NULL, 'https://world.openfoodfacts.org/product/8901207043185/mixed-fruit-vitamin-boost-real-fruit-power', false, now()
FROM brands b, categories c
WHERE b.slug = 'real-dabur' AND c.slug = 'juices-fruit-drinks';

INSERT INTO products (slug, name, brand_id, category_id, parent_company, type, description, barcode, pack_size, serving_size, serving_unit, tags, veg_status, source_url, is_demo, added_at)
SELECT 'paper-boat-aamras', 'Paper Boat Aamras', b.id, c.id, 'Hector Beverages Pvt. Ltd.', 'beverage', 'Traditional-style Indian mango beverage made with mango pulp, sugar, cardamom, and saffron.', '8908001705448', '215 ml', 'Data unavailable', 'ml', '{}'::text[], 'Veg', 'https://quickcommercedata.com/products/blinkit--paper-boat--aamras-mango-drink--5440', false, now()
FROM brands b, categories c
WHERE b.slug = 'paper-boat' AND c.slug = 'juices-fruit-drinks';

INSERT INTO products (slug, name, brand_id, category_id, parent_company, type, description, barcode, pack_size, serving_size, serving_unit, tags, veg_status, source_url, is_demo, added_at)
SELECT 'frooti-mango', 'Frooti Mango Drink', b.id, c.id, 'Parle Agro', 'beverage', 'Non-carbonated mango drink containing 11.2% mango pulp with no added preservatives.', '8902579001605', '150 ml', '100 ml', 'ml', '{}'::text[], 'Veg', 'https://www.bigbasket.com/pd/40358177/frooti-mango-drink-150-ml/', false, now()
FROM brands b, categories c
WHERE b.slug = 'frooti' AND c.slug = 'juices-fruit-drinks';

INSERT INTO products (slug, name, brand_id, category_id, parent_company, type, description, barcode, pack_size, serving_size, serving_unit, tags, veg_status, source_url, is_demo, added_at)
SELECT 'sting-energy', 'Sting Energy Drink', b.id, c.id, 'PepsiCo India', 'beverage', 'Carbonated caffeinated energy drink containing taurine, inositol, B-vitamins, sugar, and non-caloric sweeteners.', '8902080100491', 'Data unavailable', 'Data unavailable', 'ml', '{}'::text[], NULL, 'https://world.openfoodfacts.org/product/8902080100491/sting-energy-pepsico-inc', false, now()
FROM brands b, categories c
WHERE b.slug = 'sting' AND c.slug = 'energy-sports-drinks';

INSERT INTO products (slug, name, brand_id, category_id, parent_company, type, description, barcode, pack_size, serving_size, serving_unit, tags, veg_status, source_url, is_demo, added_at)
SELECT 'red-bull-energy-drink', 'Red Bull Energy Drink', b.id, c.id, 'Red Bull GmbH', 'beverage', 'Carbonated functional energy drink containing 30 mg caffeine, 400 mg taurine, and B-group vitamins per 100 ml.', '9002490224844', '250 ml', '250 ml', 'ml', '{}'::text[], 'Veg', 'https://www.bigbasket.com/pd/100012278/red-bull-energy-drink-250-ml-can/', false, now()
FROM brands b, categories c
WHERE b.slug = 'red-bull-india' AND c.slug = 'energy-sports-drinks';

INSERT INTO products (slug, name, brand_id, category_id, parent_company, type, description, barcode, pack_size, serving_size, serving_unit, tags, veg_status, source_url, is_demo, added_at)
SELECT 'monster-energy-original', 'Monster Energy Drink (Original Green)', b.id, c.id, 'Monster Beverage Corporation', 'beverage', 'Carbonated energy drink with taurine, caffeine, glucuronolactone, inositol, and B-vitamins.', '0070847020639', '350 ml', 'Data unavailable', 'ml', '{}'::text[], NULL, 'https://www.bigbasket.com/pd/40130624/monster-energy-drink-350-ml/', false, now()
FROM brands b, categories c
WHERE b.slug = 'monster-energy' AND c.slug = 'energy-sports-drinks';

INSERT INTO products (slug, name, brand_id, category_id, parent_company, type, description, barcode, pack_size, serving_size, serving_unit, tags, veg_status, source_url, is_demo, added_at)
SELECT 'gatorade-lemon', 'Gatorade Sports Drink - Lemon Flavour', b.id, c.id, 'PepsiCo India', 'beverage', 'Lemon-flavoured electrolyte sports drink formulated with sugar, dextrose, and mineral salts to rehydrate during exercise.', NULL, '500 ml', '100 ml', 'ml', '{}'::text[], 'Veg', 'https://www.bigbasket.com/pd/265739/gatorade-sports-drink-lemon-flavour-500-ml/', false, now()
FROM brands b, categories c
WHERE b.slug = 'gatorade' AND c.slug = 'energy-sports-drinks';

INSERT INTO products (slug, name, brand_id, category_id, parent_company, type, description, barcode, pack_size, serving_size, serving_unit, tags, veg_status, source_url, is_demo, added_at)
SELECT 'horlicks-classic-malt', 'Horlicks Classic Malt Nutrition Drink', b.id, c.id, 'Hindustan Unilever Limited (HUL)', 'food', 'Malted milk-based nutritional drink powder made with barley, wheat, and milk solids, fortified with 27 nutrients.', '8901030976988', '500 g', '27 g', 'g', '{}'::text[], 'Veg', 'https://www.bigbasket.com/pd/40359127/horlicks-classic-malt-nutrition-drink-500-g-pouch/', false, now()
FROM brands b, categories c
WHERE b.slug = 'horlicks' AND c.slug = 'health-hot-beverages';

INSERT INTO products (slug, name, brand_id, category_id, parent_company, type, description, barcode, pack_size, serving_size, serving_unit, tags, veg_status, source_url, is_demo, added_at)
SELECT 'complan-royale-chocolate', 'Complan Royale Chocolate', b.id, c.id, 'Zydus Wellness', 'food', 'Dairy-based chocolate nutritional beverage mix with 54.7% milk solids and 34 vital nutrients.', '8901542000959', '700 g', '33 g', 'g', '{}'::text[], 'Veg', 'https://www.bigbasket.com/pd/40324377/complan-dairy-based-beverage-mix-royale-chocolate-flavour-700-g/', false, now()
FROM brands b, categories c
WHERE b.slug = 'complan' AND c.slug = 'health-hot-beverages';

INSERT INTO products (slug, name, brand_id, category_id, parent_company, type, description, barcode, pack_size, serving_size, serving_unit, tags, veg_status, source_url, is_demo, added_at)
SELECT 'nescafe-classic', 'Nescafé Classic Instant Coffee', b.id, c.id, 'Nestlé India', 'food', '100% pure soluble instant coffee powder made from roasted coffee beans with no preservatives.', '8901058027662', 'Data unavailable', '1 g', 'g', '{}'::text[], 'Veg', 'https://www.bigbasket.com/pd/1229124/nescafe-classic-coffee-100-pure-rich-soluble-powder-no-preservatives-1920-x-4-g/', false, now()
FROM brands b, categories c
WHERE b.slug = 'nescafe-classic' AND c.slug = 'health-hot-beverages';

INSERT INTO products (slug, name, brand_id, category_id, parent_company, type, description, barcode, pack_size, serving_size, serving_unit, tags, veg_status, source_url, is_demo, added_at)
SELECT 'bru-instant', 'Bru Instant Coffee', b.id, c.id, 'Hindustan Unilever Limited (HUL)', 'food', 'Instant coffee-chicory blend composed of 70% coffee and 30% chicory.', '8909106045439', '50 g', 'Data unavailable', 'g', '{}'::text[], 'Veg', 'https://wiimo.in/product/bd471d4a-5ed0-4ffc-89df-b760cc526d40', false, now()
FROM brands b, categories c
WHERE b.slug = 'bru-instant' AND c.slug = 'health-hot-beverages';

INSERT INTO products (slug, name, brand_id, category_id, parent_company, type, description, barcode, pack_size, serving_size, serving_unit, tags, veg_status, source_url, is_demo, added_at)
SELECT 'tata-tea-gold', 'Tata Tea Gold', b.id, c.id, 'Tata Consumer Products', 'food', 'Assam black tea leaf blend marketed by Tata Consumer Products.', '8901052003723', '500 g', 'Data unavailable', 'g', '{}'::text[], 'Veg', 'https://in.openfoodfacts.org/product/8901052003723/tata-tea-gold', false, now()
FROM brands b, categories c
WHERE b.slug = 'tata-tea-gold' AND c.slug = 'health-hot-beverages';

INSERT INTO products (slug, name, brand_id, category_id, parent_company, type, description, barcode, pack_size, serving_size, serving_unit, tags, veg_status, source_url, is_demo, added_at)
SELECT 'kissan-mixed-fruit-jam', 'Kissan Mixed Fruit Jam', b.id, c.id, 'Hindustan Unilever Limited (HUL)', 'food', 'Sweetened mixed fruit jam containing a 60% blend of papaya, pear, apple, banana, pineapple, orange, mango, and grape.', '8901030922787', '90 g', 'Data unavailable', 'g', '{}'::text[], 'Veg', 'https://world.openfoodfacts.org/product/8901030922787/mixed-fruit-jam-kissan', false, now()
FROM brands b, categories c
WHERE b.slug = 'kissan' AND c.slug = 'sauces-spreads-staples';

INSERT INTO products (slug, name, brand_id, category_id, parent_company, type, description, barcode, pack_size, serving_size, serving_unit, tags, veg_status, source_url, is_demo, added_at)
SELECT 'kissan-fresh-tomato-ketchup', 'Kissan Fresh Tomato Ketchup', b.id, c.id, 'Hindustan Unilever Limited (HUL)', 'food', 'Tomato ketchup made from concentrated tomato paste equivalent to 78% tomato puree.', '8901030921667', '1 kg', 'Data unavailable', 'g', '{}'::text[], 'Veg', 'https://forkin.io/products/8901030921667', false, now()
FROM brands b, categories c
WHERE b.slug = 'kissan' AND c.slug = 'sauces-spreads-staples';

INSERT INTO products (slug, name, brand_id, category_id, parent_company, type, description, barcode, pack_size, serving_size, serving_unit, tags, veg_status, source_url, is_demo, added_at)
SELECT 'maggi-rich-tomato-ketchup', 'Maggi Rich Tomato Ketchup', b.id, c.id, 'Nestlé India Limited', 'food', 'Sweet and tangy tomato ketchup made with 23% tomato paste, onion, garlic, and Indian spice extracts.', '8901058867381', 'Data unavailable', 'Data unavailable', 'g', '{}'::text[], 'Veg', 'https://world.openfoodfacts.org/product/8901058867381/rich-tomato-ketchup-maggi', false, now()
FROM brands b, categories c
WHERE b.slug = NULL AND c.slug = 'sauces-spreads-staples';

INSERT INTO products (slug, name, brand_id, category_id, parent_company, type, description, barcode, pack_size, serving_size, serving_unit, tags, veg_status, source_url, is_demo, added_at)
SELECT 'sundrop-peanut-butter-creamy', 'Sundrop Peanut Butter 100% Natural Creamy', b.id, c.id, 'Agro Tech Foods Limited', 'food', 'Single-ingredient creamy peanut butter made exclusively from roasted peanuts.', '8901512144201', '924 g', '30 g', 'g', '{}'::text[], 'Veg', 'https://world.openfoodfacts.org/product/8901512144201/peanut-butter-100-natural-creamy-sundrop', false, now()
FROM brands b, categories c
WHERE b.slug = 'sundrop' AND c.slug = 'sauces-spreads-staples';

INSERT INTO products (slug, name, brand_id, category_id, parent_company, type, description, barcode, pack_size, serving_size, serving_unit, tags, veg_status, source_url, is_demo, added_at)
SELECT 'pintola-peanut-butter-creamy', 'Pintola All Natural Peanut Butter Creamy Unsweetened', b.id, c.id, 'Das Foodtech Pvt. Ltd.', 'food', 'High-protein unsweetened creamy peanut butter sold by Pintola in India.', '8908010900063', '1 kg', 'Data unavailable', 'g', '{}'::text[], 'Veg', 'https://np.openfoodfacts.org/%E0%A4%89%E0%A4%A4%E0%A5%8D%E0%A4%AA%E0%A4%BE%E0%A4%A6%E0%A4%A8/8908010900063/peanut-butter-all-natural-creamy-unsweetened-pintola', false, now()
FROM brands b, categories c
WHERE b.slug = 'pintola' AND c.slug = 'sauces-spreads-staples';

INSERT INTO products (slug, name, brand_id, category_id, parent_company, type, description, barcode, pack_size, serving_size, serving_unit, tags, veg_status, source_url, is_demo, added_at)
SELECT 'nutella-hazelnut-spread', 'Nutella Hazelnut Spread with Cocoa', b.id, c.id, 'Ferrero', 'food', 'Sweet hazelnut and cocoa spread containing 13% hazelnuts, skimmed milk powder, and palm oil.', NULL, '350 g', '15 g', 'g', '{}'::text[], 'Veg', 'https://www.bigbasket.com/pd/40094923/nutella-hazelnut-spread-with-cocoa-350-g-jar/', false, now()
FROM brands b, categories c
WHERE b.slug = 'nutella-india' AND c.slug = 'sauces-spreads-staples';

INSERT INTO products (slug, name, brand_id, category_id, parent_company, type, description, barcode, pack_size, serving_size, serving_unit, tags, veg_status, source_url, is_demo, added_at)
SELECT 'aashirvaad-shudh-chakki-atta', 'Aashirvaad Shudh Chakki Atta', b.id, c.id, 'ITC Limited', 'food', '100% whole wheat flour milled in India under the Aashirvaad brand.', '8901725121129', '5 kg', '100 g', 'g', '{}'::text[], 'Veg', 'https://world.openfoodfacts.org/product/8901725121129/shudh-chakki-atta-aashirvaad', false, now()
FROM brands b, categories c
WHERE b.slug = 'aashirvaad-atta' AND c.slug = 'sauces-spreads-staples';


-- ============================================
-- Nutrition facts (per 100 g/ml from source; per serving only where serving = 100)
-- free_sugar_g_* always NULL (source labels freeSugarsG as null)
-- ============================================
INSERT INTO nutrition_facts (product_id, serving_size, serving_size_grams, energy_kcal_per_serving, energy_kcal_per_100g, total_fat_g_per_serving, total_fat_g_per_100g, saturated_fat_g_per_serving, saturated_fat_g_per_100g, trans_fat_g_per_serving, trans_fat_g_per_100g, carbohydrates_g_per_serving, carbohydrates_g_per_100g, total_sugar_g_per_serving, total_sugar_g_per_100g, added_sugar_g_per_serving, added_sugar_g_per_100g, free_sugar_g_per_serving, free_sugar_g_per_100g, dietary_fibre_g_per_serving, dietary_fibre_g_per_100g, protein_g_per_serving, protein_g_per_100g, sodium_mg_per_serving, sodium_mg_per_100g, salt_g_per_serving, salt_g_per_100g)
SELECT p.id, 'Data unavailable', 100, 438, 438, 24.8, 24.8, 24.5, 24.5, 0.04, 0.04, 47.4, 47.4, 35.1, 35.1, 28.9, 28.9, NULL, NULL, NULL, NULL, 6.4, 6.4, 97.4, 97.4, 0.243, 0.243
FROM products p WHERE p.slug = 'nestle-kitkat';

INSERT INTO nutrition_facts (product_id, serving_size, serving_size_grams, energy_kcal_per_serving, energy_kcal_per_100g, total_fat_g_per_serving, total_fat_g_per_100g, saturated_fat_g_per_serving, saturated_fat_g_per_100g, trans_fat_g_per_serving, trans_fat_g_per_100g, carbohydrates_g_per_serving, carbohydrates_g_per_100g, total_sugar_g_per_serving, total_sugar_g_per_100g, added_sugar_g_per_serving, added_sugar_g_per_100g, free_sugar_g_per_serving, free_sugar_g_per_100g, dietary_fibre_g_per_serving, dietary_fibre_g_per_100g, protein_g_per_serving, protein_g_per_100g, sodium_mg_per_serving, sodium_mg_per_100g, salt_g_per_serving, salt_g_per_100g)
SELECT p.id, '8.7 g', 8.7, NULL, 447, NULL, 23.5, NULL, 23.2, NULL, 0.05, NULL, 53.2, NULL, 37.4, NULL, 33.8, NULL, NULL, NULL, NULL, NULL, 5.6, NULL, 92.2, NULL, NULL
FROM products p WHERE p.slug = 'nestle-munch-bites';

INSERT INTO nutrition_facts (product_id, serving_size, serving_size_grams, energy_kcal_per_serving, energy_kcal_per_100g, total_fat_g_per_serving, total_fat_g_per_100g, saturated_fat_g_per_serving, saturated_fat_g_per_100g, trans_fat_g_per_serving, trans_fat_g_per_100g, carbohydrates_g_per_serving, carbohydrates_g_per_100g, total_sugar_g_per_serving, total_sugar_g_per_100g, added_sugar_g_per_serving, added_sugar_g_per_100g, free_sugar_g_per_serving, free_sugar_g_per_100g, dietary_fibre_g_per_serving, dietary_fibre_g_per_100g, protein_g_per_serving, protein_g_per_100g, sodium_mg_per_serving, sodium_mg_per_100g, salt_g_per_serving, salt_g_per_100g)
SELECT p.id, '12.5 g', 12.5, NULL, 524, NULL, 30, NULL, 28.7, NULL, 0.09, NULL, 50.1, NULL, 40.9, NULL, 33.9, NULL, NULL, NULL, NULL, NULL, 11.1, NULL, 117.1, NULL, NULL
FROM products p WHERE p.slug = 'nestle-milkybar';

INSERT INTO nutrition_facts (product_id, serving_size, serving_size_grams, energy_kcal_per_serving, energy_kcal_per_100g, total_fat_g_per_serving, total_fat_g_per_100g, saturated_fat_g_per_serving, saturated_fat_g_per_100g, trans_fat_g_per_serving, trans_fat_g_per_100g, carbohydrates_g_per_serving, carbohydrates_g_per_100g, total_sugar_g_per_serving, total_sugar_g_per_100g, added_sugar_g_per_serving, added_sugar_g_per_100g, free_sugar_g_per_serving, free_sugar_g_per_100g, dietary_fibre_g_per_serving, dietary_fibre_g_per_100g, protein_g_per_serving, protein_g_per_100g, sodium_mg_per_serving, sodium_mg_per_100g, salt_g_per_serving, salt_g_per_100g)
SELECT p.id, 'Data unavailable', 100, 722, 722, 80, 80, 52, 52, 0, 0, 0, 0, NULL, NULL, 0, 0, NULL, NULL, NULL, NULL, 0.5, 0.5, 836, 836, NULL, NULL
FROM products p WHERE p.slug = 'amul-pasteurised-butter';

INSERT INTO nutrition_facts (product_id, serving_size, serving_size_grams, energy_kcal_per_serving, energy_kcal_per_100g, total_fat_g_per_serving, total_fat_g_per_100g, saturated_fat_g_per_serving, saturated_fat_g_per_100g, trans_fat_g_per_serving, trans_fat_g_per_100g, carbohydrates_g_per_serving, carbohydrates_g_per_100g, total_sugar_g_per_serving, total_sugar_g_per_100g, added_sugar_g_per_serving, added_sugar_g_per_100g, free_sugar_g_per_serving, free_sugar_g_per_100g, dietary_fibre_g_per_serving, dietary_fibre_g_per_100g, protein_g_per_serving, protein_g_per_100g, sodium_mg_per_serving, sodium_mg_per_100g, salt_g_per_serving, salt_g_per_100g)
SELECT p.id, 'Data unavailable', 100, 86.4, 86.4, 6, 6, 3.9, 3.9, 0, 0, 5, 5, 0, 0, 0, 0, NULL, NULL, 0, 0, 3.1, 3.1, 0, 0, 0, 0
FROM products p WHERE p.slug = 'amul-gold-full-cream-milk';

INSERT INTO nutrition_facts (product_id, serving_size, serving_size_grams, energy_kcal_per_serving, energy_kcal_per_100g, total_fat_g_per_serving, total_fat_g_per_100g, saturated_fat_g_per_serving, saturated_fat_g_per_100g, trans_fat_g_per_serving, trans_fat_g_per_100g, carbohydrates_g_per_serving, carbohydrates_g_per_100g, total_sugar_g_per_serving, total_sugar_g_per_100g, added_sugar_g_per_serving, added_sugar_g_per_100g, free_sugar_g_per_serving, free_sugar_g_per_100g, dietary_fibre_g_per_serving, dietary_fibre_g_per_100g, protein_g_per_serving, protein_g_per_100g, sodium_mg_per_serving, sodium_mg_per_100g, salt_g_per_serving, salt_g_per_100g)
SELECT p.id, 'Data unavailable', 100, 57.8, 57.8, 3, 3, 2, 2, NULL, NULL, 4.7, 4.7, NULL, NULL, 0, 0, NULL, NULL, NULL, NULL, 3, 3, NULL, NULL, NULL, NULL
FROM products p WHERE p.slug = 'amul-taaza-toned-milk';

INSERT INTO nutrition_facts (product_id, serving_size, serving_size_grams, energy_kcal_per_serving, energy_kcal_per_100g, total_fat_g_per_serving, total_fat_g_per_100g, saturated_fat_g_per_serving, saturated_fat_g_per_100g, trans_fat_g_per_serving, trans_fat_g_per_100g, carbohydrates_g_per_serving, carbohydrates_g_per_100g, total_sugar_g_per_serving, total_sugar_g_per_100g, added_sugar_g_per_serving, added_sugar_g_per_100g, free_sugar_g_per_serving, free_sugar_g_per_100g, dietary_fibre_g_per_serving, dietary_fibre_g_per_100g, protein_g_per_serving, protein_g_per_100g, sodium_mg_per_serving, sodium_mg_per_100g, salt_g_per_serving, salt_g_per_100g)
SELECT p.id, 'Data unavailable', 100, 311, 311, 25, 25, 16, 16, 0, 0, 1.5, 1.5, 1.5, 1.5, 0, 0, NULL, NULL, NULL, NULL, 20, 20, 1200, 1200, NULL, NULL
FROM products p WHERE p.slug = 'amul-cheese-slices';

INSERT INTO nutrition_facts (product_id, serving_size, serving_size_grams, energy_kcal_per_serving, energy_kcal_per_100g, total_fat_g_per_serving, total_fat_g_per_100g, saturated_fat_g_per_serving, saturated_fat_g_per_100g, trans_fat_g_per_serving, trans_fat_g_per_100g, carbohydrates_g_per_serving, carbohydrates_g_per_100g, total_sugar_g_per_serving, total_sugar_g_per_100g, added_sugar_g_per_serving, added_sugar_g_per_100g, free_sugar_g_per_serving, free_sugar_g_per_100g, dietary_fibre_g_per_serving, dietary_fibre_g_per_100g, protein_g_per_serving, protein_g_per_100g, sodium_mg_per_serving, sodium_mg_per_100g, salt_g_per_serving, salt_g_per_100g)
SELECT p.id, '180 ml', 180, NULL, 163, NULL, 5.6, NULL, 3.4, NULL, 0, NULL, 22.5, NULL, 22.5, NULL, 14, NULL, NULL, NULL, NULL, NULL, 5.6, NULL, 78, NULL, NULL
FROM products p WHERE p.slug = 'amul-kool-elaichi';

INSERT INTO nutrition_facts (product_id, serving_size, serving_size_grams, energy_kcal_per_serving, energy_kcal_per_100g, total_fat_g_per_serving, total_fat_g_per_100g, saturated_fat_g_per_serving, saturated_fat_g_per_100g, trans_fat_g_per_serving, trans_fat_g_per_100g, carbohydrates_g_per_serving, carbohydrates_g_per_100g, total_sugar_g_per_serving, total_sugar_g_per_100g, added_sugar_g_per_serving, added_sugar_g_per_100g, free_sugar_g_per_serving, free_sugar_g_per_100g, dietary_fibre_g_per_serving, dietary_fibre_g_per_100g, protein_g_per_serving, protein_g_per_100g, sodium_mg_per_serving, sodium_mg_per_100g, salt_g_per_serving, salt_g_per_100g)
SELECT p.id, 'Data unavailable', 100, 62, 62, 3.1, 3.1, 1.9, 1.9, NULL, NULL, 4.4, 4.4, NULL, NULL, 0, 0, NULL, NULL, NULL, NULL, 4.1, 4.1, 61, 61, NULL, NULL
FROM products p WHERE p.slug = 'amul-masti-dahi';

INSERT INTO nutrition_facts (product_id, serving_size, serving_size_grams, energy_kcal_per_serving, energy_kcal_per_100g, total_fat_g_per_serving, total_fat_g_per_100g, saturated_fat_g_per_serving, saturated_fat_g_per_100g, trans_fat_g_per_serving, trans_fat_g_per_100g, carbohydrates_g_per_serving, carbohydrates_g_per_100g, total_sugar_g_per_serving, total_sugar_g_per_100g, added_sugar_g_per_serving, added_sugar_g_per_100g, free_sugar_g_per_serving, free_sugar_g_per_100g, dietary_fibre_g_per_serving, dietary_fibre_g_per_100g, protein_g_per_serving, protein_g_per_100g, sodium_mg_per_serving, sodium_mg_per_100g, salt_g_per_serving, salt_g_per_100g)
SELECT p.id, 'Data unavailable', 100, 215, 215, 13, 13, 7.8, 7.8, 0.5, 0.5, 20.8, 20.8, 20.8, 20.8, 15, 15, NULL, NULL, NULL, NULL, 3.7, 3.7, 52, 52, NULL, NULL
FROM products p WHERE p.slug = 'amul-vanilla-magic-ice-cream';

INSERT INTO nutrition_facts (product_id, serving_size, serving_size_grams, energy_kcal_per_serving, energy_kcal_per_100g, total_fat_g_per_serving, total_fat_g_per_100g, saturated_fat_g_per_serving, saturated_fat_g_per_100g, trans_fat_g_per_serving, trans_fat_g_per_100g, carbohydrates_g_per_serving, carbohydrates_g_per_100g, total_sugar_g_per_serving, total_sugar_g_per_100g, added_sugar_g_per_serving, added_sugar_g_per_100g, free_sugar_g_per_serving, free_sugar_g_per_100g, dietary_fibre_g_per_serving, dietary_fibre_g_per_100g, protein_g_per_serving, protein_g_per_100g, sodium_mg_per_serving, sodium_mg_per_100g, salt_g_per_serving, salt_g_per_100g)
SELECT p.id, '50 g', 50, NULL, 234, NULL, 5, NULL, 2.9, NULL, 0, NULL, 42, NULL, 42, NULL, 41, NULL, NULL, NULL, NULL, NULL, 5.3, NULL, NULL, NULL, NULL
FROM products p WHERE p.slug = 'amul-elaichi-shrikhand';

INSERT INTO nutrition_facts (product_id, serving_size, serving_size_grams, energy_kcal_per_serving, energy_kcal_per_100g, total_fat_g_per_serving, total_fat_g_per_100g, saturated_fat_g_per_serving, saturated_fat_g_per_100g, trans_fat_g_per_serving, trans_fat_g_per_100g, carbohydrates_g_per_serving, carbohydrates_g_per_100g, total_sugar_g_per_serving, total_sugar_g_per_100g, added_sugar_g_per_serving, added_sugar_g_per_100g, free_sugar_g_per_serving, free_sugar_g_per_100g, dietary_fibre_g_per_serving, dietary_fibre_g_per_100g, protein_g_per_serving, protein_g_per_100g, sodium_mg_per_serving, sodium_mg_per_100g, salt_g_per_serving, salt_g_per_100g)
SELECT p.id, 'Data unavailable', 100, 59, 59, 3, 3, 2.2, 2.2, NULL, NULL, 4.7, 4.7, 4.8, 4.8, 0, 0, NULL, NULL, 0, 0, 3.1, 3.1, 55, 55, NULL, NULL
FROM products p WHERE p.slug = 'mother-dairy-toned-milk';

INSERT INTO nutrition_facts (product_id, serving_size, serving_size_grams, energy_kcal_per_serving, energy_kcal_per_100g, total_fat_g_per_serving, total_fat_g_per_100g, saturated_fat_g_per_serving, saturated_fat_g_per_100g, trans_fat_g_per_serving, trans_fat_g_per_100g, carbohydrates_g_per_serving, carbohydrates_g_per_100g, total_sugar_g_per_serving, total_sugar_g_per_100g, added_sugar_g_per_serving, added_sugar_g_per_100g, free_sugar_g_per_serving, free_sugar_g_per_100g, dietary_fibre_g_per_serving, dietary_fibre_g_per_100g, protein_g_per_serving, protein_g_per_100g, sodium_mg_per_serving, sodium_mg_per_100g, salt_g_per_serving, salt_g_per_100g)
SELECT p.id, '80 g', 80, NULL, 62, NULL, 3, NULL, 2.1, NULL, NULL, NULL, 5, NULL, 5, NULL, 0, NULL, NULL, NULL, NULL, NULL, 3.7, NULL, 47.6, NULL, NULL
FROM products p WHERE p.slug = 'mother-dairy-classic-dahi';

INSERT INTO nutrition_facts (product_id, serving_size, serving_size_grams, energy_kcal_per_serving, energy_kcal_per_100g, total_fat_g_per_serving, total_fat_g_per_100g, saturated_fat_g_per_serving, saturated_fat_g_per_100g, trans_fat_g_per_serving, trans_fat_g_per_100g, carbohydrates_g_per_serving, carbohydrates_g_per_100g, total_sugar_g_per_serving, total_sugar_g_per_100g, added_sugar_g_per_serving, added_sugar_g_per_100g, free_sugar_g_per_serving, free_sugar_g_per_100g, dietary_fibre_g_per_serving, dietary_fibre_g_per_100g, protein_g_per_serving, protein_g_per_100g, sodium_mg_per_serving, sodium_mg_per_100g, salt_g_per_serving, salt_g_per_100g)
SELECT p.id, '20 g', 20, NULL, 324, NULL, 28, NULL, 19.8, NULL, NULL, NULL, 2.5, NULL, 2.5, NULL, 0, NULL, NULL, NULL, NULL, NULL, 15.5, NULL, 10, NULL, NULL
FROM products p WHERE p.slug = 'mother-dairy-malai-paneer';

INSERT INTO nutrition_facts (product_id, serving_size, serving_size_grams, energy_kcal_per_serving, energy_kcal_per_100g, total_fat_g_per_serving, total_fat_g_per_100g, saturated_fat_g_per_serving, saturated_fat_g_per_100g, trans_fat_g_per_serving, trans_fat_g_per_100g, carbohydrates_g_per_serving, carbohydrates_g_per_100g, total_sugar_g_per_serving, total_sugar_g_per_100g, added_sugar_g_per_serving, added_sugar_g_per_100g, free_sugar_g_per_serving, free_sugar_g_per_100g, dietary_fibre_g_per_serving, dietary_fibre_g_per_100g, protein_g_per_serving, protein_g_per_100g, sodium_mg_per_serving, sodium_mg_per_100g, salt_g_per_serving, salt_g_per_100g)
SELECT p.id, 'Data unavailable', 100, 76.6, 76.6, 2.2, 2.2, 1.6, 1.6, 0, 0, 6.2, 6.2, 2.9, 2.9, 0, 0, NULL, NULL, NULL, NULL, 8, 8, 55, 55, NULL, NULL
FROM products p WHERE p.slug = 'epigamia-greek-yogurt-natural';

INSERT INTO nutrition_facts (product_id, serving_size, serving_size_grams, energy_kcal_per_serving, energy_kcal_per_100g, total_fat_g_per_serving, total_fat_g_per_100g, saturated_fat_g_per_serving, saturated_fat_g_per_100g, trans_fat_g_per_serving, trans_fat_g_per_100g, carbohydrates_g_per_serving, carbohydrates_g_per_100g, total_sugar_g_per_serving, total_sugar_g_per_100g, added_sugar_g_per_serving, added_sugar_g_per_100g, free_sugar_g_per_serving, free_sugar_g_per_100g, dietary_fibre_g_per_serving, dietary_fibre_g_per_100g, protein_g_per_serving, protein_g_per_100g, sodium_mg_per_serving, sodium_mg_per_100g, salt_g_per_serving, salt_g_per_100g)
SELECT p.id, '200 ml', 200, NULL, 43, NULL, 0, NULL, 0, NULL, 0, NULL, 10.9, NULL, 10.9, NULL, 10.9, NULL, NULL, NULL, NULL, NULL, 0, NULL, 3, NULL, NULL
FROM products p WHERE p.slug = 'pepsi-soft-drink';

INSERT INTO nutrition_facts (product_id, serving_size, serving_size_grams, energy_kcal_per_serving, energy_kcal_per_100g, total_fat_g_per_serving, total_fat_g_per_100g, saturated_fat_g_per_serving, saturated_fat_g_per_100g, trans_fat_g_per_serving, trans_fat_g_per_100g, carbohydrates_g_per_serving, carbohydrates_g_per_100g, total_sugar_g_per_serving, total_sugar_g_per_100g, added_sugar_g_per_serving, added_sugar_g_per_100g, free_sugar_g_per_serving, free_sugar_g_per_100g, dietary_fibre_g_per_serving, dietary_fibre_g_per_100g, protein_g_per_serving, protein_g_per_100g, sodium_mg_per_serving, sodium_mg_per_100g, salt_g_per_serving, salt_g_per_100g)
SELECT p.id, 'Data unavailable', 100, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL
FROM products p WHERE p.slug = 'pepsi-black';

INSERT INTO nutrition_facts (product_id, serving_size, serving_size_grams, energy_kcal_per_serving, energy_kcal_per_100g, total_fat_g_per_serving, total_fat_g_per_100g, saturated_fat_g_per_serving, saturated_fat_g_per_100g, trans_fat_g_per_serving, trans_fat_g_per_100g, carbohydrates_g_per_serving, carbohydrates_g_per_100g, total_sugar_g_per_serving, total_sugar_g_per_100g, added_sugar_g_per_serving, added_sugar_g_per_100g, free_sugar_g_per_serving, free_sugar_g_per_100g, dietary_fibre_g_per_serving, dietary_fibre_g_per_100g, protein_g_per_serving, protein_g_per_100g, sodium_mg_per_serving, sodium_mg_per_100g, salt_g_per_serving, salt_g_per_100g)
SELECT p.id, 'Data unavailable', 100, 49, 49, 0, 0, 0, 0, 0, 0, 12.3, 12.3, 12.3, 12.3, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 8, 8, 0.02, 0.02
FROM products p WHERE p.slug = 'mountain-dew';

INSERT INTO nutrition_facts (product_id, serving_size, serving_size_grams, energy_kcal_per_serving, energy_kcal_per_100g, total_fat_g_per_serving, total_fat_g_per_100g, saturated_fat_g_per_serving, saturated_fat_g_per_100g, trans_fat_g_per_serving, trans_fat_g_per_100g, carbohydrates_g_per_serving, carbohydrates_g_per_100g, total_sugar_g_per_serving, total_sugar_g_per_100g, added_sugar_g_per_serving, added_sugar_g_per_100g, free_sugar_g_per_serving, free_sugar_g_per_100g, dietary_fibre_g_per_serving, dietary_fibre_g_per_100g, protein_g_per_serving, protein_g_per_100g, sodium_mg_per_serving, sodium_mg_per_100g, salt_g_per_serving, salt_g_per_100g)
SELECT p.id, 'Data unavailable', 100, 44, 44, 0, 0, 0, 0, NULL, NULL, 11, 11, 11, 11, 11.7, 11.7, NULL, NULL, 0, 0, 0, 0, 0, 0, 0, 0
FROM products p WHERE p.slug = '7up-soft-drink';

INSERT INTO nutrition_facts (product_id, serving_size, serving_size_grams, energy_kcal_per_serving, energy_kcal_per_100g, total_fat_g_per_serving, total_fat_g_per_100g, saturated_fat_g_per_serving, saturated_fat_g_per_100g, trans_fat_g_per_serving, trans_fat_g_per_100g, carbohydrates_g_per_serving, carbohydrates_g_per_100g, total_sugar_g_per_serving, total_sugar_g_per_100g, added_sugar_g_per_serving, added_sugar_g_per_100g, free_sugar_g_per_serving, free_sugar_g_per_100g, dietary_fibre_g_per_serving, dietary_fibre_g_per_100g, protein_g_per_serving, protein_g_per_100g, sodium_mg_per_serving, sodium_mg_per_100g, salt_g_per_serving, salt_g_per_100g)
SELECT p.id, 'Data unavailable', 100, 55, 55, 0, 0, NULL, NULL, 0, 0, NULL, NULL, 13.8, 13.8, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 14, 14, NULL, NULL
FROM products p WHERE p.slug = 'mirinda-orange';

INSERT INTO nutrition_facts (product_id, serving_size, serving_size_grams, energy_kcal_per_serving, energy_kcal_per_100g, total_fat_g_per_serving, total_fat_g_per_100g, saturated_fat_g_per_serving, saturated_fat_g_per_100g, trans_fat_g_per_serving, trans_fat_g_per_100g, carbohydrates_g_per_serving, carbohydrates_g_per_100g, total_sugar_g_per_serving, total_sugar_g_per_100g, added_sugar_g_per_serving, added_sugar_g_per_100g, free_sugar_g_per_serving, free_sugar_g_per_100g, dietary_fibre_g_per_serving, dietary_fibre_g_per_100g, protein_g_per_serving, protein_g_per_100g, sodium_mg_per_serving, sodium_mg_per_100g, salt_g_per_serving, salt_g_per_100g)
SELECT p.id, 'Data unavailable', 100, 44, 44, 0, 0, NULL, NULL, NULL, NULL, 10.9, 10.9, 10.6, 10.6, 10.6, 10.6, NULL, NULL, NULL, NULL, 0, 0, 8.5, 8.5, NULL, NULL
FROM products p WHERE p.slug = 'coca-cola-original';

INSERT INTO nutrition_facts (product_id, serving_size, serving_size_grams, energy_kcal_per_serving, energy_kcal_per_100g, total_fat_g_per_serving, total_fat_g_per_100g, saturated_fat_g_per_serving, saturated_fat_g_per_100g, trans_fat_g_per_serving, trans_fat_g_per_100g, carbohydrates_g_per_serving, carbohydrates_g_per_100g, total_sugar_g_per_serving, total_sugar_g_per_100g, added_sugar_g_per_serving, added_sugar_g_per_100g, free_sugar_g_per_serving, free_sugar_g_per_100g, dietary_fibre_g_per_serving, dietary_fibre_g_per_100g, protein_g_per_serving, protein_g_per_100g, sodium_mg_per_serving, sodium_mg_per_100g, salt_g_per_serving, salt_g_per_100g)
SELECT p.id, '390 ml', 390, NULL, 0, NULL, 0, NULL, 0, NULL, NULL, NULL, 0, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, 5, NULL, 0.013
FROM products p WHERE p.slug = 'coca-cola-zero-sugar';

INSERT INTO nutrition_facts (product_id, serving_size, serving_size_grams, energy_kcal_per_serving, energy_kcal_per_100g, total_fat_g_per_serving, total_fat_g_per_100g, saturated_fat_g_per_serving, saturated_fat_g_per_100g, trans_fat_g_per_serving, trans_fat_g_per_100g, carbohydrates_g_per_serving, carbohydrates_g_per_100g, total_sugar_g_per_serving, total_sugar_g_per_100g, added_sugar_g_per_serving, added_sugar_g_per_100g, free_sugar_g_per_serving, free_sugar_g_per_100g, dietary_fibre_g_per_serving, dietary_fibre_g_per_100g, protein_g_per_serving, protein_g_per_100g, sodium_mg_per_serving, sodium_mg_per_100g, salt_g_per_serving, salt_g_per_100g)
SELECT p.id, '200 ml', 200, NULL, 42, NULL, 0, NULL, 0, NULL, NULL, NULL, 10.6, NULL, 10.4, NULL, 10.4, NULL, NULL, NULL, 0, NULL, 0, NULL, 0.81, NULL, NULL
FROM products p WHERE p.slug = 'thums-up';

INSERT INTO nutrition_facts (product_id, serving_size, serving_size_grams, energy_kcal_per_serving, energy_kcal_per_100g, total_fat_g_per_serving, total_fat_g_per_100g, saturated_fat_g_per_serving, saturated_fat_g_per_100g, trans_fat_g_per_serving, trans_fat_g_per_100g, carbohydrates_g_per_serving, carbohydrates_g_per_100g, total_sugar_g_per_serving, total_sugar_g_per_100g, added_sugar_g_per_serving, added_sugar_g_per_100g, free_sugar_g_per_serving, free_sugar_g_per_100g, dietary_fibre_g_per_serving, dietary_fibre_g_per_100g, protein_g_per_serving, protein_g_per_100g, sodium_mg_per_serving, sodium_mg_per_100g, salt_g_per_serving, salt_g_per_100g)
SELECT p.id, 'Data unavailable', 100, 49, 49, 0, 0, NULL, NULL, NULL, NULL, 12.2, 12.2, 11.7, 11.7, 11.7, 11.7, NULL, NULL, NULL, NULL, 0, 0, NULL, NULL, NULL, NULL
FROM products p WHERE p.slug = 'sprite-india';

INSERT INTO nutrition_facts (product_id, serving_size, serving_size_grams, energy_kcal_per_serving, energy_kcal_per_100g, total_fat_g_per_serving, total_fat_g_per_100g, saturated_fat_g_per_serving, saturated_fat_g_per_100g, trans_fat_g_per_serving, trans_fat_g_per_100g, carbohydrates_g_per_serving, carbohydrates_g_per_100g, total_sugar_g_per_serving, total_sugar_g_per_100g, added_sugar_g_per_serving, added_sugar_g_per_100g, free_sugar_g_per_serving, free_sugar_g_per_100g, dietary_fibre_g_per_serving, dietary_fibre_g_per_100g, protein_g_per_serving, protein_g_per_100g, sodium_mg_per_serving, sodium_mg_per_100g, salt_g_per_serving, salt_g_per_100g)
SELECT p.id, 'Data unavailable', 100, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, 0, 0, 7.8, 7.8, NULL, NULL
FROM products p WHERE p.slug = 'sprite-zero-sugar';

INSERT INTO nutrition_facts (product_id, serving_size, serving_size_grams, energy_kcal_per_serving, energy_kcal_per_100g, total_fat_g_per_serving, total_fat_g_per_100g, saturated_fat_g_per_serving, saturated_fat_g_per_100g, trans_fat_g_per_serving, trans_fat_g_per_100g, carbohydrates_g_per_serving, carbohydrates_g_per_100g, total_sugar_g_per_serving, total_sugar_g_per_100g, added_sugar_g_per_serving, added_sugar_g_per_100g, free_sugar_g_per_serving, free_sugar_g_per_100g, dietary_fibre_g_per_serving, dietary_fibre_g_per_100g, protein_g_per_serving, protein_g_per_100g, sodium_mg_per_serving, sodium_mg_per_100g, salt_g_per_serving, salt_g_per_100g)
SELECT p.id, '200 ml', 200, NULL, 56, NULL, 0, NULL, NULL, NULL, NULL, NULL, 14, NULL, 13.7, NULL, 13.7, NULL, NULL, NULL, NULL, NULL, 0, NULL, 22.3, NULL, NULL
FROM products p WHERE p.slug = 'fanta-orange';

INSERT INTO nutrition_facts (product_id, serving_size, serving_size_grams, energy_kcal_per_serving, energy_kcal_per_100g, total_fat_g_per_serving, total_fat_g_per_100g, saturated_fat_g_per_serving, saturated_fat_g_per_100g, trans_fat_g_per_serving, trans_fat_g_per_100g, carbohydrates_g_per_serving, carbohydrates_g_per_100g, total_sugar_g_per_serving, total_sugar_g_per_100g, added_sugar_g_per_serving, added_sugar_g_per_100g, free_sugar_g_per_serving, free_sugar_g_per_100g, dietary_fibre_g_per_serving, dietary_fibre_g_per_100g, protein_g_per_serving, protein_g_per_100g, sodium_mg_per_serving, sodium_mg_per_100g, salt_g_per_serving, salt_g_per_100g)
SELECT p.id, '200 ml', 200, NULL, 44, NULL, 0, NULL, NULL, NULL, NULL, NULL, 11.1, NULL, 10.7, NULL, 10.7, NULL, NULL, NULL, NULL, NULL, 0, NULL, 5.6, NULL, NULL
FROM products p WHERE p.slug = 'limca';

INSERT INTO nutrition_facts (product_id, serving_size, serving_size_grams, energy_kcal_per_serving, energy_kcal_per_100g, total_fat_g_per_serving, total_fat_g_per_100g, saturated_fat_g_per_serving, saturated_fat_g_per_100g, trans_fat_g_per_serving, trans_fat_g_per_100g, carbohydrates_g_per_serving, carbohydrates_g_per_100g, total_sugar_g_per_serving, total_sugar_g_per_100g, added_sugar_g_per_serving, added_sugar_g_per_100g, free_sugar_g_per_serving, free_sugar_g_per_100g, dietary_fibre_g_per_serving, dietary_fibre_g_per_100g, protein_g_per_serving, protein_g_per_100g, sodium_mg_per_serving, sodium_mg_per_100g, salt_g_per_serving, salt_g_per_100g)
SELECT p.id, '100 ml', 100, 56, 56, 0, 0, 0, 0, NULL, NULL, 14, 14, 13.9, 13.9, 13.9, 13.9, NULL, NULL, 0, 0, 0, 0, 21.2, 21.2, 0, 0
FROM products p WHERE p.slug = 'appy-fizz';

INSERT INTO nutrition_facts (product_id, serving_size, serving_size_grams, energy_kcal_per_serving, energy_kcal_per_100g, total_fat_g_per_serving, total_fat_g_per_100g, saturated_fat_g_per_serving, saturated_fat_g_per_100g, trans_fat_g_per_serving, trans_fat_g_per_100g, carbohydrates_g_per_serving, carbohydrates_g_per_100g, total_sugar_g_per_serving, total_sugar_g_per_100g, added_sugar_g_per_serving, added_sugar_g_per_100g, free_sugar_g_per_serving, free_sugar_g_per_100g, dietary_fibre_g_per_serving, dietary_fibre_g_per_100g, protein_g_per_serving, protein_g_per_100g, sodium_mg_per_serving, sodium_mg_per_100g, salt_g_per_serving, salt_g_per_100g)
SELECT p.id, 'Data unavailable', 100, 45, 45, 0, 0, 0, 0, 0, 0, 10.3, 10.3, NULL, NULL, 0, 0, NULL, NULL, NULL, NULL, 0.7, 0.7, 5, 5, NULL, NULL
FROM products p WHERE p.slug = 'tropicana-orange-100';

INSERT INTO nutrition_facts (product_id, serving_size, serving_size_grams, energy_kcal_per_serving, energy_kcal_per_100g, total_fat_g_per_serving, total_fat_g_per_100g, saturated_fat_g_per_serving, saturated_fat_g_per_100g, trans_fat_g_per_serving, trans_fat_g_per_100g, carbohydrates_g_per_serving, carbohydrates_g_per_100g, total_sugar_g_per_serving, total_sugar_g_per_100g, added_sugar_g_per_serving, added_sugar_g_per_100g, free_sugar_g_per_serving, free_sugar_g_per_100g, dietary_fibre_g_per_serving, dietary_fibre_g_per_100g, protein_g_per_serving, protein_g_per_100g, sodium_mg_per_serving, sodium_mg_per_100g, salt_g_per_serving, salt_g_per_100g)
SELECT p.id, '200 ml', 200, NULL, 50, NULL, 0, NULL, 0, NULL, 0, NULL, 12.5, NULL, 10.8, NULL, 10, NULL, NULL, NULL, NULL, NULL, 0, NULL, 7.3, NULL, NULL
FROM products p WHERE p.slug = 'slice-mango';

INSERT INTO nutrition_facts (product_id, serving_size, serving_size_grams, energy_kcal_per_serving, energy_kcal_per_100g, total_fat_g_per_serving, total_fat_g_per_100g, saturated_fat_g_per_serving, saturated_fat_g_per_100g, trans_fat_g_per_serving, trans_fat_g_per_100g, carbohydrates_g_per_serving, carbohydrates_g_per_100g, total_sugar_g_per_serving, total_sugar_g_per_100g, added_sugar_g_per_serving, added_sugar_g_per_100g, free_sugar_g_per_serving, free_sugar_g_per_100g, dietary_fibre_g_per_serving, dietary_fibre_g_per_100g, protein_g_per_serving, protein_g_per_100g, sodium_mg_per_serving, sodium_mg_per_100g, salt_g_per_serving, salt_g_per_100g)
SELECT p.id, 'Data unavailable', 100, 63, 63, 0, 0, NULL, NULL, NULL, NULL, 15.8, 15.8, 14.9, 14.9, 13.3, 13.3, NULL, NULL, NULL, NULL, 0, 0, 21.9, 21.9, NULL, NULL
FROM products p WHERE p.slug = 'maaza-mango';

INSERT INTO nutrition_facts (product_id, serving_size, serving_size_grams, energy_kcal_per_serving, energy_kcal_per_100g, total_fat_g_per_serving, total_fat_g_per_100g, saturated_fat_g_per_serving, saturated_fat_g_per_100g, trans_fat_g_per_serving, trans_fat_g_per_100g, carbohydrates_g_per_serving, carbohydrates_g_per_100g, total_sugar_g_per_serving, total_sugar_g_per_100g, added_sugar_g_per_serving, added_sugar_g_per_100g, free_sugar_g_per_serving, free_sugar_g_per_100g, dietary_fibre_g_per_serving, dietary_fibre_g_per_100g, protein_g_per_serving, protein_g_per_100g, sodium_mg_per_serving, sodium_mg_per_100g, salt_g_per_serving, salt_g_per_100g)
SELECT p.id, 'Data unavailable', 100, 52, 52, 0, 0, NULL, NULL, NULL, NULL, 13.1, 13.1, 12.7, 12.7, 11.5, 11.5, NULL, NULL, NULL, NULL, 0, 0, 10, 10, 0.024, 0.024
FROM products p WHERE p.slug = 'minute-maid-pulpy-orange';

INSERT INTO nutrition_facts (product_id, serving_size, serving_size_grams, energy_kcal_per_serving, energy_kcal_per_100g, total_fat_g_per_serving, total_fat_g_per_100g, saturated_fat_g_per_serving, saturated_fat_g_per_100g, trans_fat_g_per_serving, trans_fat_g_per_100g, carbohydrates_g_per_serving, carbohydrates_g_per_100g, total_sugar_g_per_serving, total_sugar_g_per_100g, added_sugar_g_per_serving, added_sugar_g_per_100g, free_sugar_g_per_serving, free_sugar_g_per_100g, dietary_fibre_g_per_serving, dietary_fibre_g_per_100g, protein_g_per_serving, protein_g_per_100g, sodium_mg_per_serving, sodium_mg_per_100g, salt_g_per_serving, salt_g_per_100g)
SELECT p.id, 'Data unavailable', 100, 46, 46, NULL, NULL, NULL, NULL, NULL, NULL, 11.85, 11.85, 11.16, 11.16, 8.4, 8.4, NULL, NULL, 0.69, 0.69, 0.1, 0.1, 1.2, 1.2, NULL, NULL
FROM products p WHERE p.slug = 'b-natural-mixed-fruit';

INSERT INTO nutrition_facts (product_id, serving_size, serving_size_grams, energy_kcal_per_serving, energy_kcal_per_100g, total_fat_g_per_serving, total_fat_g_per_100g, saturated_fat_g_per_serving, saturated_fat_g_per_100g, trans_fat_g_per_serving, trans_fat_g_per_100g, carbohydrates_g_per_serving, carbohydrates_g_per_100g, total_sugar_g_per_serving, total_sugar_g_per_100g, added_sugar_g_per_serving, added_sugar_g_per_100g, free_sugar_g_per_serving, free_sugar_g_per_100g, dietary_fibre_g_per_serving, dietary_fibre_g_per_100g, protein_g_per_serving, protein_g_per_100g, sodium_mg_per_serving, sodium_mg_per_100g, salt_g_per_serving, salt_g_per_100g)
SELECT p.id, 'Data unavailable', 100, 50, 50, 0, 0, 0, 0, NULL, NULL, 12.4, 12.4, 12.4, 12.4, 9.7, 9.7, NULL, NULL, 0, 0, 0.2, 0.2, 8, 8, 0.02, 0.02
FROM products p WHERE p.slug = 'real-fruit-power-mixed-fruit';

INSERT INTO nutrition_facts (product_id, serving_size, serving_size_grams, energy_kcal_per_serving, energy_kcal_per_100g, total_fat_g_per_serving, total_fat_g_per_100g, saturated_fat_g_per_serving, saturated_fat_g_per_100g, trans_fat_g_per_serving, trans_fat_g_per_100g, carbohydrates_g_per_serving, carbohydrates_g_per_100g, total_sugar_g_per_serving, total_sugar_g_per_100g, added_sugar_g_per_serving, added_sugar_g_per_100g, free_sugar_g_per_serving, free_sugar_g_per_100g, dietary_fibre_g_per_serving, dietary_fibre_g_per_100g, protein_g_per_serving, protein_g_per_100g, sodium_mg_per_serving, sodium_mg_per_100g, salt_g_per_serving, salt_g_per_100g)
SELECT p.id, 'Data unavailable', 100, 62, 62, NULL, NULL, 0, 0, 0, 0, NULL, NULL, 14.6, 14.6, 11.4, 11.4, NULL, NULL, NULL, NULL, 0, 0, 2.6, 2.6, NULL, NULL
FROM products p WHERE p.slug = 'paper-boat-aamras';

INSERT INTO nutrition_facts (product_id, serving_size, serving_size_grams, energy_kcal_per_serving, energy_kcal_per_100g, total_fat_g_per_serving, total_fat_g_per_100g, saturated_fat_g_per_serving, saturated_fat_g_per_100g, trans_fat_g_per_serving, trans_fat_g_per_100g, carbohydrates_g_per_serving, carbohydrates_g_per_100g, total_sugar_g_per_serving, total_sugar_g_per_100g, added_sugar_g_per_serving, added_sugar_g_per_100g, free_sugar_g_per_serving, free_sugar_g_per_100g, dietary_fibre_g_per_serving, dietary_fibre_g_per_100g, protein_g_per_serving, protein_g_per_100g, sodium_mg_per_serving, sodium_mg_per_100g, salt_g_per_serving, salt_g_per_100g)
SELECT p.id, '100 ml', 100, 63.2, 63.2, 0, 0, NULL, NULL, NULL, NULL, 15.8, 15.8, 15.6, 15.6, 14.2, 14.2, NULL, NULL, NULL, NULL, 0, 0, 24.2, 24.2, NULL, NULL
FROM products p WHERE p.slug = 'frooti-mango';

INSERT INTO nutrition_facts (product_id, serving_size, serving_size_grams, energy_kcal_per_serving, energy_kcal_per_100g, total_fat_g_per_serving, total_fat_g_per_100g, saturated_fat_g_per_serving, saturated_fat_g_per_100g, trans_fat_g_per_serving, trans_fat_g_per_100g, carbohydrates_g_per_serving, carbohydrates_g_per_100g, total_sugar_g_per_serving, total_sugar_g_per_100g, added_sugar_g_per_serving, added_sugar_g_per_100g, free_sugar_g_per_serving, free_sugar_g_per_100g, dietary_fibre_g_per_serving, dietary_fibre_g_per_100g, protein_g_per_serving, protein_g_per_100g, sodium_mg_per_serving, sodium_mg_per_100g, salt_g_per_serving, salt_g_per_100g)
SELECT p.id, 'Data unavailable', 100, 28, 28, 0, 0, 0, 0, NULL, NULL, 6.9, 6.9, 6.8, 6.8, 6.8, 6.8, NULL, NULL, 0, 0, 0, 0, 24, 24, 0.06, 0.06
FROM products p WHERE p.slug = 'sting-energy';

INSERT INTO nutrition_facts (product_id, serving_size, serving_size_grams, energy_kcal_per_serving, energy_kcal_per_100g, total_fat_g_per_serving, total_fat_g_per_100g, saturated_fat_g_per_serving, saturated_fat_g_per_100g, trans_fat_g_per_serving, trans_fat_g_per_100g, carbohydrates_g_per_serving, carbohydrates_g_per_100g, total_sugar_g_per_serving, total_sugar_g_per_100g, added_sugar_g_per_serving, added_sugar_g_per_100g, free_sugar_g_per_serving, free_sugar_g_per_100g, dietary_fibre_g_per_serving, dietary_fibre_g_per_100g, protein_g_per_serving, protein_g_per_100g, sodium_mg_per_serving, sodium_mg_per_100g, salt_g_per_serving, salt_g_per_100g)
SELECT p.id, '250 ml', 250, NULL, 45, NULL, 0, NULL, NULL, NULL, NULL, NULL, 11, NULL, 11, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, 41, NULL, NULL
FROM products p WHERE p.slug = 'red-bull-energy-drink';

INSERT INTO nutrition_facts (product_id, serving_size, serving_size_grams, energy_kcal_per_serving, energy_kcal_per_100g, total_fat_g_per_serving, total_fat_g_per_100g, saturated_fat_g_per_serving, saturated_fat_g_per_100g, trans_fat_g_per_serving, trans_fat_g_per_100g, carbohydrates_g_per_serving, carbohydrates_g_per_100g, total_sugar_g_per_serving, total_sugar_g_per_100g, added_sugar_g_per_serving, added_sugar_g_per_100g, free_sugar_g_per_serving, free_sugar_g_per_100g, dietary_fibre_g_per_serving, dietary_fibre_g_per_100g, protein_g_per_serving, protein_g_per_100g, sodium_mg_per_serving, sodium_mg_per_100g, salt_g_per_serving, salt_g_per_100g)
SELECT p.id, 'Data unavailable', 100, 48, 48, 0, 0, NULL, NULL, NULL, NULL, 12, 12, 11, 11, NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, 80, 80, NULL, NULL
FROM products p WHERE p.slug = 'monster-energy-original';

INSERT INTO nutrition_facts (product_id, serving_size, serving_size_grams, energy_kcal_per_serving, energy_kcal_per_100g, total_fat_g_per_serving, total_fat_g_per_100g, saturated_fat_g_per_serving, saturated_fat_g_per_100g, trans_fat_g_per_serving, trans_fat_g_per_100g, carbohydrates_g_per_serving, carbohydrates_g_per_100g, total_sugar_g_per_serving, total_sugar_g_per_100g, added_sugar_g_per_serving, added_sugar_g_per_100g, free_sugar_g_per_serving, free_sugar_g_per_100g, dietary_fibre_g_per_serving, dietary_fibre_g_per_100g, protein_g_per_serving, protein_g_per_100g, sodium_mg_per_serving, sodium_mg_per_100g, salt_g_per_serving, salt_g_per_100g)
SELECT p.id, '100 ml', 100, 24, 24, 0, 0, 0, 0, 0, 0, 6, 6, 6, 6, 6, 6, NULL, NULL, NULL, NULL, 0, 0, 48, 48, NULL, NULL
FROM products p WHERE p.slug = 'gatorade-lemon';

INSERT INTO nutrition_facts (product_id, serving_size, serving_size_grams, energy_kcal_per_serving, energy_kcal_per_100g, total_fat_g_per_serving, total_fat_g_per_100g, saturated_fat_g_per_serving, saturated_fat_g_per_100g, trans_fat_g_per_serving, trans_fat_g_per_100g, carbohydrates_g_per_serving, carbohydrates_g_per_100g, total_sugar_g_per_serving, total_sugar_g_per_100g, added_sugar_g_per_serving, added_sugar_g_per_100g, free_sugar_g_per_serving, free_sugar_g_per_100g, dietary_fibre_g_per_serving, dietary_fibre_g_per_100g, protein_g_per_serving, protein_g_per_100g, sodium_mg_per_serving, sodium_mg_per_100g, salt_g_per_serving, salt_g_per_100g)
SELECT p.id, '27 g', 27, NULL, 358, NULL, 2, NULL, 1, NULL, 0, NULL, 77, NULL, 3, NULL, 1.55, NULL, NULL, NULL, 1.55, NULL, 11, NULL, 175, NULL, NULL
FROM products p WHERE p.slug = 'horlicks-classic-malt';

INSERT INTO nutrition_facts (product_id, serving_size, serving_size_grams, energy_kcal_per_serving, energy_kcal_per_100g, total_fat_g_per_serving, total_fat_g_per_100g, saturated_fat_g_per_serving, saturated_fat_g_per_100g, trans_fat_g_per_serving, trans_fat_g_per_100g, carbohydrates_g_per_serving, carbohydrates_g_per_100g, total_sugar_g_per_serving, total_sugar_g_per_100g, added_sugar_g_per_serving, added_sugar_g_per_100g, free_sugar_g_per_serving, free_sugar_g_per_100g, dietary_fibre_g_per_serving, dietary_fibre_g_per_100g, protein_g_per_serving, protein_g_per_100g, sodium_mg_per_serving, sodium_mg_per_100g, salt_g_per_serving, salt_g_per_100g)
SELECT p.id, '33 g', 33, NULL, 419, NULL, 11, NULL, 2.5, NULL, NULL, NULL, 62, NULL, 45.5, NULL, 21.8, NULL, NULL, NULL, NULL, NULL, 18, NULL, 400, NULL, NULL
FROM products p WHERE p.slug = 'complan-royale-chocolate';

INSERT INTO nutrition_facts (product_id, serving_size, serving_size_grams, energy_kcal_per_serving, energy_kcal_per_100g, total_fat_g_per_serving, total_fat_g_per_100g, saturated_fat_g_per_serving, saturated_fat_g_per_100g, trans_fat_g_per_serving, trans_fat_g_per_100g, carbohydrates_g_per_serving, carbohydrates_g_per_100g, total_sugar_g_per_serving, total_sugar_g_per_100g, added_sugar_g_per_serving, added_sugar_g_per_100g, free_sugar_g_per_serving, free_sugar_g_per_100g, dietary_fibre_g_per_serving, dietary_fibre_g_per_100g, protein_g_per_serving, protein_g_per_100g, sodium_mg_per_serving, sodium_mg_per_100g, salt_g_per_serving, salt_g_per_100g)
SELECT p.id, '1 g', 1, NULL, 363, NULL, 0, NULL, NULL, NULL, NULL, NULL, 68.2, NULL, 39.4, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 22.5, NULL, NULL, NULL, NULL
FROM products p WHERE p.slug = 'nescafe-classic';

INSERT INTO nutrition_facts (product_id, serving_size, serving_size_grams, energy_kcal_per_serving, energy_kcal_per_100g, total_fat_g_per_serving, total_fat_g_per_100g, saturated_fat_g_per_serving, saturated_fat_g_per_100g, trans_fat_g_per_serving, trans_fat_g_per_100g, carbohydrates_g_per_serving, carbohydrates_g_per_100g, total_sugar_g_per_serving, total_sugar_g_per_100g, added_sugar_g_per_serving, added_sugar_g_per_100g, free_sugar_g_per_serving, free_sugar_g_per_100g, dietary_fibre_g_per_serving, dietary_fibre_g_per_100g, protein_g_per_serving, protein_g_per_100g, sodium_mg_per_serving, sodium_mg_per_100g, salt_g_per_serving, salt_g_per_100g)
SELECT p.id, 'Data unavailable', 100, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL
FROM products p WHERE p.slug = 'bru-instant';

INSERT INTO nutrition_facts (product_id, serving_size, serving_size_grams, energy_kcal_per_serving, energy_kcal_per_100g, total_fat_g_per_serving, total_fat_g_per_100g, saturated_fat_g_per_serving, saturated_fat_g_per_100g, trans_fat_g_per_serving, trans_fat_g_per_100g, carbohydrates_g_per_serving, carbohydrates_g_per_100g, total_sugar_g_per_serving, total_sugar_g_per_100g, added_sugar_g_per_serving, added_sugar_g_per_100g, free_sugar_g_per_serving, free_sugar_g_per_100g, dietary_fibre_g_per_serving, dietary_fibre_g_per_100g, protein_g_per_serving, protein_g_per_100g, sodium_mg_per_serving, sodium_mg_per_100g, salt_g_per_serving, salt_g_per_100g)
SELECT p.id, 'Data unavailable', 100, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL
FROM products p WHERE p.slug = 'tata-tea-gold';

INSERT INTO nutrition_facts (product_id, serving_size, serving_size_grams, energy_kcal_per_serving, energy_kcal_per_100g, total_fat_g_per_serving, total_fat_g_per_100g, saturated_fat_g_per_serving, saturated_fat_g_per_100g, trans_fat_g_per_serving, trans_fat_g_per_100g, carbohydrates_g_per_serving, carbohydrates_g_per_100g, total_sugar_g_per_serving, total_sugar_g_per_100g, added_sugar_g_per_serving, added_sugar_g_per_100g, free_sugar_g_per_serving, free_sugar_g_per_100g, dietary_fibre_g_per_serving, dietary_fibre_g_per_100g, protein_g_per_serving, protein_g_per_100g, sodium_mg_per_serving, sodium_mg_per_100g, salt_g_per_serving, salt_g_per_100g)
SELECT p.id, 'Data unavailable', 100, 285, 285, 0.1, 0.1, 0, 0, 0, 0, 70.5, 70.5, 68.1, 68.1, 64.8, 64.8, NULL, NULL, 0.7, 0.7, 0.3, 0.3, 51, 51, 0.128, 0.128
FROM products p WHERE p.slug = 'kissan-mixed-fruit-jam';

INSERT INTO nutrition_facts (product_id, serving_size, serving_size_grams, energy_kcal_per_serving, energy_kcal_per_100g, total_fat_g_per_serving, total_fat_g_per_100g, saturated_fat_g_per_serving, saturated_fat_g_per_100g, trans_fat_g_per_serving, trans_fat_g_per_100g, carbohydrates_g_per_serving, carbohydrates_g_per_100g, total_sugar_g_per_serving, total_sugar_g_per_100g, added_sugar_g_per_serving, added_sugar_g_per_100g, free_sugar_g_per_serving, free_sugar_g_per_100g, dietary_fibre_g_per_serving, dietary_fibre_g_per_100g, protein_g_per_serving, protein_g_per_100g, sodium_mg_per_serving, sodium_mg_per_100g, salt_g_per_serving, salt_g_per_100g)
SELECT p.id, 'Data unavailable', 100, 133, 133, 0.4, 0.4, 0, 0, NULL, NULL, 31, 31, NULL, NULL, NULL, NULL, NULL, NULL, 0.6, 0.6, 1.1, 1.1, NULL, NULL, NULL, NULL
FROM products p WHERE p.slug = 'kissan-fresh-tomato-ketchup';

INSERT INTO nutrition_facts (product_id, serving_size, serving_size_grams, energy_kcal_per_serving, energy_kcal_per_100g, total_fat_g_per_serving, total_fat_g_per_100g, saturated_fat_g_per_serving, saturated_fat_g_per_100g, trans_fat_g_per_serving, trans_fat_g_per_100g, carbohydrates_g_per_serving, carbohydrates_g_per_100g, total_sugar_g_per_serving, total_sugar_g_per_100g, added_sugar_g_per_serving, added_sugar_g_per_100g, free_sugar_g_per_serving, free_sugar_g_per_100g, dietary_fibre_g_per_serving, dietary_fibre_g_per_100g, protein_g_per_serving, protein_g_per_100g, sodium_mg_per_serving, sodium_mg_per_100g, salt_g_per_serving, salt_g_per_100g)
SELECT p.id, 'Data unavailable', 100, 138, 138, 0, 0, 0, 0, NULL, NULL, 32.6, 32.6, 28.4, 28.4, NULL, NULL, NULL, NULL, 1.8, 1.8, 1.1, 1.1, 932, 932, 2.33, 2.33
FROM products p WHERE p.slug = 'maggi-rich-tomato-ketchup';

INSERT INTO nutrition_facts (product_id, serving_size, serving_size_grams, energy_kcal_per_serving, energy_kcal_per_100g, total_fat_g_per_serving, total_fat_g_per_100g, saturated_fat_g_per_serving, saturated_fat_g_per_100g, trans_fat_g_per_serving, trans_fat_g_per_100g, carbohydrates_g_per_serving, carbohydrates_g_per_100g, total_sugar_g_per_serving, total_sugar_g_per_100g, added_sugar_g_per_serving, added_sugar_g_per_100g, free_sugar_g_per_serving, free_sugar_g_per_100g, dietary_fibre_g_per_serving, dietary_fibre_g_per_100g, protein_g_per_serving, protein_g_per_100g, sodium_mg_per_serving, sodium_mg_per_100g, salt_g_per_serving, salt_g_per_100g)
SELECT p.id, '30 g', 30, NULL, 639, NULL, 53, NULL, 9.4, NULL, 0, NULL, 15.4, NULL, 4.7, NULL, NULL, NULL, NULL, NULL, 6.8, NULL, 28.6, NULL, 5, NULL, 0.012
FROM products p WHERE p.slug = 'sundrop-peanut-butter-creamy';

INSERT INTO nutrition_facts (product_id, serving_size, serving_size_grams, energy_kcal_per_serving, energy_kcal_per_100g, total_fat_g_per_serving, total_fat_g_per_100g, saturated_fat_g_per_serving, saturated_fat_g_per_100g, trans_fat_g_per_serving, trans_fat_g_per_100g, carbohydrates_g_per_serving, carbohydrates_g_per_100g, total_sugar_g_per_serving, total_sugar_g_per_100g, added_sugar_g_per_serving, added_sugar_g_per_100g, free_sugar_g_per_serving, free_sugar_g_per_100g, dietary_fibre_g_per_serving, dietary_fibre_g_per_100g, protein_g_per_serving, protein_g_per_100g, sodium_mg_per_serving, sodium_mg_per_100g, salt_g_per_serving, salt_g_per_100g)
SELECT p.id, 'Data unavailable', 100, 639, 639, 49, 49, 7, 7, NULL, NULL, 18, 18, 3, 3, NULL, NULL, NULL, NULL, 9, 9, 30, 30, 19, 19, 0.048, 0.048
FROM products p WHERE p.slug = 'pintola-peanut-butter-creamy';

INSERT INTO nutrition_facts (product_id, serving_size, serving_size_grams, energy_kcal_per_serving, energy_kcal_per_100g, total_fat_g_per_serving, total_fat_g_per_100g, saturated_fat_g_per_serving, saturated_fat_g_per_100g, trans_fat_g_per_serving, trans_fat_g_per_100g, carbohydrates_g_per_serving, carbohydrates_g_per_100g, total_sugar_g_per_serving, total_sugar_g_per_100g, added_sugar_g_per_serving, added_sugar_g_per_100g, free_sugar_g_per_serving, free_sugar_g_per_100g, dietary_fibre_g_per_serving, dietary_fibre_g_per_100g, protein_g_per_serving, protein_g_per_100g, sodium_mg_per_serving, sodium_mg_per_100g, salt_g_per_serving, salt_g_per_100g)
SELECT p.id, '15 g', 15, NULL, 539, NULL, 30.9, NULL, 10.6, NULL, 0.1, NULL, 57.5, NULL, 56.3, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6.3, NULL, NULL, NULL, NULL
FROM products p WHERE p.slug = 'nutella-hazelnut-spread';

INSERT INTO nutrition_facts (product_id, serving_size, serving_size_grams, energy_kcal_per_serving, energy_kcal_per_100g, total_fat_g_per_serving, total_fat_g_per_100g, saturated_fat_g_per_serving, saturated_fat_g_per_100g, trans_fat_g_per_serving, trans_fat_g_per_100g, carbohydrates_g_per_serving, carbohydrates_g_per_100g, total_sugar_g_per_serving, total_sugar_g_per_100g, added_sugar_g_per_serving, added_sugar_g_per_100g, free_sugar_g_per_serving, free_sugar_g_per_100g, dietary_fibre_g_per_serving, dietary_fibre_g_per_100g, protein_g_per_serving, protein_g_per_100g, sodium_mg_per_serving, sodium_mg_per_100g, salt_g_per_serving, salt_g_per_100g)
SELECT p.id, '100 g', 100, 369, 369, 1.8, 1.8, NULL, NULL, NULL, NULL, 77.4, 77.4, 5.6, 5.6, NULL, NULL, NULL, NULL, 11.1, 11.1, 10.8, 10.8, NULL, NULL, NULL, NULL
FROM products p WHERE p.slug = 'aashirvaad-shudh-chakki-atta';


-- ============================================
-- Ingredients master + product_ingredients junction
-- "Data unavailable" ingredient strings are skipped (no ingredient rows)
-- ============================================
INSERT INTO ingredients (name, is_demo) VALUES
  ('Sugar', false),
  ('Milk solids (16.2%)', false),
  ('Fractionated vegetable fat', false),
  ('Hydrogenated vegetable fats', false),
  ('Refined Wheat flour (Maida)', false),
  ('Cocoa solids (4.5%)', false),
  ('Emulsifier (Soya lecithin)', false),
  ('Yeast', false),
  ('Raising agent (500(ii))', false),
  ('Artificial (Vanilla) and Nature identical flavouring substances', false),
  ('Iodised salt', false),
  ('Flour treatment agent (516).', false),
  ('Refined Wheat Flour (Maida)', false),
  ('Hydrogenated Vegetable Fats', false),
  ('Fractionated Vegetable Fat', false),
  ('Milk Solids', false),
  ('Cocoa Solids (3.3%)', false),
  ('Emulsifiers (Soya Lecithin & 476)', false),
  ('Raising Agent (500(ii))', false),
  ('Iodised Salt', false),
  ('Flour Treatment Agent (516) and Artificial (Vanilla) Flavouring Substances.', false),
  ('Milk Solids (35%)', false),
  ('Emulsifier (Soya Lecithin)', false),
  ('Nature-Identical Flavouring Substance.', false),
  ('Milk fat', false),
  ('common salt', false),
  ('permitted natural color (Annatto).', false),
  ('Milk.', false),
  ('Toned Milk.', false),
  ('Cheese', false),
  ('Emulsifying Salts (452, 339, 331)', false),
  ('Iodized Salt', false),
  ('Class II Preservatives (200, 234).', false),
  ('Toned Milk & Sugar', false),
  ('Contain Permitted Synthetic Food Colours (E110 & E122) and Added Elaichi Flavour.', false),
  ('Curd made from Pasteurised Toned Milk.', false),
  ('Edible Vegetable Fat', false),
  ('Vanilla Flavouring', false),
  ('Stabilizers & Emulsifiers.', false),
  ('Sugar and Elaichi.', false),
  ('Toned milk (min 3% fat, 8.5% SNF)', false),
  ('Added Vitamin A', false),
  ('Vitamin D2.', false),
  ('Pectin', false),
  ('active lactic cultures (Streptococcus thermophilus, Lactobacillus delbrueckii subsp. bulgaricus).', false),
  ('Carbonated Water', false),
  ('Colour (INS 150d)', false),
  ('Acidity Regulator (INS 338)', false),
  ('Caffeine (10 mg/100 g)', false),
  ('Flavour (Natural Flavouring Substances)', false),
  ('Stabilizer (INS 436).', false),
  ('Carbonated water', false),
  ('colour (150d)', false),
  ('acidity regulators (338, 330)', false),
  ('sweeteners (955, 950)', false),
  ('preservative (211)', false),
  ('caffeine (13 mg/100 g).', false),
  ('Sugar (11.7%)', false),
  ('Acidity Regulators (330, 331)', false),
  ('Preservative (211)', false),
  ('Caffeine', false),
  ('Stabiliser (445).', false),
  ('Sugar (13.1%)', false),
  ('Stabilizers (1450, 455)', false),
  ('Preservative (211).', false),
  ('Caffeine (8.7 mg/100 g)', false),
  ('Natural Flavouring Substances.', false),
  ('Acidity Regulator (338, 331)', false),
  ('Sweeteners (951, 950)', false),
  ('Caffeine & Preservative (211).', false),
  ('sugar', false),
  ('acidity regulator (338)', false),
  ('caffeine. Contains permitted natural colour (150d) and added flavours (natural, nature-identical and artificial flavoring substances (cola flavour)).', false),
  ('CARBONATED WATER', false),
  ('SUGAR', false),
  ('ACIDITY REGULATORS (330, 331(iii))', false),
  ('PRESERVATIVE (211)', false),
  ('FLAVOURS (NATURAL FLAVOURING SUBSTANCES).', false),
  ('Acidity Regulators (330, 331(iii))', false),
  ('Sweeteners (960, 955)', false),
  ('Flavours (Natural Flavouring Substances).', false),
  ('Acidity Regulator (330)', false),
  ('Stabilizers (414, 445) Preservative (211)', false),
  ('Colour (110)', false),
  ('Flavours (Natural & Nature-identical flavoring substances).', false),
  ('Stabilizers (414, 471)', false),
  ('Flavours (Natural, Nature-Identical & artificial (Lemon) flavoring substances).', false),
  ('WATER', false),
  ('CARBONATING AGENT (INS 290)', false),
  ('ACIDITY REGULATORS (INS 296, INS 331, INS 300)', false),
  ('STABILIZER (INS 440)', false),
  ('NATURAL COLOUR (INS 150d)', false),
  ('PRESERVATIVE (INS 211)', false),
  ('ANTIOXIDANT (INS 300).', false),
  ('Water', false),
  ('Concentrated Mango Pulp (5.1%)', false),
  ('Natural and Nature Identical Flavouring Substances', false),
  ('Stabilizers (466, 440)', false),
  ('Sweetener (960A)', false),
  ('Preservative (202)', false),
  ('Steviol Glycoside (Non-caloric sweetener).', false),
  ('MANGO PULP (18.8%, 14% OF TOTAL PULP IS ALPHONSO)', false),
  ('CANE SUGAR', false),
  ('ANTIOXIDANT (VITAMIN C)', false),
  ('PRESERVATIVE (202)', false),
  ('COLOUR (110)', false),
  ('MANGO FLAVOURS (NATURAL, NATURE-IDENTICAL & ARTIFICIAL FLAVOURING SUBSTANCES).', false),
  ('Guava Pulp (8.3%)', false),
  ('Banana Puree (6.8%)', false),
  ('Mango Pulp (3.4%)', false),
  ('Pineapple Pulp (0.8%)', false),
  ('Pomegranate Juice (0.5%)', false),
  ('Polydextrose (Dietary Fiber) (0.45%)', false),
  ('Litchi Pulp (0.3%)', false),
  ('Acidity Regulator (INS 330)', false),
  ('Nature Identical Flavouring Substances', false),
  ('Stabilizers (INS 440, INS 466)', false),
  ('Vitamin C.', false),
  ('Mixed Fruit Juice Concentrates (Apple, Orange, Mango, Apricot, Lime, Guava, Passion Fruit, Pineapple)', false),
  ('Apple Juice Concentrate (1.6%)', false),
  ('Guava Pulp (2.16%)', false),
  ('Mango Pulp (3%)', false),
  ('Banana Puree (1%)', false),
  ('Stabilizer (INS 440)', false),
  ('Antioxidant (INS 300)', false),
  ('Colours (160a(ii) & 160a(iii))', false),
  ('Flavours (Natural and Nature Identical Flavouring Substances)', false),
  ('Vitamins.', false),
  ('Mango Pulp (11.2%)', false),
  ('Acidity Regulators [INS 330, INS 331(iii)]', false),
  ('Stabilizer (INS 466)', false),
  ('Nature-identical Flavouring Substances (Mango)', false),
  ('Antioxidant (INS 300) And Food Colour (INS 110).', false),
  ('Acidity regulators (330, 331)', false),
  ('Sequesterants (452(i), 385)', false),
  ('Taurine', false),
  ('Caffeine (0.03%)', false),
  ('Preservatives (211, 202)', false),
  ('Sweeteners (955, 950)', false),
  ('Inositol', false),
  ('Vitamins Premix', false),
  ('Permitted Synthetic Food Colour (129)', false),
  ('Added Flavour (Natural and Nature Identical Flavouring Substances).', false),
  ('Sucrose', false),
  ('Glucose', false),
  ('Acidulant (Citric Acid)', false),
  ('Carbon Dioxide', false),
  ('Taurine (0.4%)', false),
  ('Acidity Regulators (Sodium Bicarbonate, Magnesium Carbonate)', false),
  ('Flavours (natural and artificial)', false),
  ('Colour (caramel)', false),
  ('Vitamins (Niacin, B6, B2, B12).', false),
  ('Glucose Syrup', false),
  ('Acidity Regulators', false),
  ('Preservatives', false),
  ('Artificial Sweetener', false),
  ('Vitamins', false),
  ('Glucuronolactone', false),
  ('Inositol.', false),
  ('Dextrose', false),
  ('Mineral Salts', false),
  ('Flavour Emulsion (Flavouring Substances, Stabilizer (445), Colour (102)).', false),
  ('Malt (66.7%) [Barley (32%), Wheat Flour (Atta), Wheat, Millet]', false),
  ('Milk Solids (14%)', false),
  ('Wheat Gluten', false),
  ('Minerals', false),
  ('Edible Iodized Salt', false),
  ('Soy Protein Isolate.', false),
  ('Milk Solids (54.7%)', false),
  ('Peanut Oil', false),
  ('Maltodextrin', false),
  ('Natural (Cocoa) And Artificial (Chocolate) Flavouring Substances', false),
  ('Natural Colour (INS150c)', false),
  ('Beet Red (INS162)', false),
  ('L-Carnitine.', false),
  ('100% Coffee Beans.', false),
  ('Instant coffee-chicory mixture: Coffee 70% and Chicory 30%.', false),
  ('MIXED FRUIT PULP BLEND-60% (PAPAYA PULP, PEAR PULP, APPLE JUICE, BANANA PULP, PINEAPPLE JUICE, ORANGE JUICE, MANGO PULP, GRAPE JUICE)', false),
  ('ACIDITY REGULATOR-E330', false),
  ('THICKENER-E440', false),
  ('IODISED SALT', false),
  ('VITAMINS & MINERAL', false),
  ('PRESERVATIVE-E202', false),
  ('NATURAL FLAVOURING SUBSTANCES', false),
  ('FOOD COLOUR-E122.', false),
  ('water', false),
  ('tomato paste (23%)', false),
  ('salt', false),
  ('acidity regulator (acetic acid)', false),
  ('modified starch', false),
  ('onion', false),
  ('thickener (xanthan gum)', false),
  ('garlic', false),
  ('preservative (sodium benzoate)', false),
  ('spices (white pepper, clove extract, spice extract, nutmeg extract, cardamom).', false),
  ('Roasted Peanuts.', false),
  ('Palm Oil', false),
  ('Hazelnuts (13%)', false),
  ('Skimmed Cow Milk Powder (8.7%)', false),
  ('Low Fat Cocoa Powder (7.4%)', false),
  ('Emulsifier (Lecithin - INS 322)', false),
  ('Nature-Identical Flavouring Substance – Vanillin.', false),
  ('Whole Wheat.', false)
ON CONFLICT (name) DO NOTHING;

INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 1 FROM products p, ingredients i WHERE p.slug = 'nestle-kitkat' AND i.name = 'Sugar';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 2 FROM products p, ingredients i WHERE p.slug = 'nestle-kitkat' AND i.name = 'Milk solids (16.2%)';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 3 FROM products p, ingredients i WHERE p.slug = 'nestle-kitkat' AND i.name = 'Fractionated vegetable fat';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 4 FROM products p, ingredients i WHERE p.slug = 'nestle-kitkat' AND i.name = 'Hydrogenated vegetable fats';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 5 FROM products p, ingredients i WHERE p.slug = 'nestle-kitkat' AND i.name = 'Refined Wheat flour (Maida)';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 6 FROM products p, ingredients i WHERE p.slug = 'nestle-kitkat' AND i.name = 'Cocoa solids (4.5%)';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 7 FROM products p, ingredients i WHERE p.slug = 'nestle-kitkat' AND i.name = 'Emulsifier (Soya lecithin)';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 8 FROM products p, ingredients i WHERE p.slug = 'nestle-kitkat' AND i.name = 'Yeast';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 9 FROM products p, ingredients i WHERE p.slug = 'nestle-kitkat' AND i.name = 'Raising agent (500(ii))';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 10 FROM products p, ingredients i WHERE p.slug = 'nestle-kitkat' AND i.name = 'Artificial (Vanilla) and Nature identical flavouring substances';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 11 FROM products p, ingredients i WHERE p.slug = 'nestle-kitkat' AND i.name = 'Iodised salt';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 12 FROM products p, ingredients i WHERE p.slug = 'nestle-kitkat' AND i.name = 'Flour treatment agent (516).';

INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 1 FROM products p, ingredients i WHERE p.slug = 'nestle-munch-bites' AND i.name = 'Sugar';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 2 FROM products p, ingredients i WHERE p.slug = 'nestle-munch-bites' AND i.name = 'Refined Wheat Flour (Maida)';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 3 FROM products p, ingredients i WHERE p.slug = 'nestle-munch-bites' AND i.name = 'Hydrogenated Vegetable Fats';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 4 FROM products p, ingredients i WHERE p.slug = 'nestle-munch-bites' AND i.name = 'Fractionated Vegetable Fat';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 5 FROM products p, ingredients i WHERE p.slug = 'nestle-munch-bites' AND i.name = 'Milk Solids';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 6 FROM products p, ingredients i WHERE p.slug = 'nestle-munch-bites' AND i.name = 'Cocoa Solids (3.3%)';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 7 FROM products p, ingredients i WHERE p.slug = 'nestle-munch-bites' AND i.name = 'Emulsifiers (Soya Lecithin & 476)';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 8 FROM products p, ingredients i WHERE p.slug = 'nestle-munch-bites' AND i.name = 'Raising Agent (500(ii))';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 9 FROM products p, ingredients i WHERE p.slug = 'nestle-munch-bites' AND i.name = 'Yeast';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 10 FROM products p, ingredients i WHERE p.slug = 'nestle-munch-bites' AND i.name = 'Iodised Salt';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 11 FROM products p, ingredients i WHERE p.slug = 'nestle-munch-bites' AND i.name = 'Flour Treatment Agent (516) and Artificial (Vanilla) Flavouring Substances.';

INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 1 FROM products p, ingredients i WHERE p.slug = 'nestle-milkybar' AND i.name = 'Milk Solids (35%)';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 2 FROM products p, ingredients i WHERE p.slug = 'nestle-milkybar' AND i.name = 'Sugar';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 3 FROM products p, ingredients i WHERE p.slug = 'nestle-milkybar' AND i.name = 'Hydrogenated Vegetable Fats';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 4 FROM products p, ingredients i WHERE p.slug = 'nestle-milkybar' AND i.name = 'Fractionated Vegetable Fat';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 5 FROM products p, ingredients i WHERE p.slug = 'nestle-milkybar' AND i.name = 'Emulsifier (Soya Lecithin)';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 6 FROM products p, ingredients i WHERE p.slug = 'nestle-milkybar' AND i.name = 'Nature-Identical Flavouring Substance.';

INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 1 FROM products p, ingredients i WHERE p.slug = 'amul-pasteurised-butter' AND i.name = 'Milk fat';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 2 FROM products p, ingredients i WHERE p.slug = 'amul-pasteurised-butter' AND i.name = 'common salt';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 3 FROM products p, ingredients i WHERE p.slug = 'amul-pasteurised-butter' AND i.name = 'permitted natural color (Annatto).';

INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 1 FROM products p, ingredients i WHERE p.slug = 'amul-gold-full-cream-milk' AND i.name = 'Milk.';

INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 1 FROM products p, ingredients i WHERE p.slug = 'amul-taaza-toned-milk' AND i.name = 'Toned Milk.';

INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 1 FROM products p, ingredients i WHERE p.slug = 'amul-cheese-slices' AND i.name = 'Cheese';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 2 FROM products p, ingredients i WHERE p.slug = 'amul-cheese-slices' AND i.name = 'Emulsifying Salts (452, 339, 331)';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 3 FROM products p, ingredients i WHERE p.slug = 'amul-cheese-slices' AND i.name = 'Iodized Salt';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 4 FROM products p, ingredients i WHERE p.slug = 'amul-cheese-slices' AND i.name = 'Class II Preservatives (200, 234).';

INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 1 FROM products p, ingredients i WHERE p.slug = 'amul-kool-elaichi' AND i.name = 'Toned Milk & Sugar';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 2 FROM products p, ingredients i WHERE p.slug = 'amul-kool-elaichi' AND i.name = 'Contain Permitted Synthetic Food Colours (E110 & E122) and Added Elaichi Flavour.';

INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 1 FROM products p, ingredients i WHERE p.slug = 'amul-masti-dahi' AND i.name = 'Curd made from Pasteurised Toned Milk.';

INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 1 FROM products p, ingredients i WHERE p.slug = 'amul-vanilla-magic-ice-cream' AND i.name = 'Milk Solids';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 2 FROM products p, ingredients i WHERE p.slug = 'amul-vanilla-magic-ice-cream' AND i.name = 'Sugar';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 3 FROM products p, ingredients i WHERE p.slug = 'amul-vanilla-magic-ice-cream' AND i.name = 'Edible Vegetable Fat';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 4 FROM products p, ingredients i WHERE p.slug = 'amul-vanilla-magic-ice-cream' AND i.name = 'Vanilla Flavouring';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 5 FROM products p, ingredients i WHERE p.slug = 'amul-vanilla-magic-ice-cream' AND i.name = 'Stabilizers & Emulsifiers.';

INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 1 FROM products p, ingredients i WHERE p.slug = 'amul-elaichi-shrikhand' AND i.name = 'Milk Solids';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 2 FROM products p, ingredients i WHERE p.slug = 'amul-elaichi-shrikhand' AND i.name = 'Sugar and Elaichi.';

INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 1 FROM products p, ingredients i WHERE p.slug = 'mother-dairy-toned-milk' AND i.name = 'Toned milk (min 3% fat, 8.5% SNF)';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 2 FROM products p, ingredients i WHERE p.slug = 'mother-dairy-toned-milk' AND i.name = 'Added Vitamin A';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 3 FROM products p, ingredients i WHERE p.slug = 'mother-dairy-toned-milk' AND i.name = 'Vitamin D2.';

INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 1 FROM products p, ingredients i WHERE p.slug = 'epigamia-greek-yogurt-natural' AND i.name = 'Pectin';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 2 FROM products p, ingredients i WHERE p.slug = 'epigamia-greek-yogurt-natural' AND i.name = 'active lactic cultures (Streptococcus thermophilus, Lactobacillus delbrueckii subsp. bulgaricus).';

INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 1 FROM products p, ingredients i WHERE p.slug = 'pepsi-soft-drink' AND i.name = 'Carbonated Water';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 2 FROM products p, ingredients i WHERE p.slug = 'pepsi-soft-drink' AND i.name = 'Sugar';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 3 FROM products p, ingredients i WHERE p.slug = 'pepsi-soft-drink' AND i.name = 'Colour (INS 150d)';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 4 FROM products p, ingredients i WHERE p.slug = 'pepsi-soft-drink' AND i.name = 'Acidity Regulator (INS 338)';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 5 FROM products p, ingredients i WHERE p.slug = 'pepsi-soft-drink' AND i.name = 'Caffeine (10 mg/100 g)';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 6 FROM products p, ingredients i WHERE p.slug = 'pepsi-soft-drink' AND i.name = 'Flavour (Natural Flavouring Substances)';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 7 FROM products p, ingredients i WHERE p.slug = 'pepsi-soft-drink' AND i.name = 'Stabilizer (INS 436).';

INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 1 FROM products p, ingredients i WHERE p.slug = 'pepsi-black' AND i.name = 'Carbonated water';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 2 FROM products p, ingredients i WHERE p.slug = 'pepsi-black' AND i.name = 'colour (150d)';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 3 FROM products p, ingredients i WHERE p.slug = 'pepsi-black' AND i.name = 'acidity regulators (338, 330)';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 4 FROM products p, ingredients i WHERE p.slug = 'pepsi-black' AND i.name = 'sweeteners (955, 950)';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 5 FROM products p, ingredients i WHERE p.slug = 'pepsi-black' AND i.name = 'preservative (211)';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 6 FROM products p, ingredients i WHERE p.slug = 'pepsi-black' AND i.name = 'caffeine (13 mg/100 g).';

INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 1 FROM products p, ingredients i WHERE p.slug = 'mountain-dew' AND i.name = 'Carbonated Water';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 2 FROM products p, ingredients i WHERE p.slug = 'mountain-dew' AND i.name = 'Sugar (11.7%)';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 3 FROM products p, ingredients i WHERE p.slug = 'mountain-dew' AND i.name = 'Acidity Regulators (330, 331)';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 4 FROM products p, ingredients i WHERE p.slug = 'mountain-dew' AND i.name = 'Preservative (211)';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 5 FROM products p, ingredients i WHERE p.slug = 'mountain-dew' AND i.name = 'Caffeine';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 6 FROM products p, ingredients i WHERE p.slug = 'mountain-dew' AND i.name = 'Stabiliser (445).';

INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 1 FROM products p, ingredients i WHERE p.slug = 'mirinda-orange' AND i.name = 'Carbonated water';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 2 FROM products p, ingredients i WHERE p.slug = 'mirinda-orange' AND i.name = 'Sugar (13.1%)';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 3 FROM products p, ingredients i WHERE p.slug = 'mirinda-orange' AND i.name = 'Acidity Regulators (330, 331)';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 4 FROM products p, ingredients i WHERE p.slug = 'mirinda-orange' AND i.name = 'Stabilizers (1450, 455)';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 5 FROM products p, ingredients i WHERE p.slug = 'mirinda-orange' AND i.name = 'Preservative (211).';

INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 1 FROM products p, ingredients i WHERE p.slug = 'coca-cola-original' AND i.name = 'Carbonated Water';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 2 FROM products p, ingredients i WHERE p.slug = 'coca-cola-original' AND i.name = 'Sugar';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 3 FROM products p, ingredients i WHERE p.slug = 'coca-cola-original' AND i.name = 'Acidity Regulator (INS 338)';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 4 FROM products p, ingredients i WHERE p.slug = 'coca-cola-original' AND i.name = 'Caffeine (8.7 mg/100 g)';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 5 FROM products p, ingredients i WHERE p.slug = 'coca-cola-original' AND i.name = 'Colour (INS 150d)';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 6 FROM products p, ingredients i WHERE p.slug = 'coca-cola-original' AND i.name = 'Natural Flavouring Substances.';

INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 1 FROM products p, ingredients i WHERE p.slug = 'coca-cola-zero-sugar' AND i.name = 'Carbonated Water';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 2 FROM products p, ingredients i WHERE p.slug = 'coca-cola-zero-sugar' AND i.name = 'Acidity Regulator (338, 331)';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 3 FROM products p, ingredients i WHERE p.slug = 'coca-cola-zero-sugar' AND i.name = 'Sweeteners (951, 950)';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 4 FROM products p, ingredients i WHERE p.slug = 'coca-cola-zero-sugar' AND i.name = 'Caffeine & Preservative (211).';

INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 1 FROM products p, ingredients i WHERE p.slug = 'thums-up' AND i.name = 'Carbonated Water';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 2 FROM products p, ingredients i WHERE p.slug = 'thums-up' AND i.name = 'sugar';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 3 FROM products p, ingredients i WHERE p.slug = 'thums-up' AND i.name = 'acidity regulator (338)';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 4 FROM products p, ingredients i WHERE p.slug = 'thums-up' AND i.name = 'caffeine. Contains permitted natural colour (150d) and added flavours (natural, nature-identical and artificial flavoring substances (cola flavour)).';

INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 1 FROM products p, ingredients i WHERE p.slug = 'sprite-india' AND i.name = 'CARBONATED WATER';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 2 FROM products p, ingredients i WHERE p.slug = 'sprite-india' AND i.name = 'SUGAR';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 3 FROM products p, ingredients i WHERE p.slug = 'sprite-india' AND i.name = 'ACIDITY REGULATORS (330, 331(iii))';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 4 FROM products p, ingredients i WHERE p.slug = 'sprite-india' AND i.name = 'PRESERVATIVE (211)';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 5 FROM products p, ingredients i WHERE p.slug = 'sprite-india' AND i.name = 'FLAVOURS (NATURAL FLAVOURING SUBSTANCES).';

INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 1 FROM products p, ingredients i WHERE p.slug = 'sprite-zero-sugar' AND i.name = 'Carbonated Water';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 2 FROM products p, ingredients i WHERE p.slug = 'sprite-zero-sugar' AND i.name = 'Acidity Regulators (330, 331(iii))';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 3 FROM products p, ingredients i WHERE p.slug = 'sprite-zero-sugar' AND i.name = 'Preservative (211)';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 4 FROM products p, ingredients i WHERE p.slug = 'sprite-zero-sugar' AND i.name = 'Sweeteners (960, 955)';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 5 FROM products p, ingredients i WHERE p.slug = 'sprite-zero-sugar' AND i.name = 'Flavours (Natural Flavouring Substances).';

INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 1 FROM products p, ingredients i WHERE p.slug = 'fanta-orange' AND i.name = 'Carbonated water';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 2 FROM products p, ingredients i WHERE p.slug = 'fanta-orange' AND i.name = 'Sugar';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 3 FROM products p, ingredients i WHERE p.slug = 'fanta-orange' AND i.name = 'Acidity Regulator (330)';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 4 FROM products p, ingredients i WHERE p.slug = 'fanta-orange' AND i.name = 'Stabilizers (414, 445) Preservative (211)';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 5 FROM products p, ingredients i WHERE p.slug = 'fanta-orange' AND i.name = 'Colour (110)';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 6 FROM products p, ingredients i WHERE p.slug = 'fanta-orange' AND i.name = 'Flavours (Natural & Nature-identical flavoring substances).';

INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 1 FROM products p, ingredients i WHERE p.slug = 'limca' AND i.name = 'Carbonated Water';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 2 FROM products p, ingredients i WHERE p.slug = 'limca' AND i.name = 'Sugar';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 3 FROM products p, ingredients i WHERE p.slug = 'limca' AND i.name = 'Acidity Regulators (330, 331(iii))';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 4 FROM products p, ingredients i WHERE p.slug = 'limca' AND i.name = 'Stabilizers (414, 471)';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 5 FROM products p, ingredients i WHERE p.slug = 'limca' AND i.name = 'Preservative (211)';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 6 FROM products p, ingredients i WHERE p.slug = 'limca' AND i.name = 'Flavours (Natural, Nature-Identical & artificial (Lemon) flavoring substances).';

INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 1 FROM products p, ingredients i WHERE p.slug = 'appy-fizz' AND i.name = 'WATER';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 2 FROM products p, ingredients i WHERE p.slug = 'appy-fizz' AND i.name = 'SUGAR';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 3 FROM products p, ingredients i WHERE p.slug = 'appy-fizz' AND i.name = 'CARBONATING AGENT (INS 290)';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 4 FROM products p, ingredients i WHERE p.slug = 'appy-fizz' AND i.name = 'ACIDITY REGULATORS (INS 296, INS 331, INS 300)';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 5 FROM products p, ingredients i WHERE p.slug = 'appy-fizz' AND i.name = 'STABILIZER (INS 440)';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 6 FROM products p, ingredients i WHERE p.slug = 'appy-fizz' AND i.name = 'NATURAL COLOUR (INS 150d)';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 7 FROM products p, ingredients i WHERE p.slug = 'appy-fizz' AND i.name = 'PRESERVATIVE (INS 211)';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 8 FROM products p, ingredients i WHERE p.slug = 'appy-fizz' AND i.name = 'ANTIOXIDANT (INS 300).';

INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 1 FROM products p, ingredients i WHERE p.slug = 'slice-mango' AND i.name = 'Water';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 2 FROM products p, ingredients i WHERE p.slug = 'slice-mango' AND i.name = 'Sugar';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 3 FROM products p, ingredients i WHERE p.slug = 'slice-mango' AND i.name = 'Concentrated Mango Pulp (5.1%)';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 4 FROM products p, ingredients i WHERE p.slug = 'slice-mango' AND i.name = 'Acidity Regulator (330)';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 5 FROM products p, ingredients i WHERE p.slug = 'slice-mango' AND i.name = 'Natural and Nature Identical Flavouring Substances';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 6 FROM products p, ingredients i WHERE p.slug = 'slice-mango' AND i.name = 'Stabilizers (466, 440)';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 7 FROM products p, ingredients i WHERE p.slug = 'slice-mango' AND i.name = 'Sweetener (960A)';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 8 FROM products p, ingredients i WHERE p.slug = 'slice-mango' AND i.name = 'Preservative (202)';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 9 FROM products p, ingredients i WHERE p.slug = 'slice-mango' AND i.name = 'Colour (110)';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 10 FROM products p, ingredients i WHERE p.slug = 'slice-mango' AND i.name = 'Steviol Glycoside (Non-caloric sweetener).';

INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 1 FROM products p, ingredients i WHERE p.slug = 'maaza-mango' AND i.name = 'WATER';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 2 FROM products p, ingredients i WHERE p.slug = 'maaza-mango' AND i.name = 'MANGO PULP (18.8%, 14% OF TOTAL PULP IS ALPHONSO)';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 3 FROM products p, ingredients i WHERE p.slug = 'maaza-mango' AND i.name = 'CANE SUGAR';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 4 FROM products p, ingredients i WHERE p.slug = 'maaza-mango' AND i.name = 'ACIDITY REGULATORS (330, 331(iii))';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 5 FROM products p, ingredients i WHERE p.slug = 'maaza-mango' AND i.name = 'ANTIOXIDANT (VITAMIN C)';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 6 FROM products p, ingredients i WHERE p.slug = 'maaza-mango' AND i.name = 'PRESERVATIVE (202)';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 7 FROM products p, ingredients i WHERE p.slug = 'maaza-mango' AND i.name = 'COLOUR (110)';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 8 FROM products p, ingredients i WHERE p.slug = 'maaza-mango' AND i.name = 'MANGO FLAVOURS (NATURAL, NATURE-IDENTICAL & ARTIFICIAL FLAVOURING SUBSTANCES).';

INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 1 FROM products p, ingredients i WHERE p.slug = 'b-natural-mixed-fruit' AND i.name = 'Water';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 2 FROM products p, ingredients i WHERE p.slug = 'b-natural-mixed-fruit' AND i.name = 'Sugar';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 3 FROM products p, ingredients i WHERE p.slug = 'b-natural-mixed-fruit' AND i.name = 'Guava Pulp (8.3%)';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 4 FROM products p, ingredients i WHERE p.slug = 'b-natural-mixed-fruit' AND i.name = 'Banana Puree (6.8%)';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 5 FROM products p, ingredients i WHERE p.slug = 'b-natural-mixed-fruit' AND i.name = 'Mango Pulp (3.4%)';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 6 FROM products p, ingredients i WHERE p.slug = 'b-natural-mixed-fruit' AND i.name = 'Pineapple Pulp (0.8%)';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 7 FROM products p, ingredients i WHERE p.slug = 'b-natural-mixed-fruit' AND i.name = 'Pomegranate Juice (0.5%)';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 8 FROM products p, ingredients i WHERE p.slug = 'b-natural-mixed-fruit' AND i.name = 'Polydextrose (Dietary Fiber) (0.45%)';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 9 FROM products p, ingredients i WHERE p.slug = 'b-natural-mixed-fruit' AND i.name = 'Litchi Pulp (0.3%)';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 10 FROM products p, ingredients i WHERE p.slug = 'b-natural-mixed-fruit' AND i.name = 'Acidity Regulator (INS 330)';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 11 FROM products p, ingredients i WHERE p.slug = 'b-natural-mixed-fruit' AND i.name = 'Nature Identical Flavouring Substances';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 12 FROM products p, ingredients i WHERE p.slug = 'b-natural-mixed-fruit' AND i.name = 'Stabilizers (INS 440, INS 466)';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 13 FROM products p, ingredients i WHERE p.slug = 'b-natural-mixed-fruit' AND i.name = 'Vitamin C.';

INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 1 FROM products p, ingredients i WHERE p.slug = 'real-fruit-power-mixed-fruit' AND i.name = 'Water';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 2 FROM products p, ingredients i WHERE p.slug = 'real-fruit-power-mixed-fruit' AND i.name = 'Sugar';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 3 FROM products p, ingredients i WHERE p.slug = 'real-fruit-power-mixed-fruit' AND i.name = 'Mixed Fruit Juice Concentrates (Apple, Orange, Mango, Apricot, Lime, Guava, Passion Fruit, Pineapple)';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 4 FROM products p, ingredients i WHERE p.slug = 'real-fruit-power-mixed-fruit' AND i.name = 'Apple Juice Concentrate (1.6%)';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 5 FROM products p, ingredients i WHERE p.slug = 'real-fruit-power-mixed-fruit' AND i.name = 'Guava Pulp (2.16%)';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 6 FROM products p, ingredients i WHERE p.slug = 'real-fruit-power-mixed-fruit' AND i.name = 'Mango Pulp (3%)';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 7 FROM products p, ingredients i WHERE p.slug = 'real-fruit-power-mixed-fruit' AND i.name = 'Banana Puree (1%)';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 8 FROM products p, ingredients i WHERE p.slug = 'real-fruit-power-mixed-fruit' AND i.name = 'Acidity Regulator (INS 330)';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 9 FROM products p, ingredients i WHERE p.slug = 'real-fruit-power-mixed-fruit' AND i.name = 'Stabilizer (INS 440)';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 10 FROM products p, ingredients i WHERE p.slug = 'real-fruit-power-mixed-fruit' AND i.name = 'Antioxidant (INS 300)';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 11 FROM products p, ingredients i WHERE p.slug = 'real-fruit-power-mixed-fruit' AND i.name = 'Colours (160a(ii) & 160a(iii))';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 12 FROM products p, ingredients i WHERE p.slug = 'real-fruit-power-mixed-fruit' AND i.name = 'Flavours (Natural and Nature Identical Flavouring Substances)';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 13 FROM products p, ingredients i WHERE p.slug = 'real-fruit-power-mixed-fruit' AND i.name = 'Vitamins.';

INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 1 FROM products p, ingredients i WHERE p.slug = 'frooti-mango' AND i.name = 'Water';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 2 FROM products p, ingredients i WHERE p.slug = 'frooti-mango' AND i.name = 'Sugar';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 3 FROM products p, ingredients i WHERE p.slug = 'frooti-mango' AND i.name = 'Mango Pulp (11.2%)';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 4 FROM products p, ingredients i WHERE p.slug = 'frooti-mango' AND i.name = 'Acidity Regulators [INS 330, INS 331(iii)]';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 5 FROM products p, ingredients i WHERE p.slug = 'frooti-mango' AND i.name = 'Stabilizer (INS 466)';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 6 FROM products p, ingredients i WHERE p.slug = 'frooti-mango' AND i.name = 'Nature-identical Flavouring Substances (Mango)';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 7 FROM products p, ingredients i WHERE p.slug = 'frooti-mango' AND i.name = 'Antioxidant (INS 300) And Food Colour (INS 110).';

INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 1 FROM products p, ingredients i WHERE p.slug = 'sting-energy' AND i.name = 'Carbonated Water';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 2 FROM products p, ingredients i WHERE p.slug = 'sting-energy' AND i.name = 'Sugar';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 3 FROM products p, ingredients i WHERE p.slug = 'sting-energy' AND i.name = 'Acidity regulators (330, 331)';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 4 FROM products p, ingredients i WHERE p.slug = 'sting-energy' AND i.name = 'Sequesterants (452(i), 385)';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 5 FROM products p, ingredients i WHERE p.slug = 'sting-energy' AND i.name = 'Taurine';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 6 FROM products p, ingredients i WHERE p.slug = 'sting-energy' AND i.name = 'Caffeine (0.03%)';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 7 FROM products p, ingredients i WHERE p.slug = 'sting-energy' AND i.name = 'Preservatives (211, 202)';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 8 FROM products p, ingredients i WHERE p.slug = 'sting-energy' AND i.name = 'Sweeteners (955, 950)';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 9 FROM products p, ingredients i WHERE p.slug = 'sting-energy' AND i.name = 'Inositol';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 10 FROM products p, ingredients i WHERE p.slug = 'sting-energy' AND i.name = 'Vitamins Premix';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 11 FROM products p, ingredients i WHERE p.slug = 'sting-energy' AND i.name = 'Permitted Synthetic Food Colour (129)';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 12 FROM products p, ingredients i WHERE p.slug = 'sting-energy' AND i.name = 'Added Flavour (Natural and Nature Identical Flavouring Substances).';

INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 1 FROM products p, ingredients i WHERE p.slug = 'red-bull-energy-drink' AND i.name = 'Water';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 2 FROM products p, ingredients i WHERE p.slug = 'red-bull-energy-drink' AND i.name = 'Sucrose';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 3 FROM products p, ingredients i WHERE p.slug = 'red-bull-energy-drink' AND i.name = 'Glucose';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 4 FROM products p, ingredients i WHERE p.slug = 'red-bull-energy-drink' AND i.name = 'Acidulant (Citric Acid)';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 5 FROM products p, ingredients i WHERE p.slug = 'red-bull-energy-drink' AND i.name = 'Carbon Dioxide';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 6 FROM products p, ingredients i WHERE p.slug = 'red-bull-energy-drink' AND i.name = 'Taurine (0.4%)';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 7 FROM products p, ingredients i WHERE p.slug = 'red-bull-energy-drink' AND i.name = 'Acidity Regulators (Sodium Bicarbonate, Magnesium Carbonate)';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 8 FROM products p, ingredients i WHERE p.slug = 'red-bull-energy-drink' AND i.name = 'Flavours (natural and artificial)';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 9 FROM products p, ingredients i WHERE p.slug = 'red-bull-energy-drink' AND i.name = 'Colour (caramel)';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 10 FROM products p, ingredients i WHERE p.slug = 'red-bull-energy-drink' AND i.name = 'Caffeine (0.03%)';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 11 FROM products p, ingredients i WHERE p.slug = 'red-bull-energy-drink' AND i.name = 'Vitamins (Niacin, B6, B2, B12).';

INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 1 FROM products p, ingredients i WHERE p.slug = 'monster-energy-original' AND i.name = 'Carbonated Water';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 2 FROM products p, ingredients i WHERE p.slug = 'monster-energy-original' AND i.name = 'Sucrose';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 3 FROM products p, ingredients i WHERE p.slug = 'monster-energy-original' AND i.name = 'Glucose Syrup';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 4 FROM products p, ingredients i WHERE p.slug = 'monster-energy-original' AND i.name = 'Acidity Regulators';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 5 FROM products p, ingredients i WHERE p.slug = 'monster-energy-original' AND i.name = 'Taurine';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 6 FROM products p, ingredients i WHERE p.slug = 'monster-energy-original' AND i.name = 'Preservatives';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 7 FROM products p, ingredients i WHERE p.slug = 'monster-energy-original' AND i.name = 'Caffeine';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 8 FROM products p, ingredients i WHERE p.slug = 'monster-energy-original' AND i.name = 'Artificial Sweetener';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 9 FROM products p, ingredients i WHERE p.slug = 'monster-energy-original' AND i.name = 'Vitamins';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 10 FROM products p, ingredients i WHERE p.slug = 'monster-energy-original' AND i.name = 'Glucuronolactone';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 11 FROM products p, ingredients i WHERE p.slug = 'monster-energy-original' AND i.name = 'Inositol.';

INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 1 FROM products p, ingredients i WHERE p.slug = 'gatorade-lemon' AND i.name = 'Water';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 2 FROM products p, ingredients i WHERE p.slug = 'gatorade-lemon' AND i.name = 'Sugar';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 3 FROM products p, ingredients i WHERE p.slug = 'gatorade-lemon' AND i.name = 'Dextrose';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 4 FROM products p, ingredients i WHERE p.slug = 'gatorade-lemon' AND i.name = 'Acidity Regulator (330)';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 5 FROM products p, ingredients i WHERE p.slug = 'gatorade-lemon' AND i.name = 'Mineral Salts';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 6 FROM products p, ingredients i WHERE p.slug = 'gatorade-lemon' AND i.name = 'Flavour Emulsion (Flavouring Substances, Stabilizer (445), Colour (102)).';

INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 1 FROM products p, ingredients i WHERE p.slug = 'horlicks-classic-malt' AND i.name = 'Malt (66.7%) [Barley (32%), Wheat Flour (Atta), Wheat, Millet]';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 2 FROM products p, ingredients i WHERE p.slug = 'horlicks-classic-malt' AND i.name = 'Milk Solids (14%)';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 3 FROM products p, ingredients i WHERE p.slug = 'horlicks-classic-malt' AND i.name = 'Sugar';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 4 FROM products p, ingredients i WHERE p.slug = 'horlicks-classic-malt' AND i.name = 'Wheat Gluten';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 5 FROM products p, ingredients i WHERE p.slug = 'horlicks-classic-malt' AND i.name = 'Minerals';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 6 FROM products p, ingredients i WHERE p.slug = 'horlicks-classic-malt' AND i.name = 'Edible Iodized Salt';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 7 FROM products p, ingredients i WHERE p.slug = 'horlicks-classic-malt' AND i.name = 'Soy Protein Isolate.';

INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 1 FROM products p, ingredients i WHERE p.slug = 'complan-royale-chocolate' AND i.name = 'Milk Solids (54.7%)';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 2 FROM products p, ingredients i WHERE p.slug = 'complan-royale-chocolate' AND i.name = 'Sugar';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 3 FROM products p, ingredients i WHERE p.slug = 'complan-royale-chocolate' AND i.name = 'Peanut Oil';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 4 FROM products p, ingredients i WHERE p.slug = 'complan-royale-chocolate' AND i.name = 'Maltodextrin';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 5 FROM products p, ingredients i WHERE p.slug = 'complan-royale-chocolate' AND i.name = 'Natural (Cocoa) And Artificial (Chocolate) Flavouring Substances';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 6 FROM products p, ingredients i WHERE p.slug = 'complan-royale-chocolate' AND i.name = 'Natural Colour (INS150c)';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 7 FROM products p, ingredients i WHERE p.slug = 'complan-royale-chocolate' AND i.name = 'Minerals';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 8 FROM products p, ingredients i WHERE p.slug = 'complan-royale-chocolate' AND i.name = 'Beet Red (INS162)';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 9 FROM products p, ingredients i WHERE p.slug = 'complan-royale-chocolate' AND i.name = 'Vitamins';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 10 FROM products p, ingredients i WHERE p.slug = 'complan-royale-chocolate' AND i.name = 'Inositol';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 11 FROM products p, ingredients i WHERE p.slug = 'complan-royale-chocolate' AND i.name = 'Taurine';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 12 FROM products p, ingredients i WHERE p.slug = 'complan-royale-chocolate' AND i.name = 'L-Carnitine.';

INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 1 FROM products p, ingredients i WHERE p.slug = 'nescafe-classic' AND i.name = '100% Coffee Beans.';

INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 1 FROM products p, ingredients i WHERE p.slug = 'bru-instant' AND i.name = 'Instant coffee-chicory mixture: Coffee 70% and Chicory 30%.';

INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 1 FROM products p, ingredients i WHERE p.slug = 'kissan-mixed-fruit-jam' AND i.name = 'SUGAR';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 2 FROM products p, ingredients i WHERE p.slug = 'kissan-mixed-fruit-jam' AND i.name = 'MIXED FRUIT PULP BLEND-60% (PAPAYA PULP, PEAR PULP, APPLE JUICE, BANANA PULP, PINEAPPLE JUICE, ORANGE JUICE, MANGO PULP, GRAPE JUICE)';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 3 FROM products p, ingredients i WHERE p.slug = 'kissan-mixed-fruit-jam' AND i.name = 'ACIDITY REGULATOR-E330';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 4 FROM products p, ingredients i WHERE p.slug = 'kissan-mixed-fruit-jam' AND i.name = 'THICKENER-E440';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 5 FROM products p, ingredients i WHERE p.slug = 'kissan-mixed-fruit-jam' AND i.name = 'IODISED SALT';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 6 FROM products p, ingredients i WHERE p.slug = 'kissan-mixed-fruit-jam' AND i.name = 'VITAMINS & MINERAL';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 7 FROM products p, ingredients i WHERE p.slug = 'kissan-mixed-fruit-jam' AND i.name = 'PRESERVATIVE-E202';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 8 FROM products p, ingredients i WHERE p.slug = 'kissan-mixed-fruit-jam' AND i.name = 'NATURAL FLAVOURING SUBSTANCES';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 9 FROM products p, ingredients i WHERE p.slug = 'kissan-mixed-fruit-jam' AND i.name = 'FOOD COLOUR-E122.';

INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 1 FROM products p, ingredients i WHERE p.slug = 'maggi-rich-tomato-ketchup' AND i.name = 'water';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 2 FROM products p, ingredients i WHERE p.slug = 'maggi-rich-tomato-ketchup' AND i.name = 'sugar';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 3 FROM products p, ingredients i WHERE p.slug = 'maggi-rich-tomato-ketchup' AND i.name = 'tomato paste (23%)';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 4 FROM products p, ingredients i WHERE p.slug = 'maggi-rich-tomato-ketchup' AND i.name = 'salt';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 5 FROM products p, ingredients i WHERE p.slug = 'maggi-rich-tomato-ketchup' AND i.name = 'acidity regulator (acetic acid)';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 6 FROM products p, ingredients i WHERE p.slug = 'maggi-rich-tomato-ketchup' AND i.name = 'modified starch';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 7 FROM products p, ingredients i WHERE p.slug = 'maggi-rich-tomato-ketchup' AND i.name = 'onion';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 8 FROM products p, ingredients i WHERE p.slug = 'maggi-rich-tomato-ketchup' AND i.name = 'thickener (xanthan gum)';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 9 FROM products p, ingredients i WHERE p.slug = 'maggi-rich-tomato-ketchup' AND i.name = 'garlic';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 10 FROM products p, ingredients i WHERE p.slug = 'maggi-rich-tomato-ketchup' AND i.name = 'preservative (sodium benzoate)';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 11 FROM products p, ingredients i WHERE p.slug = 'maggi-rich-tomato-ketchup' AND i.name = 'spices (white pepper, clove extract, spice extract, nutmeg extract, cardamom).';

INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 1 FROM products p, ingredients i WHERE p.slug = 'sundrop-peanut-butter-creamy' AND i.name = 'Roasted Peanuts.';

INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 1 FROM products p, ingredients i WHERE p.slug = 'nutella-hazelnut-spread' AND i.name = 'Sugar';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 2 FROM products p, ingredients i WHERE p.slug = 'nutella-hazelnut-spread' AND i.name = 'Palm Oil';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 3 FROM products p, ingredients i WHERE p.slug = 'nutella-hazelnut-spread' AND i.name = 'Hazelnuts (13%)';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 4 FROM products p, ingredients i WHERE p.slug = 'nutella-hazelnut-spread' AND i.name = 'Skimmed Cow Milk Powder (8.7%)';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 5 FROM products p, ingredients i WHERE p.slug = 'nutella-hazelnut-spread' AND i.name = 'Low Fat Cocoa Powder (7.4%)';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 6 FROM products p, ingredients i WHERE p.slug = 'nutella-hazelnut-spread' AND i.name = 'Emulsifier (Lecithin - INS 322)';
INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 7 FROM products p, ingredients i WHERE p.slug = 'nutella-hazelnut-spread' AND i.name = 'Nature-Identical Flavouring Substance – Vanillin.';

INSERT INTO product_ingredients (product_id, ingredient_id, position)
SELECT p.id, i.id, 1 FROM products p, ingredients i WHERE p.slug = 'aashirvaad-shudh-chakki-atta' AND i.name = 'Whole Wheat.';


-- ============================================
-- Allergens master + product_allergens junction
-- "Data unavailable" allergen entries are skipped
-- ============================================
INSERT INTO allergens (name, is_demo) VALUES
  ('Wheat', false),
  ('Milk', false),
  ('Sesame', false),
  ('Soy', false),
  ('Barley', false),
  ('Peanuts', false),
  ('Hazelnuts', false),
  ('Gluten', false)
ON CONFLICT (name) DO NOTHING;

INSERT INTO product_allergens (product_id, allergen_id)
SELECT p.id, a.id FROM products p, allergens a WHERE p.slug = 'nestle-kitkat' AND a.name = 'Wheat';
INSERT INTO product_allergens (product_id, allergen_id)
SELECT p.id, a.id FROM products p, allergens a WHERE p.slug = 'nestle-kitkat' AND a.name = 'Milk';
INSERT INTO product_allergens (product_id, allergen_id)
SELECT p.id, a.id FROM products p, allergens a WHERE p.slug = 'nestle-kitkat' AND a.name = 'Sesame';
INSERT INTO product_allergens (product_id, allergen_id)
SELECT p.id, a.id FROM products p, allergens a WHERE p.slug = 'nestle-kitkat' AND a.name = 'Soy';
INSERT INTO product_allergens (product_id, allergen_id)
SELECT p.id, a.id FROM products p, allergens a WHERE p.slug = 'nestle-munch-bites' AND a.name = 'Wheat';
INSERT INTO product_allergens (product_id, allergen_id)
SELECT p.id, a.id FROM products p, allergens a WHERE p.slug = 'nestle-munch-bites' AND a.name = 'Milk';
INSERT INTO product_allergens (product_id, allergen_id)
SELECT p.id, a.id FROM products p, allergens a WHERE p.slug = 'nestle-munch-bites' AND a.name = 'Sesame';
INSERT INTO product_allergens (product_id, allergen_id)
SELECT p.id, a.id FROM products p, allergens a WHERE p.slug = 'nestle-munch-bites' AND a.name = 'Soy';
INSERT INTO product_allergens (product_id, allergen_id)
SELECT p.id, a.id FROM products p, allergens a WHERE p.slug = 'nestle-milkybar' AND a.name = 'Milk';
INSERT INTO product_allergens (product_id, allergen_id)
SELECT p.id, a.id FROM products p, allergens a WHERE p.slug = 'nestle-milkybar' AND a.name = 'Soy';
INSERT INTO product_allergens (product_id, allergen_id)
SELECT p.id, a.id FROM products p, allergens a WHERE p.slug = 'nestle-milkybar' AND a.name = 'Sesame';
INSERT INTO product_allergens (product_id, allergen_id)
SELECT p.id, a.id FROM products p, allergens a WHERE p.slug = 'amul-pasteurised-butter' AND a.name = 'Milk';
INSERT INTO product_allergens (product_id, allergen_id)
SELECT p.id, a.id FROM products p, allergens a WHERE p.slug = 'amul-gold-full-cream-milk' AND a.name = 'Milk';
INSERT INTO product_allergens (product_id, allergen_id)
SELECT p.id, a.id FROM products p, allergens a WHERE p.slug = 'amul-taaza-toned-milk' AND a.name = 'Milk';
INSERT INTO product_allergens (product_id, allergen_id)
SELECT p.id, a.id FROM products p, allergens a WHERE p.slug = 'amul-cheese-slices' AND a.name = 'Milk';
INSERT INTO product_allergens (product_id, allergen_id)
SELECT p.id, a.id FROM products p, allergens a WHERE p.slug = 'amul-kool-elaichi' AND a.name = 'Milk';
INSERT INTO product_allergens (product_id, allergen_id)
SELECT p.id, a.id FROM products p, allergens a WHERE p.slug = 'amul-masti-dahi' AND a.name = 'Milk';
INSERT INTO product_allergens (product_id, allergen_id)
SELECT p.id, a.id FROM products p, allergens a WHERE p.slug = 'amul-vanilla-magic-ice-cream' AND a.name = 'Milk';
INSERT INTO product_allergens (product_id, allergen_id)
SELECT p.id, a.id FROM products p, allergens a WHERE p.slug = 'amul-elaichi-shrikhand' AND a.name = 'Milk';
INSERT INTO product_allergens (product_id, allergen_id)
SELECT p.id, a.id FROM products p, allergens a WHERE p.slug = 'mother-dairy-toned-milk' AND a.name = 'Milk';
INSERT INTO product_allergens (product_id, allergen_id)
SELECT p.id, a.id FROM products p, allergens a WHERE p.slug = 'mother-dairy-classic-dahi' AND a.name = 'Milk';
INSERT INTO product_allergens (product_id, allergen_id)
SELECT p.id, a.id FROM products p, allergens a WHERE p.slug = 'mother-dairy-malai-paneer' AND a.name = 'Milk';
INSERT INTO product_allergens (product_id, allergen_id)
SELECT p.id, a.id FROM products p, allergens a WHERE p.slug = 'epigamia-greek-yogurt-natural' AND a.name = 'Milk';
INSERT INTO product_allergens (product_id, allergen_id)
SELECT p.id, a.id FROM products p, allergens a WHERE p.slug = 'horlicks-classic-malt' AND a.name = 'Milk';
INSERT INTO product_allergens (product_id, allergen_id)
SELECT p.id, a.id FROM products p, allergens a WHERE p.slug = 'horlicks-classic-malt' AND a.name = 'Wheat';
INSERT INTO product_allergens (product_id, allergen_id)
SELECT p.id, a.id FROM products p, allergens a WHERE p.slug = 'horlicks-classic-malt' AND a.name = 'Barley';
INSERT INTO product_allergens (product_id, allergen_id)
SELECT p.id, a.id FROM products p, allergens a WHERE p.slug = 'horlicks-classic-malt' AND a.name = 'Soy';
INSERT INTO product_allergens (product_id, allergen_id)
SELECT p.id, a.id FROM products p, allergens a WHERE p.slug = 'complan-royale-chocolate' AND a.name = 'Milk';
INSERT INTO product_allergens (product_id, allergen_id)
SELECT p.id, a.id FROM products p, allergens a WHERE p.slug = 'complan-royale-chocolate' AND a.name = 'Peanuts';
INSERT INTO product_allergens (product_id, allergen_id)
SELECT p.id, a.id FROM products p, allergens a WHERE p.slug = 'sundrop-peanut-butter-creamy' AND a.name = 'Peanuts';
INSERT INTO product_allergens (product_id, allergen_id)
SELECT p.id, a.id FROM products p, allergens a WHERE p.slug = 'pintola-peanut-butter-creamy' AND a.name = 'Peanuts';
INSERT INTO product_allergens (product_id, allergen_id)
SELECT p.id, a.id FROM products p, allergens a WHERE p.slug = 'nutella-hazelnut-spread' AND a.name = 'Milk';
INSERT INTO product_allergens (product_id, allergen_id)
SELECT p.id, a.id FROM products p, allergens a WHERE p.slug = 'nutella-hazelnut-spread' AND a.name = 'Hazelnuts';
INSERT INTO product_allergens (product_id, allergen_id)
SELECT p.id, a.id FROM products p, allergens a WHERE p.slug = 'nutella-hazelnut-spread' AND a.name = 'Soy';
INSERT INTO product_allergens (product_id, allergen_id)
SELECT p.id, a.id FROM products p, allergens a WHERE p.slug = 'aashirvaad-shudh-chakki-atta' AND a.name = 'Gluten';
INSERT INTO product_allergens (product_id, allergen_id)
SELECT p.id, a.id FROM products p, allergens a WHERE p.slug = 'aashirvaad-shudh-chakki-atta' AND a.name = 'Wheat';


-- ============================================
-- Product sources (provenance, verification_status = 'pending')
-- ============================================
INSERT INTO product_sources (product_id, source, last_verified, verification_status)
SELECT p.id, 'https://www.bigbasket.com/pd/100532699/nestle-kitkat-crispy-wafer-bar-2-pcs/', NULL, 'pending' FROM products p WHERE p.slug = 'nestle-kitkat';
INSERT INTO product_sources (product_id, source, last_verified, verification_status)
SELECT p.id, 'https://www.bigbasket.com/pd/40122232/nestle-munch-chocolate-coated-crunchy-wafer-share-pack-208-g/', NULL, 'pending' FROM products p WHERE p.slug = 'nestle-munch-bites';
INSERT INTO product_sources (product_id, source, last_verified, verification_status)
SELECT p.id, 'https://www.bigbasket.com/pd/40090019/nestle-milkybar-bar-125-g/', NULL, 'pending' FROM products p WHERE p.slug = 'nestle-milkybar';
INSERT INTO product_sources (product_id, source, last_verified, verification_status)
SELECT p.id, 'https://www.bigbasket.com/pd/104860/amul-butter-pasteurised-100-g-carton/', NULL, 'pending' FROM products p WHERE p.slug = 'amul-pasteurised-butter';
INSERT INTO product_sources (product_id, source, last_verified, verification_status)
SELECT p.id, 'https://world.openfoodfacts.org/product/8901262260107/amul-gold-milky-milk', NULL, 'pending' FROM products p WHERE p.slug = 'amul-gold-full-cream-milk';
INSERT INTO product_sources (product_id, source, last_verified, verification_status)
SELECT p.id, 'https://www.bigbasket.com/pd/40239253/amul-taaza-toned-milk-pasteurised-pure-fresh-no-preservatives-2-l-pouch/', NULL, 'pending' FROM products p WHERE p.slug = 'amul-taaza-toned-milk';
INSERT INTO product_sources (product_id, source, last_verified, verification_status)
SELECT p.id, 'https://flowcery.com/products/amul-cheese-slices', NULL, 'pending' FROM products p WHERE p.slug = 'amul-cheese-slices';
INSERT INTO product_sources (product_id, source, last_verified, verification_status)
SELECT p.id, 'https://www.bigbasket.com/pd/40005027/amul-kool-elaichi-200-ml-pet-bottle/', NULL, 'pending' FROM products p WHERE p.slug = 'amul-kool-elaichi';
INSERT INTO product_sources (product_id, source, last_verified, verification_status)
SELECT p.id, 'https://www.bigbasket.com/pd/40006925/amul-masti-dahi-400-g-cup/', NULL, 'pending' FROM products p WHERE p.slug = 'amul-masti-dahi';
INSERT INTO product_sources (product_id, source, last_verified, verification_status)
SELECT p.id, 'https://blinkit.com/prn/amul-vanilla-magic-ice-cream/prid/438914', NULL, 'pending' FROM products p WHERE p.slug = 'amul-vanilla-magic-ice-cream';
INSERT INTO product_sources (product_id, source, last_verified, verification_status)
SELECT p.id, 'https://www.bigbasket.com/pd/104833/amul-elaichi-shrikhand-500-g-cup/', NULL, 'pending' FROM products p WHERE p.slug = 'amul-elaichi-shrikhand';
INSERT INTO product_sources (product_id, source, last_verified, verification_status)
SELECT p.id, 'https://www.bigbasket.com/pd/40160355/mother-dairy-toned-milk-1-l-pouch/', NULL, 'pending' FROM products p WHERE p.slug = 'mother-dairy-toned-milk';
INSERT INTO product_sources (product_id, source, last_verified, verification_status)
SELECT p.id, 'https://www.bigbasket.com/pd/40181061/mother-dairy-classic-dahi-85-g-cup/', NULL, 'pending' FROM products p WHERE p.slug = 'mother-dairy-classic-dahi';
INSERT INTO product_sources (product_id, source, last_verified, verification_status)
SELECT p.id, 'https://www.bigbasket.com/pd/40189284/mother-dairy-ultimate-paneer-fresh-high-protein-200-g/?nc=ps', NULL, 'pending' FROM products p WHERE p.slug = 'mother-dairy-malai-paneer';
INSERT INTO product_sources (product_id, source, last_verified, verification_status)
SELECT p.id, 'https://bbnow.bigbasket.com/pd/40103424/epigamia-greek-yogurt-natural-low-fat-400-g-cup/?nc=l2category', NULL, 'pending' FROM products p WHERE p.slug = 'epigamia-greek-yogurt-natural';
INSERT INTO product_sources (product_id, source, last_verified, verification_status)
SELECT p.id, 'https://www.bigbasket.com/pd/251047/pepsi-soft-drink-750-ml/', NULL, 'pending' FROM products p WHERE p.slug = 'pepsi-soft-drink';
INSERT INTO product_sources (product_id, source, last_verified, verification_status)
SELECT p.id, 'https://in-hi.openfoodfacts.org/product/8902080001354/pepsi-black', NULL, 'pending' FROM products p WHERE p.slug = 'pepsi-black';
INSERT INTO product_sources (product_id, source, last_verified, verification_status)
SELECT p.id, 'https://www.bigbasket.com/pd/1214207/mountain-dew-soft-drink-8x250-ml/', NULL, 'pending' FROM products p WHERE p.slug = 'mountain-dew';
INSERT INTO product_sources (product_id, source, last_verified, verification_status)
SELECT p.id, 'https://world.openfoodfacts.org/product/0012000520327/7up', NULL, 'pending' FROM products p WHERE p.slug = '7up-soft-drink';
INSERT INTO product_sources (product_id, source, last_verified, verification_status)
SELECT p.id, 'https://quickcommercedata.com/products/bigbasket--mirinda--soft-drink-with-added-orange-flavour--40130831', NULL, 'pending' FROM products p WHERE p.slug = 'mirinda-orange';
INSERT INTO product_sources (product_id, source, last_verified, verification_status)
SELECT p.id, 'https://www.bigbasket.com/pd/100401160/coca-cola-soft-drink-original-taste-300-ml-can/', NULL, 'pending' FROM products p WHERE p.slug = 'coca-cola-original';
INSERT INTO product_sources (product_id, source, last_verified, verification_status)
SELECT p.id, 'https://world.openfoodfacts.org/product/8992761002060/coca-cola-zero-sugar', NULL, 'pending' FROM products p WHERE p.slug = 'coca-cola-zero-sugar';
INSERT INTO product_sources (product_id, source, last_verified, verification_status)
SELECT p.id, 'https://www.coca-cola.com/in/en/brands/thums-up/products-thums-up', NULL, 'pending' FROM products p WHERE p.slug = 'thums-up';
INSERT INTO product_sources (product_id, source, last_verified, verification_status)
SELECT p.id, 'https://world.openfoodfacts.org/product/3948764032301/sprite', NULL, 'pending' FROM products p WHERE p.slug = 'sprite-india';
INSERT INTO product_sources (product_id, source, last_verified, verification_status)
SELECT p.id, 'https://www.bigbasket.com/pd/40359226/sprite-zero-sugar-lemon-lime-flavoured-carbonated-water-750-ml-pet-bottle/', NULL, 'pending' FROM products p WHERE p.slug = 'sprite-zero-sugar';
INSERT INTO product_sources (product_id, source, last_verified, verification_status)
SELECT p.id, 'https://www.coca-cola.com/in/en/brands/fanta', NULL, 'pending' FROM products p WHERE p.slug = 'fanta-orange';
INSERT INTO product_sources (product_id, source, last_verified, verification_status)
SELECT p.id, 'https://www.coca-cola.com/in/en/brands/limca/products-limca', NULL, 'pending' FROM products p WHERE p.slug = 'limca';
INSERT INTO product_sources (product_id, source, last_verified, verification_status)
SELECT p.id, 'https://www.bigbasket.com/pd/265692/appy-fizz-apple-juice-based-drink-1-l-bottle/?nc=l3category', NULL, 'pending' FROM products p WHERE p.slug = 'appy-fizz';
INSERT INTO product_sources (product_id, source, last_verified, verification_status)
SELECT p.id, 'https://www.bigbasket.com/pd/229787/tropicana-100-orange-juice-1-l/', NULL, 'pending' FROM products p WHERE p.slug = 'tropicana-orange-100';
INSERT INTO product_sources (product_id, source, last_verified, verification_status)
SELECT p.id, 'https://blinkit.com/prn/slice-mango-drink/prid/32790', NULL, 'pending' FROM products p WHERE p.slug = 'slice-mango';
INSERT INTO product_sources (product_id, source, last_verified, verification_status)
SELECT p.id, 'https://www.coca-cola.com/in/en/brands/maaza', NULL, 'pending' FROM products p WHERE p.slug = 'maaza-mango';
INSERT INTO product_sources (product_id, source, last_verified, verification_status)
SELECT p.id, 'https://world.openfoodfacts.org/product/8901764362750/pulpy-orange-minute-maid', NULL, 'pending' FROM products p WHERE p.slug = 'minute-maid-pulpy-orange';
INSERT INTO product_sources (product_id, source, last_verified, verification_status)
SELECT p.id, 'https://bnatural.in/fruits-fibre/mixed-fruit.html', NULL, 'pending' FROM products p WHERE p.slug = 'b-natural-mixed-fruit';
INSERT INTO product_sources (product_id, source, last_verified, verification_status)
SELECT p.id, 'https://world.openfoodfacts.org/product/8901207043185/mixed-fruit-vitamin-boost-real-fruit-power', NULL, 'pending' FROM products p WHERE p.slug = 'real-fruit-power-mixed-fruit';
INSERT INTO product_sources (product_id, source, last_verified, verification_status)
SELECT p.id, 'https://quickcommercedata.com/products/blinkit--paper-boat--aamras-mango-drink--5440', NULL, 'pending' FROM products p WHERE p.slug = 'paper-boat-aamras';
INSERT INTO product_sources (product_id, source, last_verified, verification_status)
SELECT p.id, 'https://www.bigbasket.com/pd/40358177/frooti-mango-drink-150-ml/', NULL, 'pending' FROM products p WHERE p.slug = 'frooti-mango';
INSERT INTO product_sources (product_id, source, last_verified, verification_status)
SELECT p.id, 'https://world.openfoodfacts.org/product/8902080100491/sting-energy-pepsico-inc', NULL, 'pending' FROM products p WHERE p.slug = 'sting-energy';
INSERT INTO product_sources (product_id, source, last_verified, verification_status)
SELECT p.id, 'https://www.bigbasket.com/pd/100012278/red-bull-energy-drink-250-ml-can/', NULL, 'pending' FROM products p WHERE p.slug = 'red-bull-energy-drink';
INSERT INTO product_sources (product_id, source, last_verified, verification_status)
SELECT p.id, 'https://www.bigbasket.com/pd/40130624/monster-energy-drink-350-ml/', NULL, 'pending' FROM products p WHERE p.slug = 'monster-energy-original';
INSERT INTO product_sources (product_id, source, last_verified, verification_status)
SELECT p.id, 'https://www.bigbasket.com/pd/265739/gatorade-sports-drink-lemon-flavour-500-ml/', NULL, 'pending' FROM products p WHERE p.slug = 'gatorade-lemon';
INSERT INTO product_sources (product_id, source, last_verified, verification_status)
SELECT p.id, 'https://www.bigbasket.com/pd/40359127/horlicks-classic-malt-nutrition-drink-500-g-pouch/', NULL, 'pending' FROM products p WHERE p.slug = 'horlicks-classic-malt';
INSERT INTO product_sources (product_id, source, last_verified, verification_status)
SELECT p.id, 'https://www.bigbasket.com/pd/40324377/complan-dairy-based-beverage-mix-royale-chocolate-flavour-700-g/', NULL, 'pending' FROM products p WHERE p.slug = 'complan-royale-chocolate';
INSERT INTO product_sources (product_id, source, last_verified, verification_status)
SELECT p.id, 'https://www.bigbasket.com/pd/1229124/nescafe-classic-coffee-100-pure-rich-soluble-powder-no-preservatives-1920-x-4-g/', NULL, 'pending' FROM products p WHERE p.slug = 'nescafe-classic';
INSERT INTO product_sources (product_id, source, last_verified, verification_status)
SELECT p.id, 'https://wiimo.in/product/bd471d4a-5ed0-4ffc-89df-b760cc526d40', NULL, 'pending' FROM products p WHERE p.slug = 'bru-instant';
INSERT INTO product_sources (product_id, source, last_verified, verification_status)
SELECT p.id, 'https://in.openfoodfacts.org/product/8901052003723/tata-tea-gold', NULL, 'pending' FROM products p WHERE p.slug = 'tata-tea-gold';
INSERT INTO product_sources (product_id, source, last_verified, verification_status)
SELECT p.id, 'https://world.openfoodfacts.org/product/8901030922787/mixed-fruit-jam-kissan', NULL, 'pending' FROM products p WHERE p.slug = 'kissan-mixed-fruit-jam';
INSERT INTO product_sources (product_id, source, last_verified, verification_status)
SELECT p.id, 'https://forkin.io/products/8901030921667', NULL, 'pending' FROM products p WHERE p.slug = 'kissan-fresh-tomato-ketchup';
INSERT INTO product_sources (product_id, source, last_verified, verification_status)
SELECT p.id, 'https://world.openfoodfacts.org/product/8901058867381/rich-tomato-ketchup-maggi', NULL, 'pending' FROM products p WHERE p.slug = 'maggi-rich-tomato-ketchup';
INSERT INTO product_sources (product_id, source, last_verified, verification_status)
SELECT p.id, 'https://world.openfoodfacts.org/product/8901512144201/peanut-butter-100-natural-creamy-sundrop', NULL, 'pending' FROM products p WHERE p.slug = 'sundrop-peanut-butter-creamy';
INSERT INTO product_sources (product_id, source, last_verified, verification_status)
SELECT p.id, 'https://np.openfoodfacts.org/%E0%A4%89%E0%A4%A4%E0%A5%8D%E0%A4%AA%E0%A4%BE%E0%A4%A6%E0%A4%A8/8908010900063/peanut-butter-all-natural-creamy-unsweetened-pintola', NULL, 'pending' FROM products p WHERE p.slug = 'pintola-peanut-butter-creamy';
INSERT INTO product_sources (product_id, source, last_verified, verification_status)
SELECT p.id, 'https://www.bigbasket.com/pd/40094923/nutella-hazelnut-spread-with-cocoa-350-g-jar/', NULL, 'pending' FROM products p WHERE p.slug = 'nutella-hazelnut-spread';
INSERT INTO product_sources (product_id, source, last_verified, verification_status)
SELECT p.id, 'https://world.openfoodfacts.org/product/8901725121129/shudh-chakki-atta-aashirvaad', NULL, 'pending' FROM products p WHERE p.slug = 'aashirvaad-shudh-chakki-atta';


-- ============================================
-- Health rules (screening thresholds per 100 g / 100 ml)
-- Source: WHO SEAR Nutrient Profile Model and UK front-of-pack reference thresholds, adapted.
-- Configurable admin values, not product claims.
-- ============================================
INSERT INTO health_rules (category_slug, nutrient, basis, moderate_threshold, high_threshold, version, source) VALUES
  ('snacks-chips', 'sugar', 'freeSugar', 5, 10, '1.0', 'WHO SEAR / UK FOP reference thresholds (adapted per 100 g or ml)'),
  ('snacks-chips', 'sodium', 'sodium', 300, 600, '1.0', 'WHO SEAR / UK FOP reference thresholds (adapted per 100 g or ml)'),
  ('snacks-chips', 'salt', 'salt', 0.75, 1.5, '1.0', 'WHO SEAR / UK FOP reference thresholds (adapted per 100 g or ml)'),
  ('namkeen-savoury', 'sugar', 'freeSugar', 5, 10, '1.0', 'WHO SEAR / UK FOP reference thresholds (adapted per 100 g or ml)'),
  ('namkeen-savoury', 'sodium', 'sodium', 300, 600, '1.0', 'WHO SEAR / UK FOP reference thresholds (adapted per 100 g or ml)'),
  ('namkeen-savoury', 'salt', 'salt', 0.75, 1.5, '1.0', 'WHO SEAR / UK FOP reference thresholds (adapted per 100 g or ml)'),
  ('instant-noodles-pasta', 'sugar', 'freeSugar', 5, 10, '1.0', 'WHO SEAR / UK FOP reference thresholds (adapted per 100 g or ml)'),
  ('instant-noodles-pasta', 'sodium', 'sodium', 400, 800, '1.0', 'WHO SEAR / UK FOP reference thresholds (adapted per 100 g or ml)'),
  ('instant-noodles-pasta', 'salt', 'salt', 1, 2, '1.0', 'WHO SEAR / UK FOP reference thresholds (adapted per 100 g or ml)'),
  ('breakfast-oats', 'sugar', 'freeSugar', 10, 22.5, '1.0', 'WHO SEAR / UK FOP reference thresholds (adapted per 100 g or ml)'),
  ('breakfast-oats', 'sodium', 'sodium', 300, 600, '1.0', 'WHO SEAR / UK FOP reference thresholds (adapted per 100 g or ml)'),
  ('breakfast-oats', 'salt', 'salt', 0.3, 1.5, '1.0', 'WHO SEAR / UK FOP reference thresholds (adapted per 100 g or ml)'),
  ('biscuits-cookies', 'sugar', 'freeSugar', 10, 22.5, '1.0', 'WHO SEAR / UK FOP reference thresholds (adapted per 100 g or ml)'),
  ('biscuits-cookies', 'sodium', 'sodium', 300, 600, '1.0', 'WHO SEAR / UK FOP reference thresholds (adapted per 100 g or ml)'),
  ('biscuits-cookies', 'salt', 'salt', 0.3, 1.5, '1.0', 'WHO SEAR / UK FOP reference thresholds (adapted per 100 g or ml)'),
  ('chocolates-confectionery', 'sugar', 'freeSugar', 10, 22.5, '1.0', 'WHO SEAR / UK FOP reference thresholds (adapted per 100 g or ml)'),
  ('chocolates-confectionery', 'sodium', 'sodium', 200, 400, '1.0', 'WHO SEAR / UK FOP reference thresholds (adapted per 100 g or ml)'),
  ('chocolates-confectionery', 'salt', 'salt', 0.3, 1, '1.0', 'WHO SEAR / UK FOP reference thresholds (adapted per 100 g or ml)'),
  ('dairy-frozen', 'sugar', 'addedSugar', 5, 10, '1.0', 'WHO SEAR / UK FOP reference thresholds (adapted per 100 g or ml)'),
  ('dairy-frozen', 'sodium', 'sodium', 100, 250, '1.0', 'WHO SEAR / UK FOP reference thresholds (adapted per 100 g or ml)'),
  ('dairy-frozen', 'salt', 'salt', 0.25, 0.6, '1.0', 'WHO SEAR / UK FOP reference thresholds (adapted per 100 g or ml)'),
  ('carbonated-drinks', 'sugar', 'totalSugar', 5, 10, '1.0', 'WHO SEAR / UK FOP reference thresholds (adapted per 100 g or ml)'),
  ('carbonated-drinks', 'sodium', 'sodium', 20, 100, '1.0', 'WHO SEAR / UK FOP reference thresholds (adapted per 100 g or ml)'),
  ('carbonated-drinks', 'salt', 'salt', 0.05, 0.25, '1.0', 'WHO SEAR / UK FOP reference thresholds (adapted per 100 g or ml)'),
  ('juices-fruit-drinks', 'sugar', 'totalSugar', 5, 10, '1.0', 'WHO SEAR / UK FOP reference thresholds (adapted per 100 g or ml)'),
  ('juices-fruit-drinks', 'sodium', 'sodium', 20, 50, '1.0', 'WHO SEAR / UK FOP reference thresholds (adapted per 100 g or ml)'),
  ('juices-fruit-drinks', 'salt', 'salt', 0.05, 0.25, '1.0', 'WHO SEAR / UK FOP reference thresholds (adapted per 100 g or ml)'),
  ('energy-sports-drinks', 'sugar', 'totalSugar', 5, 10, '1.0', 'WHO SEAR / UK FOP reference thresholds (adapted per 100 g or ml)'),
  ('energy-sports-drinks', 'sodium', 'sodium', 50, 150, '1.0', 'WHO SEAR / UK FOP reference thresholds (adapted per 100 g or ml)'),
  ('energy-sports-drinks', 'salt', 'salt', 0.1, 0.38, '1.0', 'WHO SEAR / UK FOP reference thresholds (adapted per 100 g or ml)'),
  ('health-hot-beverages', 'sugar', 'addedSugar', 5, 15, '1.0', 'WHO SEAR / UK FOP reference thresholds (adapted per 100 g or ml)'),
  ('health-hot-beverages', 'sodium', 'sodium', 50, 200, '1.0', 'WHO SEAR / UK FOP reference thresholds (adapted per 100 g or ml)'),
  ('health-hot-beverages', 'salt', 'salt', 0.12, 0.5, '1.0', 'WHO SEAR / UK FOP reference thresholds (adapted per 100 g or ml)'),
  ('sauces-spreads-staples', 'sugar', 'addedSugar', 10, 20, '1.0', 'WHO SEAR / UK FOP reference thresholds (adapted per 100 g or ml)'),
  ('sauces-spreads-staples', 'sodium', 'sodium', 400, 1000, '1.0', 'WHO SEAR / UK FOP reference thresholds (adapted per 100 g or ml)'),
  ('sauces-spreads-staples', 'salt', 'salt', 1, 2.5, '1.0', 'WHO SEAR / UK FOP reference thresholds (adapted per 100 g or ml)')
;
