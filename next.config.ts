import type { NextConfig } from 'next'

const nextConfig: NextConfig = {
  productionBrowserSourceMaps: true,
  turbopack: { debugIds: true },
}

export default nextConfig
