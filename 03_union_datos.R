# ==========================================
# PROYECTO FINAL
# Analisis economico de Paraguay
# 03 - Union de datos
# ==========================================

# 1. Cargar paquetes
library(tidyverse)

# 2. Importar bases limpias
pib_limpio <- read_csv(
  "data/processed/pib_paraguay_limpio.csv"
)

desempleo <- read_csv(
  "data/processed/desempleo_paraguay_limpio.csv"
)

# 3. Unir las bases por año
base_completa <- pib_limpio %>%
  inner_join(desempleo, by = "anio") %>%
  arrange(anio)

# 4. Verificar la base consolidada
print(base_completa)
glimpse(base_completa)
nrow(base_completa)
colSums(is.na(base_completa))
anyDuplicated(base_completa$anio)

# 5. Guardar la base consolidada
write_csv(
  base_completa,
  "data/processed/base_completa.csv"
)