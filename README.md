# 📊 Banco Aurum · HR Analytics Dashboard (Power BI)

Dashboard ejecutivo de Recursos Humanos para una institución bancaria ficticia mexicana, construido en formato **PBIP** (Power BI Project) — 100% versionable en Git.

![Resumen Ejecutivo](docs/resumen-ejecutivo.png)
<!-- Guarda tus capturas de pantalla en docs/ con estos nombres:
     resumen-ejecutivo.png, rotacion-retencion.png, talento-demografia.png, clima-ausentismo.png -->

## 🎯 El caso

Banco Aurum (~1,530 empleados, 6 ciudades) enfrentó en 2024 un pico de rotación del **25% anual**, concentrado en Banca Digital, Atención a Clientes y Tecnología, con 72% de salidas voluntarias. El programa **«Retención Aurum»** (Q1 2025) la redujo a un dígito alto, mientras el eNPS pasó de **+4 a +25**. El dashboard cuenta esa historia en 4 páginas.

## 📄 Páginas

| Página | Contenido |
|---|---|
| **Resumen Ejecutivo** | KPIs de plantilla, evolución del headcount, altas vs. bajas, distribución por departamento, género y ubicación |
| **Rotación y Retención** | Rotación mensual y anualizada, bajas por tipo y motivo, detalle por departamento |
| **Talento y Demografía** | Pirámide de edad, antigüedad, estructura por nivel, equidad de género, salarios |
| **Clima y Ausentismo** | eNPS trimestral, clima por dimensión, ausentismo mensual y por departamento |

## 🛠️ Aspectos técnicos

- **Modelo en estrella:** tabla de empleados (2,387 filas, 3 años de historia) + hechos agregados de ausentismo, clima y eNPS + dimensiones de fecha (calculada en DAX) y departamento.
- **18 medidas DAX**, incluyendo headcount puntual (point-in-time sin depender de relaciones activas), rotación anualizada, % de bajas voluntarias y eNPS.
- **Datos embebidos** en el modelo (estilo *Enter Data*, comprimidos): el proyecto abre sin configurar fuentes. Los CSV originales están en `datos_fuente/`.
- **Tema corporativo** JSON (navy `#14213D` / oro `#C9A227`) aplicado a todo el reporte.
- Todo el proyecto fue **generado programáticamente** (Python → TMSL + JSON de reporte).

## 🚀 Cómo abrirlo

1. Power BI Desktop actualizado (si tu versión lo pide: Opciones → Características en versión preliminar → *Power BI Project (.pbip)*).
2. Abre `Banco Aurum RH.pbip`.
3. Si algún visual aparece vacío, presiona **Actualizar**.

## ⚠️ Nota

Todos los datos, nombres y cifras son sintéticos, generados con fines de demostración.
