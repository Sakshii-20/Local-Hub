# 0001: Nx monorepo with pnpm workspaces

**Status:** Accepted (STORY-001)

- One repository, orchestrated by Nx, with pnpm workspaces and TypeScript project references
  (the Nx 24 default).
- Each Node project has its own `package.json`; third-party versions are declared at the root.
- Nx Cloud is not used.
- Toolchain is pinned: Node 24.13.1 (`.nvmrc`), pnpm 11.18.0 (`packageManager`), Nx 24.2.1,
  Flutter 3.50.4 with Dart 3.14.4.
- TypeScript stays on 6.0.x: the lint tooling (`typescript-eslint`) does not support 7.x yet.
