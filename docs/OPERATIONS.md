# Operación y configuración

## Recursos Cloudflare ya creados
- D1: galaxy-shop-ops — UUID d0b52d35-a087-454f-9bb2-b902b3fdeac6.
- KV: galaxy-shop-cache — namespace 3eaf7f5044c240e1b17dce8d57752db9.
- Queue: galaxy-shop-tasks — ID 6051912e22da48a2ab8ad4227d7b5db1.
- R2: pendiente de habilitar en Cloudflare Dashboard (la API devolvió el error 10042).

## Neon
El proyecto Neon existente Galaxia-Shop pertenece a una organización administrada por Vercel y su rama principal figura archivada. No se reutiliza ni modifica. La organización actual bloquea la creación de proyectos desde esta conexión; conectar una organización Neon independiente para crear galaxy-shop-core.

## Secretos que deben cargarse en Cloudflare
TELEGRAM_BOT_TOKEN, TELEGRAM_WEBHOOK_SECRET, DATABASE_URL, CLIP_API_KEY, CLIP_WEBHOOK_SECRET, SESSION_SIGNING_SECRET, INTERNAL_SERVICE_SECRET.

Usar `wrangler secret put NOMBRE` o el panel de Workers > Settings > Variables and Secrets. No incluir valores en GitHub.

## Activación R2
Cloudflare Dashboard → R2 Object Storage → Enable R2. Después crear el bucket `galaxy-shop-assets` en ubicación North America y conservar el binding ASSETS en wrangler.toml.

## Despliegue
No ejecutar producción hasta crear Neon independiente, habilitar R2, añadir secretos, verificar webhook de Telegram/Clip y completar pruebas.
