/** @type {import('next').NextConfig} */
const nextConfig = {
  reactStrictMode: true,
  swcMinify: true,
  poweredByHeader: false,

  // Vercel optimization
  experimental: {
    optimizePackageImports: ['@headlessui/react', '@heroicons/react'],
    // CRITICAL: External packages for serverless (Puppeteer + Chromium)
    serverComponentsExternalPackages: ['puppeteer-core', '@sparticuz/chromium'],
  },

  // Image optimization
  images: {
    formats: ['image/avif', 'image/webp'],
    remotePatterns: [
      {
        protocol: 'https',
        hostname: 'apec.fr',
      },
    ],
  },

  // Security headers
  async headers() {
    return [
      {
        source: '/(.*)',
        headers: [
          {
            key: 'X-Frame-Options',
            value: 'DENY',
          },
          {
            key: 'X-Content-Type-Options',
            value: 'nosniff',
          },
          {
            key: 'Referrer-Policy',
            value: 'origin-when-cross-origin',
          },
          {
            key: 'X-XSS-Protection',
            value: '1; mode=block',
          },
        ],
      },
    ];
  },

  // Environment variables exposed to the browser
  env: {
    NEXT_PUBLIC_APP_NAME: 'APEC Job Manager',
    NEXT_PUBLIC_APP_VERSION: '2.0.0',
  },

  // Webpack configuration for chrome-aws-lambda
  webpack: (config, { isServer }) => {
    // Ignore .map files from chrome-aws-lambda to prevent webpack errors
    config.module.rules.push({
      test: /\.map$/,
      use: 'null-loader',
    });

    // DO NOT externalize chrome-aws-lambda - we need the binaries bundled
    // The package will handle Vercel serverless automatically

    return config;
  },
};

module.exports = nextConfig;
