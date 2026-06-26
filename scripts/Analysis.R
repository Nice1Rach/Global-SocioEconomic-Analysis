# ---------------------------------------------------------------
# Global Socio-Economic Analysis Using R
# Author: Rachel Heke
#
# Purpose:
# Analyse relationships between GDP per capita, happiness scores,
# and selected socio-economic indicators using public global data.
# ----------------------------------------------------------------

# ---------
# 1. Setup
# ---------
library(dplyr)
library(ggplot2)
library(Amelia)

DATA_DIR <- "data"
IMAGE_DIR <- "images"
RESULTS_DIR <- "results"

dir.create(IMAGE_DIR, showWarnings = FALSE)
dir.create(RESULTS_DIR, showWarnings = FALSE)

# --------------------
# 2. Helper Functions
# --------------------
clean_column_names <- function(data) {
  names(data) <- gsub(" ", ".", names(data))
  names(data) <- gsub("\\(|\\)", "", names(data))
  names(data) <- gsub("%", "Percent", names(data))
  return(data)
}

save_model_summary <- function(model, filename) {
  capture.output(
    summary(model),
    file = file.path(RESULTS_DIR, filename)
  )
}

save_csv <- function(data, filename) {
  write.csv(
    data,
    file.path(RESULTS_DIR, filename),
    row.names = FALSE
  )
}

# -------------
# 3. Load Data
# -------------
countries <- read.csv(file.path(DATA_DIR, "Countries.csv"))
regions <- read.csv(file.path(DATA_DIR, "Region.csv"))
world_data <- read.csv(file.path(DATA_DIR, "world_data_2023.csv"))
whr2023 <- read.csv(file.path(DATA_DIR, "WHR2023.csv"))

# --------------
# 4. Clean Data
# --------------
countries <- clean_column_names(countries)
regions <- clean_column_names(regions)
world_data <- clean_column_names(world_data)
whr2023 <- clean_column_names(whr2023)

countries <- countries %>%
  distinct(Country.Name, .keep_all = TRUE)

regions <- regions %>%
  distinct(Country, .keep_all = TRUE)

world_data <- world_data %>%
  distinct(Country, .keep_all = TRUE)

whr2023 <- whr2023 %>%
  distinct(Country.name, .keep_all = TRUE)

# ------------------
# 5. Merge Datasets
# ------------------
happiness_data <- merge(
  countries,
  regions,
  by.x = "Country.Name",
  by.y = "Country",
  all.x = TRUE
)

world_merged <- merge(
  countries,
  world_data,
  by.x = "Country.Name",
  by.y = "Country",
  all.x = TRUE
)

analysis_data <- world_merged %>%
  left_join(
    whr2023 %>%
      select(Country.name, Social.support),
    by = c("Country.Name" = "Country.name")
  ) %>%
  left_join(
    happiness_data %>%
      select(Country.Name, Happiness.Score, Freedom, Region),
    by = "Country.Name"
  ) %>%
  distinct()

# -------------------------
# 6. Missing Value Summary
# -------------------------
missing_summary <- data.frame(
  Column = names(analysis_data),
  Missing_Values = sapply(analysis_data, function(x) sum(is.na(x)))
)

save_csv(missing_summary, "missing_values_summary.csv")

png(
  filename = file.path(IMAGE_DIR, "missing_values_map.png"),
  width = 1000,
  height = 700
)

missmap(
  analysis_data,
  main = "Missing Values Map",
  col = c("yellow", "black"),
  legend = FALSE
)

dev.off()

# ----------------------
# 7. Summary Statistics
# ----------------------
capture.output(
  summary(analysis_data),
  file = file.path(RESULTS_DIR, "summary_statistics.txt")
)

save_csv(analysis_data, "cleaned_analysis_dataset.csv")

# ----------------------------------
# 8. Prepare Data for Visualisation
# ----------------------------------
plot_data <- analysis_data %>%
  filter(
    !is.na(GDP.Per.Capita),
    !is.na(Happiness.Score),
    !is.na(Region)
  )

