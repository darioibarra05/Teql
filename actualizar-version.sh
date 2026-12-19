#!/bin/sh
# Cambia la version de los archivos CSS y JS para que el navegador
# baje los cambios de inmediato en vez de usar su copia guardada.
# Ejecutar cada vez que edites content.js, main.js o style.css.
V=$(date +%Y%m%d%H%M)
sed -i -E "s|(assets/css/style\.css)(\?v=[0-9]+)?|\1?v=$V|g" index.html
sed -i -E "s|(assets/js/content\.js)(\?v=[0-9]+)?|\1?v=$V|g" index.html
sed -i -E "s|(assets/js/main\.js)(\?v=[0-9]+)?|\1?v=$V|g" index.html
echo "Version actualizada a $V"
