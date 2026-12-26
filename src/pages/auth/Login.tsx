/*
 * Login page (Phase 4)
 */

import { Link } from 'react-router-dom'
import { PageContainer, PageHeader } from '@/components/layout'
import { AuthForm } from '@/components/admin/AuthForm'

export function Login() {
  return (
    <PageContainer>
      <PageHeader
        title="Sign in"
        description="Sign in to your HealthCatalog account to manage products."
      />
      <div className="mt-8 max-w-md mx-auto">
        <AuthForm mode="signin" />
        <p className="mt-6 text-center text-sm text-muted-foreground">
          New to HealthCatalog?{' '}
          <Link to="/auth/signup" className="text-primary hover:underline">
            Create an account
          </Link>
        </p>
      </div>
    </PageContainer>
  )
}
