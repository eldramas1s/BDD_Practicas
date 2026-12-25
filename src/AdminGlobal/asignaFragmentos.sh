#!/bin/bash

if [ $# -ne 1 ]; then
    echo "Uso: $0 <hotel1|hotel2|hotel3|hotel4>"
    exit 1
fi

LOCALIDAD="$1"
NUM_LOCALIDAD="${LOCALIDAD#hotel}"

SALIDA_CREA="./AdminGlobal/creacion/creacionHotel${NUM_LOCALIDAD}.sql"
SALIDA_DROP_TAB="./AdminGlobal/creacion/borradoHotel${NUM_LOCALIDAD}.sql"
SALIDA_TRIG="./AdminGlobal/disparadores/disparadoresHotel${NUM_LOCALIDAD}.sql"
SALIDA_DROP_TRIG="./AdminGlobal/disparadores/borradoDisparadoresHotel${NUM_LOCALIDAD}.sql"
SALIDA_VISTAS="./AdminGlobal/vistas/vistas.sql"
SALIDA_DROP_VISTAS="./AdminGlobal/vistas/borradoVistas.sql"

# Asegura que existen los directorios de salida
mkdir -p ./AdminGlobal/creacion ./AdminGlobal/disparadores ./AdminGlobal/vistas

# Definición de los fragmentos en orden de dependencias
case "$LOCALIDAD" in
    hotel1)
        # Granada (Jaén=5, Granada=8, Proveedor/Producir=1, Articulo y Cliente)
        FRAGMENTOS=(
            "Articulo"
            "Proveedor1"
            "Producir1"
            "Hotel5" "Hotel8"
            "Trabajar5" "Trabajar8"
            "Empleado5" "Empleado8"
            "Cliente"
            "Reservar5" "Reservar8"
            "Suministrar5" "Suministrar8"
        )
        ;;
    hotel2)
        # Málaga (Almería=1, Málaga=7, Proveedor/Producir=1, Articulo)
        FRAGMENTOS=(
            "Articulo"
            "Proveedor1"
            "Producir1"
            "Hotel1" "Hotel7"
            "Trabajar1" "Trabajar7"
            "Empleado1" "Empleado7"
            "Reservar1" "Reservar7"
            "Suministrar1" "Suministrar7"
        )
        ;;
    hotel3)
        # Sevilla (Córdoba=3, Sevilla=6, Proveedor/Producir=2, Articulo)
        FRAGMENTOS=(
            "Articulo"
            "Proveedor2"
            "Producir2"
            "Hotel3" "Hotel6"
            "Trabajar3" "Trabajar6"
            "Empleado3" "Empleado6"
            "Reservar3" "Reservar6"
            "Suministrar3" "Suministrar6"
        )
        ;;
    hotel4)
        # Cádiz (Cádiz=2, Huelva=4, Proveedor/Producir=2, Articulo)
        FRAGMENTOS=(
            "Articulo"
            "Proveedor2"
            "Producir2"
            "Hotel2" "Hotel4"
            "Trabajar2" "Trabajar4"
            "Empleado2" "Empleado4"
            "Reservar2" "Reservar4"
            "Suministrar2" "Suministrar4"
        )
        ;;
    *)
        echo "Error: Localidad no válida '$LOCALIDAD'. Usa: hotel1, hotel2, hotel3 o hotel4."
        exit 1
        ;;
esac

# Archivos SQL fuente en la carpeta padre (excluyendo los generados para no leerlos en bucle)
ARCHIVOS_SQL=$(find .. -type f -name "*.sql" \
    ! -name "creacionHotel*.sql" \
    ! -name "borradoHotel*.sql" \
    ! -name "disparadoresHotel*.sql" \
    ! -name "borradoDisparadoresHotel*.sql" \
    ! -name "borrarTablasGlobales.sql" \
    ! -name "vistas.sql" \
    ! -name "borradoVistas.sql")

# Cabeceras
cat <<EOF > "$SALIDA_CREA"
-- =========================================================================
-- CREACIÓN DE TABLAS Y CLAVES AJENAS PARA: $LOCALIDAD
-- Fecha: $(date)
-- =========================================================================

