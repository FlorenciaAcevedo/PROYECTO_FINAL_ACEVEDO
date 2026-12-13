# ==========================================
# PROYECTO FINAL
# Analisis economico de Paraguay
# 05 - Visualizacion de datos
# ==========================================

# 1. Cargar paquetes
library(tidyverse)

# 2. Importar base consolidada
base_completa <- read_csv(
  "data/processed/base_completa.csv"
)

# 3. Grafico de dispersion
ggplot(base_completa,
       aes(x = crecimiento_pib,
           y = tasa_desempleo)) +
  geom_point(size = 3) +
  geom_smooth(method = "lm", se = FALSE) +
  labs(
    title = "Relación entre crecimiento del PIB y desempleo",
    subtitle = "Paraguay, 2015–2024",
    x = "Crecimiento del PIB (%)",
    y = "Tasa de desempleo (%)"
  ) +
  theme_minimal()

# 4. Transformar datos a formato largo
base_larga <- base_completa %>%
  pivot_longer(
    cols = c(crecimiento_pib, tasa_desempleo),
    names_to = "indicador",
    values_to = "valor"
  )

# 5. Grafico de evolucion temporal
ggplot(base_larga, aes(x = anio, y = valor)) +
  geom_line(linewidth = 1) +
  geom_point(size = 2) +
  facet_wrap(~indicador, scales = "free_y") +
  scale_x_continuous(breaks = 2015:2024) +
  labs(
    title = "Evolución del PIB y el desempleo en Paraguay",
    subtitle = "Período 2015–2024",
    x = "Año",
    y = "Porcentaje"
  ) +
  theme_minimal() +
  theme(
    axis.text.x = element_text(angle = 45, hjust = 1)
  )