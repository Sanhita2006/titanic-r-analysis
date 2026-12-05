 <div align="center">

# 🚢 TITANIC DATA ANALYSIS

### EXPLORATORY DATA ANALYSIS & DATA VISUALIZATION USING R

**From Raw Data to Meaningful Insights**

A hands-on R programming project exploring Titanic passenger data through data cleaning, preprocessing, statistical analysis, and visualization.

<br/>

<img src="https://img.shields.io/badge/R-Programming-276DC3?style=for-the-badge&logo=r&logoColor=white" alt="R"/>
<img src="https://img.shields.io/badge/EDA-Data_Analysis-00A67E?style=for-the-badge" alt="EDA"/>
<img src="https://img.shields.io/badge/Data-Preprocessing-orange?style=for-the-badge" alt="Data Preprocessing"/>
<img src="https://img.shields.io/badge/Visualization-R_Graphics-blue?style=for-the-badge" alt="R Graphics"/>
<img src="https://img.shields.io/badge/GitHub-Repository-181717?style=for-the-badge&logo=github" alt="GitHub"/>

<br/><br/>

[📂 Repository](https://github.com/Sanhita2006/titanic-r-analysis) · [📊 Week 1 Analysis](titanic_analysis.R) · [📈 Week 2 Visualization](week2_visualization.R)

</div>

---

# 📑 TABLE OF CONTENTS

- [01 — Project Overview](#-01--project-overview)
- [02 — Project Objectives](#-02--project-objectives)
- [03 — Dataset Information](#-03--dataset-information)
- [04 — Project Workflow](#-04--project-workflow)
- [05 — Week 1: Data Cleaning](#-05--week-1-data-cleaning--preprocessing)
- [06 — Week 2: Data Visualization](#-06--week-2-data-visualization)
- [07 — Technology Stack](#-07--technology-stack)
- [08 — Project Structure](#-08--project-structure)
- [09 — Getting Started](#-09--getting-started)
- [10 — Key Learnings](#-10--key-learnings)
- [11 — Future Improvements](#-11--future-improvements)
- [12 — License](#-12--license)

---

# 🎯 01 — PROJECT OVERVIEW

The Titanic dataset provides an opportunity to explore real-world passenger information and understand patterns associated with survival.

This project uses **R Programming** to perform data cleaning, preprocessing, exploratory data analysis, and data visualization.

The work is organized into two stages:

<details>
<summary><b>🧹 Week 1 — Data Cleaning & Preprocessing</b></summary>

- Dataset loading and inspection.
- Exploratory Data Analysis.
- Missing value detection and handling.
- Fare outlier visualization.
- Min-Max normalization.
- Categorical variable encoding.
- Correlation analysis.
- Cleaned dataset generation.

</details>

<details>
<summary><b>📊 Week 2 — Data Visualization</b></summary>

- Survival count by gender.
- Passenger age distribution.
- Age vs Fare scatter plot by passenger class.
- Fare trend across passenger records.

</details>

### 💡 Project Goal

To understand how raw passenger data can be cleaned, transformed, analyzed, and visualized using fundamental R programming techniques.

---

# 🎯 02 — PROJECT OBJECTIVES

| Objective | Description |
|---|---|
| Data Exploration | Understand dataset structure and summary statistics |
| Data Cleaning | Identify and handle missing values |
| Outlier Detection | Explore unusual Fare values |
| Normalization | Scale Age and Fare values |
| Encoding | Transform categorical variables into numeric values |
| Correlation Analysis | Explore relationships between numerical features |
| Visualization | Generate charts to understand data patterns |
| Data Export | Save processed data for further analysis |

---

# 📊 03 — DATASET INFORMATION

The project uses the Titanic passenger dataset stored in `tested.csv`.

<details>
<summary><b>📋 Dataset Features</b></summary>

| Column | Description |
|---|---|
| PassengerId | Unique passenger identifier |
| Survived | Survival indicator (0 = No, 1 = Yes) |
| Pclass | Passenger ticket class |
| Name | Passenger name |
| Sex | Passenger gender |
| Age | Passenger age |
| SibSp | Siblings/spouses aboard |
| Parch | Parents/children aboard |
| Ticket | Ticket identifier |
| Fare | Passenger ticket fare |
| Cabin | Cabin information |
| Embarked | Port of embarkation |

</details>

### 📁 Dataset Files

| File | Description |
|---|---|
| `tested.csv` | Original input dataset |
| `titanic_cleaned.csv` | Cleaned and transformed dataset |

The repository's CSV files contain 418 passenger records.

---

# 🔄 04 — PROJECT WORKFLOW

### From Raw Data to Visual Insights

```mermaid
flowchart TD

    A(["🚢 Original Titanic Dataset"])

    subgraph W1["WEEK 1 — DATA CLEANING"]
        B["📥 Load Dataset"]
        C["🔍 Exploratory Data Analysis"]
        D["🧹 Missing Value Handling"]
        E["📦 Fare Outlier Inspection"]
        F["⚖️ Min-Max Normalization"]
        G["🔢 Categorical Encoding"]
        H["📈 Correlation Analysis"]
        I[("💾 titanic_cleaned.csv")]
    end

    subgraph W2["WEEK 2 — DATA VISUALIZATION"]
        J["👥 Survival by Gender"]
        K["📊 Age Distribution"]
        L["🔵 Age vs Fare Scatter Plot"]
        M["📉 Fare Trend Analysis"]
    end

    N(["🎯 Visual Data Insights"])

    A --> B --> C --> D --> E --> F --> G --> H --> I

    I --> J
    I --> K
    I --> L
    I --> M

    J --> N
    K --> N
    L --> N
    M --> N

    style A fill:#172554,color:#fff,stroke:#60A5FA
    style I fill:#164E63,color:#fff,stroke:#22D3EE
    style N fill:#14532D,color:#fff,stroke:#4ADE80
```

### Workflow Summary

| Stage | Activity | Output |
|---|---|---|
| Week 1 | Data cleaning and preprocessing | `titanic_cleaned.csv` |
| Week 2 | Data visualization | Four statistical charts |

---

# 🧹 05 — WEEK 1: DATA CLEANING & PREPROCESSING

**Script:** `titanic_analysis.R`

### 1. Dataset Loading

```r
df <- read.csv(
  "tested.csv",
  stringsAsFactors = FALSE,
  na.strings = c("", "NA")
)
```

### 2. Exploratory Data Analysis

The dataset is inspected using:

```r
str(df)
summary(df)
colSums(is.na(df))
```

### 3. Missing Value Handling

Median imputation is applied to Age and Fare.

```r
df$Age[is.na(df$Age)] <-
  median(df$Age, na.rm = TRUE)

df$Fare[is.na(df$Fare)] <-
  median(df$Fare, na.rm = TRUE)
```

Missing Embarked values are replaced with `"S"`.

```r
df$Embarked[is.na(df$Embarked)] <- "S"
```

The Cabin column is removed due to its high number of missing values.

```r
df$Cabin <- NULL
```

### 4. Outlier Detection

A boxplot is used to inspect Fare outliers.

```r
boxplot(
  df$Fare,
  main = "Outlier Detection in Fare",
  col = "lightblue",
  ylab = "Fare"
)
```

### 5. Min-Max Normalization

Age and Fare are normalized between 0 and 1.

\[
X_{norm}=\frac{X-X_{min}}{X_{max}-X_{min}}
\]

```r
min_max_norm <- function(x) {
  (x - min(x)) / (max(x) - min(x))
}

df$Age_Normalized <- min_max_norm(df$Age)
df$Fare_Normalized <- min_max_norm(df$Fare)
```

### 6. Categorical Encoding

```r
df$Sex_Encoded <-
  as.numeric(factor(df$Sex))

df$Embarked_Encoded <-
  as.numeric(factor(df$Embarked))
```

| Variable | Encoding |
|---|---|
| Female | 1 |
| Male | 2 |
| C | 1 |
| Q | 2 |
| S | 3 |

### 7. Correlation Analysis

```r
numeric_cols <- df[
  , c("Survived", "Pclass", "Age",
      "SibSp", "Parch", "Fare")
]

cor(numeric_cols)
```

### 8. Export Cleaned Dataset

```r
write.csv(
  df,
  "titanic_cleaned.csv",
  row.names = FALSE
)
```

---

# 📈 06 — WEEK 2: DATA VISUALIZATION

**Script:** `week2_visualization.R`

Week 2 uses the cleaned dataset generated during Week 1.

```r
df <- read.csv(
  "titanic_cleaned.csv",
  stringsAsFactors = FALSE
)
```

Four different visualization techniques are implemented using Base R graphics.

### 👥 1. Survival Count by Gender

<badge color="info">Bar Chart</badge>

Compares the number of passengers who survived and did not survive across gender categories.

```r
barplot(
  table(df$Survived, df$Sex),
  beside = TRUE,
  col = c("salmon", "lightgreen"),
  main = "Bar Graph: Survival Count by Gender",
  xlab = "Gender",
  ylab = "Number of Passengers",
  legend = c("Not Survived (0)", "Survived (1)")
)
```

### 📊 2. Passenger Age Distribution

<badge color="info">Histogram</badge>

Displays the distribution and frequency of passenger ages.

```r
hist(
  df$Age,
  breaks = 15,
  main = "Histogram: Age Distribution of Passengers",
  xlab = "Age (Years)",
  ylab = "Frequency",
  col = "skyblue",
  border = "white"
)
```

### 🔵 3. Age vs Fare by Passenger Class

<badge color="info">Scatter Plot</badge>

Explores the relationship between passenger age and ticket fare, using passenger class to distinguish observations.

```r
plot(
  df$Age,
  df$Fare,
  main = "Scatter Plot: Age vs Fare by Passenger Class",
  xlab = "Age (Years)",
  ylab = "Ticket Fare",
  col = as.factor(df$Pclass),
  pch = 19
)

legend(
  "topright",
  legend = paste("Pclass", sort(unique(df$Pclass))),
  col = 1:length(unique(df$Pclass)),
  pch = 19
)
```

### 📉 4. Fare Trend Across Passenger Records

<badge color="info">Line Chart</badge>

Visualizes ticket fare values against passenger IDs.

```r
plot(
  df$PassengerId,
  df$Fare,
  type = "l",
  main = "Line Chart: Fare Trend Across Passenger Records",
  xlab = "Passenger ID",
  ylab = "Ticket Fare",
  col = "darkblue",
  lwd = 1.5
)
```

### 📌 Visualization Summary

| Visualization | Analytical Purpose |
|---|---|
| Bar Chart | Compare survival counts by gender |
| Histogram | Explore passenger age distribution |
| Scatter Plot | Examine Age vs Fare across passenger classes |
| Line Chart | Observe Fare variation across passenger IDs |

*The charts are generated by running the Week 2 R script.*

---

# 🛠️ 07 — TECHNOLOGY STACK

<div align="center">

### Built with Data Analysis Tools

*Transforming passenger data into meaningful visual insights.*

<br/>

<img src="https://skillicons.dev/icons?i=r&theme=dark" alt="R Programming Language"/>

</div>

<br/>

### Technology & Purpose

| Technology | Purpose |
|---|---|
| 🔵 **R Programming** | Data analysis and statistical computing |
| 📊 **Base R** | Data cleaning, transformation and calculations |
| 📈 **R Graphics** | Bar charts, histograms, scatter plots and line charts |
| 📄 **CSV** | Dataset storage and data export |
| 🐙 **Git** | Version control |
| 💻 **GitHub** | Repository hosting and project documentation |
| 🧰 **RStudio** | R development environment (optional) |

---

# 📁 08 — PROJECT STRUCTURE

```text
titanic-r-analysis/
│
├── README.md
│
├── tested.csv
│   └── Original Titanic dataset
│
├── titanic_analysis.R
│   └── Week 1: Data cleaning and preprocessing
│
├── titanic_cleaned.csv
│   └── Processed dataset
│
└── week2_visualization.R
    └── Week 2: Data visualization
```

### File Description

| File | Purpose |
|---|---|
| `tested.csv` | Original passenger dataset |
| `titanic_analysis.R` | Data cleaning and preprocessing script |
| `titanic_cleaned.csv` | Processed dataset |
| `week2_visualization.R` | Visualization script |
| `README.md` | Project documentation |

---

# 🚀 09 — GETTING STARTED

### Prerequisites

- [R Programming Language](https://www.r-project.org/)
- [RStudio Desktop (Optional)](https://posit.co/download/rstudio-desktop/)

### Step 1 — Clone Repository

```bash
git clone https://github.com/Sanhita2006/titanic-r-analysis.git
```

### Step 2 — Open Project Directory

```bash
cd titanic-r-analysis
```

### Step 3 — Open RStudio

Open the project folder in RStudio.

### Step 4 — Run Week 1

Execute the data cleaning script:

```r
source("titanic_analysis.R")
```

This generates the cleaned dataset:

```text
titanic_cleaned.csv
```

### Step 5 — Run Week 2

After Week 1 finishes successfully, execute:

```r
source("week2_visualization.R")
```

The four visualization charts will appear in the R plotting window.

### Important

Run Week 1 before Week 2 because the visualization script reads `titanic_cleaned.csv`.

No additional R packages are required for the current scripts.

---

# 🧠 10 — KEY LEARNINGS

This project demonstrates practical experience with:

- R programming fundamentals.
- CSV data importing and exporting.
- Exploratory Data Analysis.
- Missing value treatment.
- Median imputation.
- Outlier visualization.
- Min-Max normalization.
- Categorical encoding.
- Correlation analysis.
- Statistical data visualization.
- Multi-stage data analysis workflows.

---

# 🔮 11 — FUTURE IMPROVEMENTS

| Enhancement | Description |
|---|---|
| Advanced EDA | Explore more relationships among passenger features |
| Additional Charts | Add density plots, boxplots and heatmaps |
| Statistical Testing | Perform hypothesis testing |
| Feature Engineering | Create additional analytical variables |
| Interactive Dashboard | Build a dashboard for exploring passenger data |
| Machine Learning | Experiment with survival prediction models |
| Model Evaluation | Compare prediction models using suitable metrics |

---

# 📜 12 — LICENSE

This project is intended for educational and learning purposes.

Please refer to the repository for applicable licensing information.

---

<div align="center">

# 🚢 TITANIC DATA ANALYSIS

### Explore Data. Discover Patterns. Visualize Insights.

**A Practical R Programming & Data Analytics Project**

<br/>

<a href="https://github.com/Sanhita2006">
<img src="https://img.shields.io/badge/GitHub-Sanhita2006-181717?style=for-the-badge&logo=github" alt="GitHub Profile"/>
</a>

<br/><br/>

*Built with R Programming and a passion for Data Analytics.*

**⭐ If you find this project interesting, consider giving it a star!**

</div>