EOF

cat <<EOF > "$SALIDA_DROP_TAB"
-- =========================================================================
-- BORRADO DE TABLAS (FRAGMENTOS) PARA: $LOCALIDAD
-- Orden inverso + CASCADE CONSTRAINTS (NO borra las vistas globales)
-- Fecha: $(date)
-- =========================================================================

EOF

cat <<EOF > "$SALIDA_TRIG"
-- =========================================================================
-- CREACIÓN DE DISPARADORES (TRIGGERS) PARA: $LOCALIDAD
-- Fecha: $(date)
-- =========================================================================

EOF

cat <<EOF > "$SALIDA_DROP_TRIG"
-- =========================================================================
-- BORRADO DE DISPARADORES (TRIGGERS) PARA: $LOCALIDAD
-- Fecha: $(date)
-- =========================================================================

EOF

cat <<EOF > "$SALIDA_VISTAS"
-- =========================================================================
-- VISTAS GLOBALES RECOPILADAS (vistas.sql general)
-- Fecha: $(date)
-- =========================================================================

EOF

cat <<EOF > "$SALIDA_DROP_VISTAS"
-- =========================================================================
-- BORRADO DE VISTAS GLOBALES (borradoVistas.sql)
-- Fecha: $(date)
-- =========================================================================

EOF

