/*
 * Signup page (Phase 4)
 */

import { Link } from 'react-router-dom'
import { PageContainer, PageHeader } from '@/components/layout'
import { AuthForm } from '@/components/admin/AuthForm'

export function Signup() {
  return (
    <PageContainer>
      <PageHeader
        title="Create account"
        description="Join HealthCatalog to add and edit products in the catalogue."
      />
      <div className="mt-8 max-w-md mx-auto">
        <AuthForm mode="signup" />
        <p className="mt-6 text-center text-sm text-muted-foreground">
          Already have an account?{' '}
          <Link to="/auth/login" className="text-primary hover:underline">
            Sign in
          </Link>
        </p>
      </div>
    </PageContainer>
  )
}
