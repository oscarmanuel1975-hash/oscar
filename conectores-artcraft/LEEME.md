# Conectores para las apps de ArtCraft

Cada app de la suite Craft incluye su propio servidor MCP dentro de su herramienta de
línea de comandos (`<app>-cli mcp`). Un cliente MCP, como Claude, lo arranca por entrada
y salida estándar y puede ejecutar los mismos comandos que se usan desde la interfaz.
No hay que instalar nada adicional: basta con registrar el binario.

## Qué cubre este paquete

| Conector | Binario | Para qué sirve |
|---|---|---|
| photocraft | `photocraft-cli` | Edición de imagen, capas, filtros, lotes |
| filmcraft | `filmcraft-cli` | Edición de vídeo, color, sonido, exportación |

Son las dos apps cuya documentación MCP se ha comprobado. El resto de la suite sigue,
según su propia guía de contribución, la misma convención (`<app>-cli mcp`), pero no se
ha verificado app por app. Para añadir otra, copia una entrada de `mcp.ejemplo.json` y
comprueba antes `<app>-cli mcp --help`.

La app principal de ArtCraft (generación con IA) no se ha incluido: en el código
público solo constan endpoints de sesiones MCP en su servicio, sin guía de uso. No
se ha preparado un conector para eso por no inventar una configuración.

## Instalación

1. Instala la app y su CLI desde las versiones oficiales
   (https://getartcraft.com/ o el ArtCraft Launcher). En Linux, los paquetes `.deb` y
   `.rpm` de PhotoCraft instalan `/usr/bin/photocraft-cli`. En macOS el CLI es un
   archivo aparte (`photocraft-cli-<versión>-macos-<arch>.zip`).
2. Comprueba que el binario responde: `photocraft-cli mcp --help`.
3. Genera la configuración indicando tu carpeta de trabajo:

   ```sh
   ./generar-config.sh ~/proyectos/imagenes ~/.mcp.json
   ```

   El script solo registra los CLI que encuentra en el PATH y escribe rutas absolutas,
   porque un cliente MCP no siempre hereda el PATH de tu terminal.
4. Reinicia Claude (o el cliente que uses) para que arranque los servidores.

## Seguridad

- PhotoCraft se niega a arrancar sin carpetas de lectura y escritura, y no abre ni
  guarda nada fuera de ellas. Apunta a una carpeta de trabajo concreta, nunca a tu
  directorio personal.
- FilmCraft en modo `--headless` todavía no limita el acceso a carpetas, según su
  README. Úsalo solo con material que no te importe exponer.
- Las apps están en alfa. Trabaja sobre copias de tus originales.

## Limitaciones

- Estos conectores funcionan en tu ordenador, donde está instalada la app. No
  funcionan desde una sesión en la nube sin esos binarios.
- No se ha ejecutado ninguna app real. El script se probó con un binario simulado y
  el formato de configuración sigue la documentación oficial.

## Fuentes

- https://github.com/storytold/photocraft (README y docs/mcp.md)
- https://github.com/storytold/filmcraft (README y docs/agents.md)
- https://github.com/storytold/craft-launcher
- https://github.com/storytold/artcraft
