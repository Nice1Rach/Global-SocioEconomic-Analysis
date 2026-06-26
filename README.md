# Global Socio-Economic Analysis Using R

## Overview

This project analyses the relationship between national happiness and socio-economic indicators using publicly available global datasets. The main focus is to investigate whether **GDP per capita** is associated with **happiness scores**, while also considering additional factors such as life expectancy, freedom, and social support.

The analysis was completed in **R** and includes data cleaning, dataset merging, exploratory data analysis, visualisation, and regression modelling.

---

## Key Features

* Data loading and preprocessing
* Cleaning and standardising column names
* Merging multiple country-level datasets
* Missing value analysis
* Exploratory Data Analysis (EDA)
* Regional comparison of GDP and happiness
* Simple linear regression
* Multiple regression analysis
* Exported plots and model results

---

## Technologies Used

* R
* dplyr
* ggplot2
* Amelia
* stats

---

## Datasets

The project uses the following datasets:

* `Countries.csv`
* `Region.csv`
* `WHR2023.csv`
* `world_data_2023.csv`

These datasets contain country-level socio-economic, regional, and happiness-related indicators.

---

## Project Structure

```text
Global-SocioEconomic-Analysis/
│
├── README.md
│
├── data/
│   ├── Countries.csv
│   ├── Region.csv
│   ├── WHR2023.csv
│   └── world_data_2023.csv
│
├── scripts/
│   └── Analysis.R
│
├── images/
│   ├── gdp_vs_happiness.png
│   ├── average_gdp_by_region.png
│   ├── average_happiness_by_region.png
│   └── missing_values_map.png
│
└── results/
    ├── cleaned_analysis_dataset.csv
    ├── missing_values_summary.csv
    ├── regional_averages.csv
    ├── summary_statistics.txt
    ├── simple_linear_regression_summary.txt
    ├── multiple_regression_summary.txt
    ├── simple_model_coefficients.csv
    └── multiple_model_coefficients.csv
```

---

## Analysis Workflow

1. Load global socio-economic datasets
2. Clean and standardise column names
3. Remove duplicate country records
4. Merge datasets into a single analysis dataset
5. Identify and summarise missing values
6. Create visualisations for GDP, happiness, and regional trends
7. Build a simple linear regression model
8. Build a multiple regression model using additional predictors
9. Export plots, summaries, and model coefficients

---

## Visualisations

The analysis generates several visual outputs:

### GDP per Capita vs Happiness Score

Shows the relationship between national income and happiness score, with a fitted regression line.

![GDP per Capita vs Happiness Score](images/gdp_vs_happiness.png)

### Average GDP per Capita by Region

Compares average GDP per capita across global regions.

![Average GDP by Region](images/average_gdp_by_region.png)

### Average Happiness Score by Region

Compares average happiness scores across global regions.

![Average Happiness by Region](images/average_happiness_by_region.png)

---

## Modelling Approach

Two regression models were created:

### Simple Linear Regression

The first model analyses the relationship between:

```text
Happiness Score ~ GDP per Capita
```

### Multiple Regression

The second model includes additional socio-economic predictors:

```text
Happiness Score ~ GDP per Capita + Life Expectancy + Freedom + Social Support
```

This allows the analysis to examine whether happiness is associated with economic prosperity alone or influenced by multiple social and economic factors.

---

## Key Findings

The analysis found a positive relationship between **GDP per capita** and **happiness scores**, suggesting that countries with higher economic prosperity tend to report higher happiness levels.

The multiple regression model also highlights the importance of broader socio-economic indicators, including life expectancy, freedom, and social support. This suggests that national happiness is influenced by more than income alone.

---

## How to Run the Project

1. Clone the repository:

```bash
git clone https://github.com/Nice1Rach/Global-SocioEconomic-Analysis.git
```

2. Open the project folder in RStudio.

3. Install the required R packages:

```r
install.packages(c("dplyr", "ggplot2", "Amelia"))
```

4. Run the analysis script:

```r
source("scripts/Rcode_Source_File.R")
```

5. Outputs will be saved automatically to:

```text
images/
results/
```

---

## Skills Demonstrated

* Data cleaning
* Data wrangling
* Exploratory Data Analysis
* Statistical analysis
* Regression modelling
* Data visualisation
* Missing value analysis
* R programming
* GitHub project organisation

---

## Future Improvements

Future improvements could include:

* Adding more recent happiness datasets
* Expanding the analysis across multiple years
* Including environmental and cultural indicators
* Building an interactive dashboard
* Applying machine learning models for prediction

---

## Author

**Rachel Heke**
Bachelor of Software Engineering, Artificial Intelligence
Media Design School, Auckland

GitHub: [Nice1Rach](https://github.com/Nice1Rach)
