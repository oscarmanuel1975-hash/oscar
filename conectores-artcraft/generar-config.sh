#!/usr/bin/env bash
# Genera un .mcp.json con los conectores MCP de las apps Craft instaladas.
# Uso: ./generar-config.sh CARPETA_DE_TRABAJO [SALIDA]
# Solo registra las apps cuyo "<app>-cli" encuentra en el PATH, con ruta absoluta.
set -euo pipefail

if [ $# -lt 1 ]; then
  echo "Uso: $0 CARPETA_DE_TRABAJO [SALIDA.json]" >&2
  exit 2
fi
TRABAJO="$(cd "$1" && pwd)"
SALIDA="${2:-.mcp.json}"

python3 - "$TRABAJO" "$SALIDA" <<'PY'
import json, shutil, sys

trabajo, salida = sys.argv[1], sys.argv[2]

# Apps con servidor MCP documentado en su repositorio oficial.
# PhotoCraft exige carpetas de lectura y escritura. FilmCraft, en modo
# headless, todavia no confina el acceso a carpetas (segun su README).
apps = {
    "photocraft": ["mcp", "--headless",
                   "--automation-read-root", trabajo,
                   "--automation-write-root", trabajo],
    "filmcraft": ["mcp", "--headless"],
}

servidores, faltan = {}, []
for nombre, args in apps.items():
    ruta = shutil.which(nombre + "-cli")
    if ruta:
        servidores[nombre] = {"command": ruta, "args": args}
    else:
        faltan.append(nombre + "-cli")

with open(salida, "w", encoding="utf-8") as f:
    json.dump({"mcpServers": servidores}, f, indent=2)
    f.write("\n")

print(f"Escrito {salida} con {len(servidores)} conector(es): {', '.join(servidores) or 'ninguno'}")
if faltan:
    print("No encontrados en el PATH: " + ", ".join(faltan), file=sys.stderr)
PY
