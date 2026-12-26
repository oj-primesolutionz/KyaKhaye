import { Outlet } from 'react-router-dom'
import { Suspense } from 'react'
import { Navbar } from './Navbar'

export default function Layout() {
  return (
    <div className="min-h-screen flex flex-col bg-background">
      <Navbar />
      <main className="flex-1 w-full">
        <Suspense fallback={<div className="min-h-[400px] flex items-center justify-center text-muted-foreground">Loading…</div>}>
          <Outlet />
        </Suspense>
      </main>
    </div>
  )
}