regional_averages <- analysis_data %>%
  filter(!is.na(Region)) %>%
  group_by(Region) %>%
  summarise(
    Average_GDP = mean(GDP.Per.Capita, na.rm = TRUE),
    Average_Happiness = mean(Happiness.Score, na.rm = TRUE),
    .groups = "drop"
  ) %>%
  filter(
    !is.na(Average_GDP),
    !is.na(Average_Happiness)
  )

save_csv(regional_averages, "regional_averages.csv")

# ------------------
# 9. Visualisations
# ------------------
gdp_happiness_plot <- ggplot(
  plot_data,
  aes(
    x = GDP.Per.Capita,
    y = Happiness.Score,
    color = Region
  )
) +
  geom_point(size = 3, alpha = 0.8) +
  geom_smooth(method = "lm", se = TRUE, color = "black") +
  theme_minimal() +
  labs(
    title = "GDP per Capita vs Happiness Score",
    subtitle = "Relationship between national income and reported happiness",
    x = "GDP per Capita",
    y = "Happiness Score",
    color = "Region"
  )

ggsave(
  filename = file.path(IMAGE_DIR, "gdp_vs_happiness.png"),
  plot = gdp_happiness_plot,
  width = 10,
  height = 6
)

average_gdp_plot <- ggplot(
  regional_averages,
  aes(
    x = reorder(Region, Average_GDP),
    y = Average_GDP,
    fill = Region
  )
) +
  geom_col(show.legend = FALSE) +
  coord_flip() +
  theme_minimal() +
  labs(
    title = "Average GDP per Capita by Region",
    x = "Region",
    y = "Average GDP per Capita"
  )

ggsave(
  filename = file.path(IMAGE_DIR, "average_gdp_by_region.png"),
  plot = average_gdp_plot,
  width = 10,
  height = 6
)

average_happiness_plot <- ggplot(
  regional_averages,
  aes(
    x = reorder(Region, Average_Happiness),
    y = Average_Happiness,
    fill = Region
  )
) +
  geom_col(show.legend = FALSE) +
  coord_flip() +
  theme_minimal() +
  labs(
    title = "Average Happiness Score by Region",
    x = "Region",
    y = "Average Happiness Score"
  )

ggsave(
  filename = file.path(IMAGE_DIR, "average_happiness_by_region.png"),
  plot = average_happiness_plot,
  width = 10,
  height = 6
)

# -------------------------
# 10. Regression Modelling
# -------------------------
simple_regression_data <- analysis_data %>%
  filter(
    !is.na(Happiness.Score),
    !is.na(GDP.Per.Capita)
  )

simple_model <- lm(
  Happiness.Score ~ GDP.Per.Capita,
  data = simple_regression_data
)

save_model_summary(
  simple_model,
  "simple_linear_regression_summary.txt"
)

multiple_regression_data <- analysis_data %>%
  filter(
    !is.na(Happiness.Score),
    !is.na(GDP.Per.Capita),
    !is.na(Life.expectancy),
    !is.na(Freedom),
    !is.na(Social.support)
  )

multiple_model <- lm(
  Happiness.Score ~ GDP.Per.Capita + Life.expectancy + Freedom + Social.support,
  data = multiple_regression_data
)

save_model_summary(
  multiple_model,
  "multiple_regression_summary.txt"
)

# ------------------------------
# 11. Export Model Coefficients
# ------------------------------
simple_coefficients <- as.data.frame(summary(simple_model)$coefficients)
multiple_coefficients <- as.data.frame(summary(multiple_model)$coefficients)

save_csv(simple_coefficients, "simple_model_coefficients.csv")
save_csv(multiple_coefficients, "multiple_model_coefficients.csv")

# -----------------------
# 12. Completion Message
# -----------------------
print("Analysis complete. Outputs saved to images/ and results/ folders.")