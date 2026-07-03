# Banco Aurum · Dashboard de Recursos Humanos (Power BI)

Proyecto Power BI (formato **PBIP**) con datos sintéticos de una banca ficticia mexicana: ~1,530 empleados activos, 3 años de historia (jul 2023 – jun 2026).

## Cómo abrirlo

1. Abre **Power BI Desktop** (versión 2023 o posterior).
2. Si es una versión anterior a mediados de 2024: Archivo → Opciones → Características en versión preliminar → activa **"Power BI Project (.pbip)"** y reinicia.
3. Doble clic en `Banco Aurum RH.pbip` (o Archivo → Abrir).
4. Los datos van embebidos en el modelo — no necesitas conectar nada. Si algún visual aparece vacío, presiona **Actualizar**.
5. Para obtener un `.pbix`: Archivo → Guardar como → .pbix.

## Contenido

**4 páginas:** Resumen Ejecutivo · Rotación y Retención · Talento y Demografía · Clima y Ausentismo.

**Modelo (estrella):** Empleados (2,387 filas), Ausentismo, Encuesta de clima, eNPS, DimDepartamento y DimFecha (calculada). 18 medidas DAX: Headcount puntual, rotación anualizada, % bajas voluntarias, eNPS, ausentismo %, masa salarial, etc.

**Storytelling:** pico de rotación de 25% en 2024 → programa «Retención Aurum» (Q1 2025) → rotación de un dígito alto y eNPS de +4 a +25 en 2026. Focos rojos: Banca Digital, Atención a Clientes y Tecnología.

**Tema:** paleta corporativa navy `#14213D` / oro `#C9A227`, tarjetas con bordes redondeados y fondo gris claro.

`datos_fuente/` contiene los CSV originales por si quieres reconstruir o auditar los datos. Todos los nombres y cifras son ficticios.
