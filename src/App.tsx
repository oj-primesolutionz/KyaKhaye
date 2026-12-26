import { RouterProvider } from 'react-router-dom'
import { router } from './routes/index'
import { AuthProvider } from '@/contexts/AuthContext'

function App() {
  return (
    <AuthProvider>
      <a href="#main-content" className="sr-only focus:not-sr-only focus:absolute focus:top-4 focus:left-4 focus:z-50 focus:px-4 focus:py-2 focus:bg-primary focus:text-primary-foreground focus:rounded-lg focus:outline-none">
        Skip to main content
      </a>
      <div id="main-content">
        <RouterProvider router={router} />
      </div>
    </AuthProvider>
  )
}

export default App
