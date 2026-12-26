import { useLoaderData } from 'react-router-dom'
import { PageHeader, PageContainer, Breadcrumbs, SectionTitle } from '@/components/layout'
import { ProductCard } from '@/components/products/ProductCard'
import { Grid } from '@/components/layout'
import type { Product } from '@/types'

type AboutLoaderData = {
  featured: Product[]
}

export function About() {
  const { featured } = useLoaderData<AboutLoaderData>()

  return (
    <PageContainer>
      <PageHeader
        title="About HealthCatalog"
        description="Transparency in packaged food and beverage nutrition."
      />

      <Breadcrumbs items={[{ label: 'Home', to: '/' }, { label: 'About' }]} />

      <div className="space-y-12">
        <section>
          <SectionTitle>What we do</SectionTitle>
          <p className="text-muted-foreground max-w-2xl">
            HealthCatalog is a searchable catalogue of packaged food and
            beverage products. We provide transparent nutrition information,
            ingredient lists, and sugar/sodium health-assessment indicators
            to help you make informed choices about what you eat.
          </p>
        </section>

        <section>
          <SectionTitle>How assessments work</SectionTitle>
          <p className="text-muted-foreground max-w-2xl">
            Our health indicators use demonstration thresholds inspired by the
            WHO South-East Asia Region Nutrient Profile Model structure and WHO
            adult dietary references (sodium below 2,000 mg/day, salt below 5 g/day,
            free sugars below 10% of energy). Product-level flags are screening
            indicators — not medical diagnoses or personalised dietary advice.
          </p>
        </section>

        <section>
          <SectionTitle>Data provenance</SectionTitle>
          <p className="text-muted-foreground max-w-2xl">
            All product and nutrition values in this preview are
            <strong>demonstration/illustrative</strong>. They are not verified
            real-world product data. Missing values are shown as "Data
            unavailable" — never estimated or assumed. Every record is clearly
            labelled as demo data.
          </p>
        </section>

        {featured.length > 0 && (
          <section>
            <SectionTitle>Featured products</SectionTitle>
            <Grid>
              {featured.map((p) => (
                <ProductCard key={p.id} product={p} />
              ))}
            </Grid>
          </section>
        )}
      </div>
    </PageContainer>
  )
}

export default About
