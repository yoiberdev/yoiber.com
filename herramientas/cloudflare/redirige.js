// LOS NOMBRES QUE SOLO REDIRIGEN. Un Worker aparte, sin ficheros: la web no pasa por código.
//   · www.yoiber.com, yoiber.dev y www.yoiber.dev llevan a yoiber.com con la misma ruta (el
//     `$destino_canonico` de nginx.conf), con 301;
//   · los de A_OTRO_SITIO llevan a una dirección de fuera, con 302 (por si un día cambia).
const A_OTRO_SITIO = {
  // El servidor de Discord de Atalaya (11/12/2026).
  'atalaya.yoiber.com': 'https://discord.com/servers/atalaya-1319499117923405916',
};

export default {
  fetch(peticion) {
    const u = new URL(peticion.url);
    const fuera = A_OTRO_SITIO[u.hostname];
    if (fuera) return Response.redirect(fuera, 302);
    return Response.redirect(`https://yoiber.com${u.pathname}${u.search}`, 301);
  },
};
