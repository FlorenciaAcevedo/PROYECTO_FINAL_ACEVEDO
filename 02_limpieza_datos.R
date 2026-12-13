# ==========================================
# PROYECTO FINAL
# Analisis economico de Paraguay
# 02 - Limpieza de datos
# ==========================================

# 1. Cargar paquetes
library(tidyverse)

# 2. Importar datos originales
pib <- read_csv("data/raw/pib_paraguay.csv")
desempleo <- read_csv("data/raw/desempleo_paraguay.csv")

# 3. Limpieza de texto mediante regex
pib <- pib %>%
  mutate(
    country = str_replace_all(country, "^\\s+|\\s+$", "")
  )

# 4. Estandarizacion temporal
pib <- pib %>%
  mutate(year = as.integer(year))

desempleo <- desempleo %>%
  mutate(anio = as.integer(anio))

# 5. Seleccionar y renombrar variables
pib_limpio <- pib %>%
  transmute(
    anio = year,
    crecimiento_pib = NY.GDP.MKTP.KD.ZG
  ) %>%
  arrange(anio)

# 6. Verificar valores faltantes
colSums(is.na(pib_limpio))
colSums(is.na(desempleo))

# 7. Verificar años duplicados
anyDuplicated(pib_limpio$anio)
anyDuplicated(desempleo$anio)

# 8. Explorar estructura de los datos
glimpse(pib_limpio)
glimpse(desempleo)

# 9. Guardar bases limpias
dir.create("data/processed", recursive = TRUE,
           showWarnings = FALSE)

write_csv(
  pib_limpio,
  "data/processed/pib_paraguay_limpio.csv"
)

write_csv(
  desempleo,
  "data/processed/desempleo_paraguay_limpio.csv"
)