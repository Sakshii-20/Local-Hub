# 0002: Flutter for the mobile app

**Status:** Accepted (STORY-001)

The product handoff suggests React Native as a starting point, not a requirement. STORY-001
requires Flutter, so Flutter is used.

- One app serves customers and shop owners; role-based screens come in later stories.
- `apps/mobile` is a plain Flutter project. Nx targets in `apps/mobile/project.json` run the real
  `flutter` and `dart` commands, so the normal Flutter workflow keeps working without Nx.
- Dart is checked with `dart format` and `flutter analyze`, never ESLint or Prettier.
