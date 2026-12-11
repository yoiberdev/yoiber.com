// www.yoiber.com, yoiber.dev y www.yoiber.dev llevan a yoiber.com con la misma ruta (el
// `$destino_canonico` de nginx.conf). Un Worker aparte, sin ficheros: la web no pasa por código.
export default {
  fetch(peticion) {
    const u = new URL(peticion.url);
    return Response.redirect(`https://yoiber.com${u.pathname}${u.search}`, 301);
  },
};
