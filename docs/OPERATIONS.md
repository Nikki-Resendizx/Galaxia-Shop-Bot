# Operación y configuración

## Recursos Cloudflare ya creados
- D1: galaxy-shop-ops — UUID d0b52d35-a087-454f-9bb2-b902b3fdeac6.
- KV: galaxy-shop-cache — namespace 3eaf7f5044c240e1b17dce8d57752db9.
- Queue: galaxy-shop-tasks — creada; falta vincular productor y consumidor al Worker.
- R2: opcional y pendiente. No se requiere para el desarrollo inicial ni para el primer despliegue de la aplicación.

## Neon
Se utiliza el proyecto existente Galaxia-Shop con una rama aislada de desarrollo llamada `galaxy-shop-development`. El esquema inicial fue aplicado y verificado en esa rama. La rama principal no se modificó. Mantener la cadena de conexión de desarrollo como secreto; nunca incluirla en GitHub.

## Estrategia de imágenes sin R2
- Imágenes de productos: almacenar en Neon las URL HTTPS proporcionadas por el proveedor cuando su uso esté permitido y la URL sea estable.
- Recursos propios de marca: servirlos como assets estáticos desde la aplicación/repositorio.
- No copiar ni redistribuir imágenes de proveedores sin verificar sus condiciones de uso.
- Diseñar el módulo de archivos detrás de una interfaz de almacenamiento para poder añadir R2 más adelante sin cambiar la lógica comercial.

## Secretos que deben cargarse en Cloudflare
TELEGRAM_BOT_TOKEN, TELEGRAM_WEBHOOK_SECRET, DATABASE_URL, CLIP_API_KEY, CLIP_WEBHOOK_SECRET, SESSION_SIGNING_SECRET, INTERNAL_SERVICE_SECRET.

Usar `wrangler secret put NOMBRE` o el panel de Workers > Settings > Variables and Secrets. No incluir valores en GitHub.

## Activación futura de R2
Cuando el negocio lo justifique y el propietario decida habilitar facturación, activar R2 desde Cloudflare Dashboard, crear el bucket `galaxy-shop-assets` y añadir el binding `ASSETS` al Worker. Hasta entonces, mantener R2 fuera de la configuración obligatoria.

## Despliegue
No declarar producción hasta desplegar el Worker, configurar secretos, conectar y probar Neon, completar los webhooks de Telegram y Clip, y ejecutar pruebas de integración. R2 no es un bloqueo para el despliegue inicial.