# -------------------------------------------------------------------------
# 1) CREACIÓN DE TABLAS (CREATE TABLE)
# -------------------------------------------------------------------------
echo "1) Extrayendo CREATE TABLE para $LOCALIDAD..."
for frag in "${FRAGMENTOS[@]}"; do
    for archivo in $ARCHIVOS_SQL; do
        bloque=$(awk -v t="$frag" '
            BEGIN { IGNORECASE = 1; in_block = 0 }
            $0 ~ "^[[:space:]]*CREATE[[:space:]]+TABLE[[:space:]]+" t "([[:space:]]|\\(|$)" { in_block = 1 }
            in_block {
                print
                if ($0 ~ /;[[:space:]]*$/) exit
            }
        ' "$archivo")

        if [ -n "$bloque" ]; then
            echo "-- >>> CREATE TABLE $frag (desde $archivo)" >> "$SALIDA_CREA"
            echo "$bloque" >> "$SALIDA_CREA"
            echo "" >> "$SALIDA_CREA"
            echo "  [OK] CREATE TABLE $frag"
            break
        fi
    done
done

# -------------------------------------------------------------------------
# 2) CLAVES AJENAS (ALTER TABLE)
# -------------------------------------------------------------------------
echo "" >> "$SALIDA_CREA"
echo "-- =========================================================================" >> "$SALIDA_CREA"
echo "-- CLAVES AJENAS / ALTER TABLE" >> "$SALIDA_CREA"
echo "-- =========================================================================" >> "$SALIDA_CREA"

echo "2) Extrayendo ALTER TABLE para $LOCALIDAD..."
for frag in "${FRAGMENTOS[@]}"; do
    for archivo in $ARCHIVOS_SQL; do
        alters=$(grep -iE "^[[:space:]]*ALTER[[:space:]]+TABLE[[:space:]]+${frag}\b" "$archivo")
        if [ -n "$alters" ]; then
            echo "-- >>> ALTER TABLE $frag (desde $archivo)" >> "$SALIDA_CREA"
            echo "$alters" >> "$SALIDA_CREA"
            echo "" >> "$SALIDA_CREA"
            echo "  [OK] ALTER TABLE $frag"
        fi
    done
done

# -------------------------------------------------------------------------
# 3) BORRADO DE TABLAS (DROP TABLE en orden inverso)
# -------------------------------------------------------------------------
echo "3) Generando script de borrado de tablas para $LOCALIDAD..."
for (( i=${#FRAGMENTOS[@]}-1; i>=0; i-- )); do
    frag="${FRAGMENTOS[i]}"
    echo "DROP TABLE $frag CASCADE CONSTRAINTS;" >> "$SALIDA_DROP_TAB"
done

# -------------------------------------------------------------------------
# 4) DISPARADORES (CREATE TRIGGER) Y SU BORRADO (DROP TRIGGER)
# -------------------------------------------------------------------------
echo "4) Extrayendo TRIGGERS y generando su borrado para $LOCALIDAD..."
for frag in "${FRAGMENTOS[@]}"; do
    for archivo in $ARCHIVOS_SQL; do
        triggers=$(awk -v t="$frag" '
            BEGIN { IGNORECASE = 1; buf = ""; in_trig = 0; match_table = 0 }
            $0 ~ "^[[:space:]]*CREATE[[:space:]]+(OR[[:space:]]+REPLACE[[:space:]]+)?TRIGGER[[:space:]]+" {
                in_trig = 1
                match_table = 0
                buf = $0 "\n"
                if ($0 ~ "ON[[:space:]]+" t "([[:space:]]|$)") match_table = 1
                next
            }
            in_trig {
                buf = buf $0 "\n"
                if ($0 ~ "(^|[[:space:]])ON[[:space:]]+" t "([[:space:]]|$)") {
                    match_table = 1
                }
                if ($0 ~ /^[[:space:]]*\/[[:space:]]*$/) {
                    if (match_table) print buf
                    in_trig = 0
                    buf = ""
                    match_table = 0
                }
            }
        ' "$archivo")

        if [ -n "$triggers" ]; then
            echo "-- >>> TRIGGERS sobre $frag (desde $archivo)" >> "$SALIDA_TRIG"
            echo "$triggers" >> "$SALIDA_TRIG"
            echo "" >> "$SALIDA_TRIG"

            echo "$triggers" | grep -iE "^[[:space:]]*CREATE[[:space:]]+(OR[[:space:]]+REPLACE[[:space:]]+)?TRIGGER[[:space:]]+" | \
                awk '{print $NF}' | while read -r trig_name; do
                    echo "DROP TRIGGER ${trig_name};" >> "$SALIDA_DROP_TRIG"
                    echo "  [OK] TRIGGER $trig_name (sobre $frag)"
                done
        fi
    done
done

# -------------------------------------------------------------------------
# 5) VISTAS GLOBALES (Recopilar vista.sql y generar DROP VIEW)
# -------------------------------------------------------------------------
echo "5) Recopilando archivos vista.sql en $SALIDA_VISTAS y generando $SALIDA_DROP_VISTAS..."
ARCHIVOS_VISTAS=$(find .. -type f -iname "vista.sql" | sort)

if [ -n "$ARCHIVOS_VISTAS" ]; then
    for archivo_vista in $ARCHIVOS_VISTAS; do
        echo "-- >>> VISTAS (desde $archivo_vista)" >> "$SALIDA_VISTAS"
        cat "$archivo_vista" >> "$SALIDA_VISTAS"
        echo "" >> "$SALIDA_VISTAS"
        echo "" >> "$SALIDA_VISTAS"
        echo "  [OK] VISTA añadida desde $archivo_vista"

        # Extrae el nombre de cada vista (soporta CREATE VIEW X AS y CREATE OR REPLACE VIEW X AS)
        grep -iE "^[[:space:]]*CREATE[[:space:]]+(OR[[:space:]]+REPLACE[[:space:]]+)?VIEW[[:space:]]+" "$archivo_vista" | \
            sed -E 's/^[[:space:]]*CREATE[[:space:]]+(OR[[:space:]]+REPLACE[[:space:]]+)?VIEW[[:space:]]+([a-zA-Z0-9_.$]+).*/DROP VIEW \2;/I' >> "$SALIDA_DROP_VISTAS"
    done
else
    echo "  [AVISO] No se encontró ningún archivo vista.sql"
fi

echo "-------------------------------------------------------------------------"
echo "Completado para $LOCALIDAD:"
echo "  - Creación de tablas y ALTERs: $SALIDA_CREA"
echo "  - Borrado de tablas:           $SALIDA_DROP_TAB"
echo "  - Creación de disparadores:    $SALIDA_TRIG"
echo "  - Borrado de disparadores:     $SALIDA_DROP_TRIG"
echo "  - Vistas globales:             $SALIDA_VISTAS"
echo "  - Borrado de vistas:           $SALIDA_DROP_VISTAS"