# Architecture overview

```mermaid
flowchart LR
  mobile["Flutter app<br/>(customers and shop owners)"] -->|REST /api/v1| api["NestJS backend<br/>(modular monolith)"]
  admin["React admin web"] -->|REST /api/v1| api
  api -.->|later story| db[(Shared database)]
  api -.->|later story| ext["Image storage, push notifications"]
```

- The two clients never access the database directly.
- Role and ownership checks are enforced by the backend, never only by hiding UI.
- `packages/shared-types` and `packages/shared-validation` are shared by the backend and admin web
  only. The Flutter app is Dart, so it follows the API contract.

## Planned backend modules

From the product handoff; each is added by its own story under `apps/backend/src/modules/`:
Auth & Users, Shops, Catalogue, Discounts & Offers, Services, Cart & Orders, Communication,
Notifications, Admin & Audit. Only `health` exists today.

Most modules depend on Auth & Users and on ownership checks. Catalogue and Offers depend on
approved Shops. Cart & Orders depends on Catalogue.
