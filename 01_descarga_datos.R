# ==========================================
# PROYECTO FINAL
# Analisis economico de Paraguay
# 01 - Adquisicion de datos
# ==========================================

# 1. Cargar paquetes
library(tidyverse)
library(WDI)

# 2. Crear carpetas
dir.create("data/raw", recursive = TRUE,
           showWarnings = FALSE)

dir.create("data/processed", recursive = TRUE,
           showWarnings = FALSE)

# 3. Descargar datos del PIB del Banco Mundial
pib <- WDI(
  country = "PY",
  indicator = "NY.GDP.MKTP.KD.ZG",
  start = 2010,
  end = 2024
)

# 4. Explorar los datos
glimpse(pib)
nrow(pib)
names(pib)

# 5. Guardar datos originales del PIB
write_csv(pib, "data/raw/pib_paraguay.csv")

# 6. Incorporar datos de desempleo
# Datos ingresados manualmente.
# Fuente original pendiente de verificar.

desempleo <- tibble(
  anio = 2015:2024,
  tasa_desempleo = c(
    5.2, 6.0, 5.1, 5.6, 5.7,
    7.0, 6.8, 6.8, 5.9, 5.7
  )
)

# 7. Guardar datos de desempleo
write_csv(
  desempleo,
  "data/raw/desempleo_paraguay.csv"
)

# 8. Verificar archivos
file.exists("data/raw/pib_paraguay.csv")
file.exists("data/raw/desempleo_paraguay.csv")