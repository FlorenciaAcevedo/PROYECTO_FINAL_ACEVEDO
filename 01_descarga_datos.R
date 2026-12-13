# ==========================================
# PROYECTO FINAL
# Analisis economico de Paraguay
# Descarga de datos del Banco Mundial
# ==========================================

# 1. Cargar paquetes
library(tidyverse)
library(WDI)

# 2. Descargar datos del crecimiento del PIB
pib <- WDI(
  country = "PY",
  indicator = "NY.GDP.MKTP.KD.ZG",
  start = 2010,
  end = 2024
)

# 3. Explorar los datos
glimpse(pib)

# 4. Ver cantidad de filas
nrow(pib)

# 5. Ver nombres de las columnas
names(pib)

# 6. Guardar los datos originales
write_csv(
  pib,
  "data/raw/pib_paraguay.csv"
)
file.exists("data/raw/pib_paraguay.csv")
