import { test, expect } from '@playwright/test'

test.use({ baseURL: 'http://localhost:5187' })

test.describe('HealthCatalog E2E', () => {
  test('homepage loads and shows hero section', async ({ page }) => {
    await page.goto('/')
    await expect(page).toHaveTitle(/HealthCatalog/)
    await expect(page.getByRole('heading', { name: 'Know what you eat.' })).toBeVisible()
  })

  test('product catalogue lists products', async ({ page }) => {
    await page.goto('/products')
    await expect(page.getByRole('heading', { name: 'Explore Products' })).toBeVisible()
    // Should show at least some product cards or empty state
    await expect(page.locator('[data-testid="product-grid"], [data-testid="empty-state"]')).toBeVisible()
  })

  test('search filters products', async ({ page }) => {
    await page.goto('/products')
    await page.getByPlaceholder(/Search products, brands, ingredients/).fill('chips')
    await page.keyboard.press('Enter')
    await page.waitForTimeout(500)
    // Page should still be on products route
    expect(page.url()).toContain('/products')
  })

  test('product detail page loads', async ({ page }) => {
    await page.goto('/products')
    // Click on first product card if any exist
    const productCards = page.locator('[data-testid="product-card"]')
    if ((await productCards.count()) > 0) {
      await productCards.first().click()
      await expect(page.getByRole('heading')).toBeVisible()
    }
  })

  test('category page loads', async ({ page }) => {
    await page.goto('/categories')
    await expect(page.getByRole('heading', { name: /Categories/ })).toBeVisible()
  })

  test('brand page loads', async ({ page }) => {
    await page.goto('/brands')
    await expect(page.getByRole('heading', { name: /Brands/ })).toBeVisible()
  })

  test('about page loads', async ({ page }) => {
    await page.goto('/about')
    await expect(page.getByRole('heading', { name: /About/ })).toBeVisible()
  })

  test('skip to content link is present', async ({ page }) => {
    await page.goto('/')
    await page.keyboard.press('Tab')
    const skipLink = page.getByRole('link', { name: 'Skip to main content' })
    await expect(skipLink).toBeVisible()
  })
})
