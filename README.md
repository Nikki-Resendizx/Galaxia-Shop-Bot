# GALAXY SHOP

Plataforma de comercio digital con Telegram Mini App, bot, API y panel administrativo.

## Stack
- React + TypeScript + Vite (WebApp)
- Cloudflare Workers (API y webhook de Telegram)
- Cloudflare D1 (estado operativo e idempotencia)
- Neon PostgreSQL (datos transaccionales y comerciales)
- Cloudflare R2, KV y Queues
- Telegram Bot API y Clip (integración de pagos)

## Estructura
- apps/webapp: tienda Telegram Mini App
- apps/admin: consola administrativa
- apps/api: API HTTP
- apps/bot: lógica y adaptadores de Telegram
- packages/shared: contratos, validación y utilidades
- packages/database: esquema y migraciones PostgreSQL
- workers: entrypoints Cloudflare
- migrations/d1: migraciones SQLite/D1
- docs: arquitectura, seguridad y operación

## Desarrollo
Requiere Node.js 22+ y pnpm 9+.
```bash
pnpm install
pnpm dev
pnpm lint
pnpm typecheck
pnpm test
pnpm build
```

Consulta `docs/ARCHITECTURE.md` y `.env.example`. Nunca subas secretos al repositorio.
