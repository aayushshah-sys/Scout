import type { NextConfig } from "next";

const nextConfig: NextConfig = {
  // Don't tell visitors which framework the site uses.
  poweredByHeader: false,
  // Don't let Next.js add its own AGENTS.md. Our rules are in CLAUDE.md.
  agentRules: false,
  experimental: { agentUpgrade: false },
};

export default nextConfig;
