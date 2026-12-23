# Arquitectura técnica — GALAXY SHOP

## Decisiones
- Neon PostgreSQL es la fuente de verdad de usuarios, catálogo, carritos, pedidos, pagos, envíos, cupones y auditoría.
- D1 se limita a estado operativo edge: idempotencia de webhooks, deduplicación de tareas, locks breves y configuración no secreta. No duplicar el ledger comercial.
- Cloudflare Workers expone API versionada y webhooks. React WebApp y consola admin son clientes separados.
- Queues procesa notificaciones y sincronización de proveedores; R2 almacena medios; KV cachea datos reconstruibles.

## Componentes
- apps/webapp: React, Vite, TypeScript, Telegram Mini App SDK.
- apps/admin: consola protegida con RBAC.
- apps/api: contratos HTTP.
- apps/bot: comandos y notificaciones Telegram.
- workers/api: router Worker y bindings Cloudflare.
- packages/database: SQL PostgreSQL y acceso tipado.

## Límites de confianza
- Validar criptográficamente Telegram initData en servidor.
- No confiar en identidad, precios, descuentos ni totales enviados por cliente.
- Crear órdenes y pagos en transacciones PostgreSQL.
- Confirmar Clip solo con webhook autenticado y/o consulta server-to-server; nunca por redirect del navegador.
- Webhooks con autenticación, idempotencia, reintentos y auditoría.
- Secretos solo en Cloudflare Secrets; RBAC y rate limiting en servidor.

## Datos PostgreSQL
users, addresses, categories, products, product_variants, product_images, suppliers, supplier_products, carts, cart_items, orders, order_items, payments, payment_events, shipments, coupons, coupon_redemptions, favorites, reviews, notifications, admin_users, roles, permissions, role_permissions, audit_logs, settings.

## Datos D1
webhook_receipts, idempotency_keys, job_runs, edge_settings. No guardar tokens ni datos de tarjeta.

## Pagos
checkout -> orden pending en PostgreSQL -> intento Clip server-side -> webhook -> verificación -> actualización atómica de payment/order -> notificación en Queue. Estados internos: pending, processing, paid, failed, cancelled, refunded, partially_refunded. Adaptar nombres y capacidades a la documentación/credenciales Clip habilitadas.

## Proveedores
Adaptadores independientes. AliExpress/Temu solo se automatizan mediante APIs oficiales y permisos disponibles. Sin API aprobada: flujo manual asistido.

## Infraestructura
Worker: galaxy-shop-api; Pages: galaxy-shop-web; D1: galaxy-shop-ops; R2: galaxy-shop-assets; KV: galaxy-shop-cache; Queue: galaxy-shop-tasks.

## Roadmap
1. Fundamentos y CI; 2. esquema y repositorios; 3. bot y autenticación Mini App; 4. WebApp; 5. administración/RBAC; 6. Clip; 7. proveedores/fulfillment; 8. QA, observabilidad y lanzamiento.
