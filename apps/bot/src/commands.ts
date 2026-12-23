export const botCommands = [
 {command:"start",description:"Abrir GALAXY SHOP"},
 {command:"shop",description:"Entrar a la tienda"},
 {command:"catalogo",description:"Explorar productos"},
 {command:"buscar",description:"Buscar un producto"},
 {command:"pedidos",description:"Consultar mis pedidos"},
 {command:"perfil",description:"Mi cuenta"},
 {command:"ayuda",description:"Centro de ayuda"}
] as const;
export function welcomeMessage(firstName = "explorador") {
 return `¡Hola, ${firstName}! Bienvenido a GALAXY SHOP. Explora la tienda y encuentra tus próximos favoritos.`;
}
