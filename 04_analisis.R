# ==========================================
# PROYECTO FINAL
# Analisis economico de Paraguay
# 04 - Analisis estadistico
# ==========================================

# 1. Cargar paquetes
library(tidyverse)

# 2. Importar base consolidada
base_completa <- read_csv(
  "data/processed/base_completa.csv"
)

# 3. Estadisticas descriptivas
summary(base_completa$crecimiento_pib)
summary(base_completa$tasa_desempleo)

# 4. Desviacion estandar
sd(base_completa$crecimiento_pib)
sd(base_completa$tasa_desempleo)

# 5. Correlacion de Pearson
correlacion <- cor(
  base_completa$crecimiento_pib,
  base_completa$tasa_desempleo,
  method = "pearson"
)

print(correlacion)

# 6. Interpretacion de los resultados

# El crecimiento promedio del PIB fue de 2,79%.
# La tasa de desempleo promedio fue de 5,98%.
# El crecimiento del PIB presenta mayor variabilidad.
# La correlacion de Pearson es de -0,4871.
# Existe una relacion lineal negativa moderada.
# La correlacion no implica causalidad.