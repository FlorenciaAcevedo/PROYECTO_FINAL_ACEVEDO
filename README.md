# Análisis económico de Paraguay (2015-2024)

## Autora
Florencia Acevedo

## Descripción del proyecto

Este proyecto analiza la relación entre el crecimiento
del Producto Interno Bruto (PIB) y la tasa de desempleo
en Paraguay durante el período 2015-2024.

## Objetivo

Identificar la relación entre el crecimiento económico
y el desempleo mediante herramientas de análisis
estadístico y visualización de datos en R.

## Fuentes de datos

- PIB: Banco Mundial, API mediante el paquete WDI.
- Desempleo: serie ingresada manualmente, cuya fuente
  original está pendiente de verificación.

## Herramientas utilizadas

- R y RStudio
- Git y GitHub
- R Markdown
- tidyverse
- WDI
- ggplot2
- dplyr
- tidyr
- stringr

## Estructura del proyecto

- 01_descarga_datos.R: adquisición de datos.
- 02_limpieza_datos.R: limpieza y transformación.
- 03_union_datos.R: integración de las bases.
- 04_analisis.R: análisis estadístico.
- 05_visualizacion.R: elaboración de gráficos.
- data/raw/: datos originales.
- data/processed/: datos procesados.
- informe_final.Rmd: código del informe.
- informe_final.html: informe compilado.

## Reproducibilidad

Abrir el proyecto en RStudio, instalar los paquetes
necesarios y ejecutar los scripts del 01 al 05 en orden.

Posteriormente, abrir informe_final.Rmd y presionar Knit
para generar el informe en formato HTML.

## Resultados preliminares

- Crecimiento promedio del PIB: 2,79%.
- Tasa de desempleo promedio: 5,98%.
- Correlación de Pearson: -0,4871.

Los resultados sugieren una relación lineal negativa
moderada entre ambas variables, sin implicar causalidad.
Estos resultados están sujetos a la verificación de
la fuente de desempleo.