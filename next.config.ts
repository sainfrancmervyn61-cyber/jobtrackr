import type { NextConfig } from "next";

const nextConfig: NextConfig = {
  // Configuration explicite de la racine pour Turbopack
  experimental: {
    turbopack: {
      root: __dirname,
    },
  },
};

export default nextConfig;