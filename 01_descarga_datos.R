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

pib <- readr::read_csv("data/raw/pib_paraguay.csv")

View(pib)
summary(pib$NY.GDP.MKTP.KD.ZG)

library(dplyr)

pib_limpio <- pib %>%
  transmute(
    anio = as.integer(year),
    crecimiento_pib = NY.GDP.MKTP.KD.ZG
  ) %>%
  arrange(anio)

glimpse(pib_limpio)
write_csv(pib_limpio, "data/processed/pib_paraguay_limpio.csv")
file.exists("data/processed/pib_paraguay_limpio.csv")

desempleo <- tibble(
  anio = 2015:2024,
  tasa_desempleo = c(
    5.2, 6.0, 5.1, 5.6, 5.7,
    7.0, 6.8, 6.8, 5.9, 5.7
  )
)

print(desempleo)

write_csv(
  desempleo,
  "data/raw/desempleo_paraguay.csv"
)
file.exists("data/raw/desempleo_paraguay.csv")

base_completa <- pib_limpio %>%
  inner_join(desempleo, by = "anio") %>%
  arrange(anio)

print(base_completa)
write_csv(
  base_completa,
  "data/processed/base_completa.csv"
)
file.exists("data/processed/base_completa.csv")

cor(
  base_completa$crecimiento_pib,
  base_completa$tasa_desempleo,
  method = "pearson"
)

## El análisis de correlación de Pearson entre el crecimiento del 
## Producto Interno Bruto y la tasa de desempleo de Paraguay, durante el
## período 2015–2024, arrojó un coeficiente de -0,4871. Este resultado 
## evidencia una relación lineal negativa moderada entre ambas variables.
## Esto sugiere que, durante el período estudiado, mayores tasas de 
## crecimiento económico tendieron a asociarse con menores niveles de 
## desempleo.

library(ggplot2)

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

## El gráfico de dispersión muestra la relación entre el crecimiento 
## económico y la tasa de desempleo en Paraguay durante el período 
## 2015–2024. La línea de tendencia presenta una pendiente negativa, 
## lo que indica que, en general, los años con mayor crecimiento del 
## PIB tendieron a presentar menores tasas de desempleo. Esta relación 
## coincide con el coeficiente de correlación de Pearson obtenido.

library(tidyr)

base_larga <- base_completa %>%
  pivot_longer(
    cols = c(crecimiento_pib, tasa_desempleo),
    names_to = "indicador",
    values_to = "valor"
  )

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
  theme_minimal()

summary(base_completa$crecimiento_pib)
summary(base_completa$tasa_desempleo)
sd(base_completa$crecimiento_pib)
sd(base_completa$tasa_desempleo)

## Durante el período 2015–2024, Paraguay presentó un crecimiento económico 
## promedio del 2,79 %, mientras que la tasa de desempleo promedio fue del 
## 5,98 %.

## El crecimiento del PIB presentó una mayor variabilidad, con una desviación 
## estándar de 2,33 puntos porcentuales, frente a los 0,67 puntos porcentuales 
## de la tasa de desempleo.

## Asimismo, la correlación de Pearson de -0,487 indica una relación negativa
## moderada entre ambas variables. Sin embargo, esto no permite establecer una 
## relación causal, especialmente considerando que la muestra comprende 
## únicamente diez observaciones anuales.

dir.create("data/processed", recursive = TRUE,
           showWarnings = FALSE)

write.csv(base_completa,
          "data/processed/base_completa.csv",
          row.names = FALSE)
head(pib)
head(desempleo)
library(dplyr)
library(stringr)

pib <- pib %>%
  mutate(country = str_replace_all(country, "^\\s+|\\s+$", ""))
pib <- pib %>%
  mutate(year = as.integer(year))

desempleo <- desempleo %>%
  mutate(anio = as.integer(anio))
str(pib)
str(desempleo)