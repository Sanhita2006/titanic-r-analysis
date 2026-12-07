 <div align="center">

# 🚢 TITANIC DATA ANALYTICS

### EXPLORATORY DATA ANALYSIS · DATA CLEANING · VISUALIZATION

**Turning Raw Passenger Data Into Meaningful Insights**

An end-to-end beginner-friendly data analytics project using R Programming to explore Titanic passenger records, clean and transform data, perform statistical analysis, and discover patterns through visualizations.

<br/>

<img src="https://img.shields.io/badge/R-Programming-276DC3?style=for-the-badge&logo=r&logoColor=white" alt="R"/>
<img src="https://img.shields.io/badge/EDA-Analytics-0D9488?style=for-the-badge" alt="EDA"/>
<img src="https://img.shields.io/badge/Data-Cleaning-EA580C?style=for-the-badge" alt="Data Cleaning"/>
<img src="https://img.shields.io/badge/Visualization-R_Graphics-7C3AED?style=for-the-badge" alt="Visualization"/>
<img src="https://img.shields.io/badge/Status-Completed-16A34A?style=for-the-badge" alt="Status"/>

<br/><br/>

[📂 Repository](https://github.com/Sanhita2006/titanic-r-analysis) · [📊 Week 1](titanic_analysis.R) · [📈 Week 2](week2_visualization.R)

<br/>

<img src="https://skillicons.dev/icons?i=r,git,github&theme=dark&perline=3" alt="R, Git and GitHub"/>

</div>

---

## 📑 TABLE OF CONTENTS

| No. | Section |
|:---:|---|
| 01 | [Project Overview](#-01--project-overview) |
| 02 | [Project Objectives](#-02--project-objectives) |
| 03 | [Dataset Information](#-03--dataset-information) |
| 04 | [Project Architecture](#-04--project-architecture) |
| 05 | [Week 1 — Data Cleaning](#-05--week-1--data-cleaning--preprocessing) |
| 06 | [Week 2 — Data Visualization](#-06--week-2--data-visualization) |
| 07 | [Technology Stack](#-07--technology-stack) |
| 08 | [Project Structure](#-08--project-structure) |
| 09 | [Installation & Execution](#-09--installation--execution) |
| 10 | [Key Learnings](#-10--key-learnings) |
| 11 | [Future Roadmap](#-11--future-roadmap) |
| 12 | [Author](#-12--author) |

---

# 🎯 01 — PROJECT OVERVIEW

The Titanic dataset is a classic dataset for learning data analysis, statistical computing, and visualization.

This project focuses on exploring passenger information and understanding survival-related patterns using **R Programming**.

It follows a two-week analytical journey, starting from raw CSV data and progressing towards a cleaned dataset and meaningful visual representations.

### ✨ What This Project Does

- Imports and examines passenger data.
- Performs Exploratory Data Analysis (EDA).
- Identifies and handles missing values.
- Inspects potential outliers in passenger fares.
- Applies Min-Max normalization.
- Encodes categorical variables.
- Performs correlation analysis.
- Generates four different statistical visualizations.
- Exports a cleaned dataset for further analysis.

### 🎯 Main Goal

To demonstrate how raw datasets can be transformed into structured, analysis-ready information using fundamental data analytics techniques.

---

# 🎯 02 — PROJECT OBJECTIVES

<details>
<summary><b>🔍 Data Exploration</b></summary>

Understand dataset structure, variable types, missing values, and statistical summaries.

</details>

<details>
<summary><b>🧹 Data Preprocessing</b></summary>

Apply missing value treatment, remove the highly incomplete Cabin column, normalize numerical features, and encode categorical variables.

</details>

<details>
<summary><b>📊 Statistical Analysis</b></summary>

Explore numerical relationships using descriptive statistics and correlation analysis.

</details>

<details>
<summary><b>📈 Data Visualization</b></summary>

Create visual representations to understand passenger age, gender-wise survival counts, fare variation, and relationships between age and fare.

</details>

---

# 📂 03 — DATASET INFORMATION

### Dataset Overview

<sub>Source file: `tested.csv`</sub>

| Attribute | Information |
|---|---|
| Dataset | Titanic Passenger Dataset |
| Records | 418 passengers |
| Original Features | 12 columns |
| Format | CSV |
| Processed Output | `titanic_cleaned.csv` |

### Dataset Features

| Feature | Description |
|---|---|
| PassengerId | Unique passenger identifier |
| Survived | Survival indicator (0 = No, 1 = Yes) |
| Pclass | Passenger ticket class |
| Name | Passenger name |
| Sex | Passenger gender |
| Age | Passenger age |
| SibSp | Siblings/spouses aboard |
| Parch | Parents/children aboard |
| Ticket | Ticket number |
| Fare | Passenger ticket fare |
| Cabin | Cabin information |
| Embarked | Port of embarkation |

### 📁 Input & Output

<box>
  <row align="center" gap={3}>
    <icon name="file-spreadsheet" color="#16A34A" size="2xl"/>
    <box flex="1" gap={1}>
      **tested.csv**
      <text color="secondary" size="xs">Original passenger dataset · Input</text>
    </box>
    <badge color="success">INPUT</badge>
  </row>
  <divider color="subtle"/>
  <row align="center" gap={3}>
    <icon name="file-code" color="#2563EB" size="2xl"/>
    <box flex="1" gap={1}>
      **titanic_cleaned.csv**
      <text color="secondary" size="xs">Processed passenger dataset · Output</text>
    </box>
    <badge color="info">OUTPUT</badge>
  </row>
</box>

The cleaned dataset contains additional features:

- `Age_Normalized`
- `Fare_Normalized`
- `Sex_Encoded`
- `Embarked_Encoded`

The original `Cabin` column is removed during preprocessing.

---

# 🔄 04 — PROJECT ARCHITECTURE

### Complete Data Analytics Pipeline

The project is divided into two connected stages.

```mermaid
flowchart TD

    A(["🚢 ORIGINAL TITANIC DATASET<br/>tested.csv"])

    subgraph WEEK1["WEEK 1 — DATA CLEANING & PREPROCESSING"]
        B["📥 Dataset Loading"]
        C["🔍 Exploratory Data Analysis"]
        D["🧩 Missing Value Detection"]
        E["🧹 Data Cleaning"]
        F["📦 Fare Outlier Inspection"]
        G["⚖️ Min-Max Normalization"]
        H["🔢 Categorical Encoding"]
        I["📈 Correlation Analysis"]
        J[("💾 titanic_cleaned.csv")]
    end

    subgraph WEEK2["WEEK 2 — DATA VISUALIZATION"]
        K["👥 Survival by Gender"]
        L["📊 Age Distribution"]
        M["🔵 Age vs Fare"]
        N["📉 Fare Variation"]
    end

    O(["🎯 VISUAL DATA INSIGHTS"])

    A --> B --> C --> D --> E --> F --> G --> H --> I --> J

    J --> K
    J --> L
    J --> M
    J --> N

    K --> O
    L --> O
    M --> O
    N --> O

    style A fill:#172554,color:#ffffff,stroke:#60a5fa
    style J fill:#164e63,color:#ffffff,stroke:#22d3ee
    style O fill:#14532d,color:#ffffff,stroke:#4ade80
```

### How the Pipeline Works

| Stage | Process | Result |
|---|---|---|
| 01 | Load original dataset | Raw data available |
| 02 | Explore and inspect | Dataset understanding |
| 03 | Clean missing values | Improved data quality |
| 04 | Transform features | Normalized and encoded data |
| 05 | Analyze correlations | Numerical relationships |
| 06 | Export cleaned dataset | Processed CSV |
| 07 | Generate visualizations | Four analytical charts |

---

# 🧹 05 — WEEK 1 — DATA CLEANING & PREPROCESSING

<badge color="success">SCRIPT: titanic_analysis.R</badge>

The first stage focuses on preparing the original Titanic dataset for statistical analysis and visualization.

### 01. Dataset Loading

```r
df <- read.csv(
  "tested.csv",
  stringsAsFactors = FALSE,
  na.strings = c("", "NA")
)
```

### 02. Exploratory Data Analysis

The dataset is examined using:

```r
str(df)
summary(df)
colSums(is.na(df))
```

These functions help understand the structure, statistical summary, and missing values.

### 03. Missing Value Treatment

Median imputation is applied to the Age and Fare columns.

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

### 04. Removing Cabin Column

The Cabin column is removed because it contains a large number of missing values.

```r
df$Cabin <- NULL
```

### 05. Outlier Detection

A boxplot is used to inspect extreme Fare values.

```r
boxplot(
  df$Fare,
  main = "Outlier Detection in Fare",
  col = "lightblue",
  ylab = "Fare"
)
```

*Note: The script visualizes potential outliers; it does not remove them.*

### 06. Min-Max Normalization

Age and Fare values are scaled between 0 and 1.

**Mathematical Formula:**

\[
X_{normalized} =
\frac{X-X_{min}}{X_{max}-X_{min}}
\]

**R Implementation:**

```r
min_max_norm <- function(x) {
  (x - min(x)) / (max(x) - min(x))
}

df$Age_Normalized <- min_max_norm(df$Age)
df$Fare_Normalized <- min_max_norm(df$Fare)
```

### 07. Categorical Encoding

Categorical variables are converted into numerical representations.

```r
df$Sex_Encoded <-
  as.numeric(factor(df$Sex))

df$Embarked_Encoded <-
  as.numeric(factor(df$Embarked))
```

**Encoding Reference**

| Original Category | Encoded Value |
|---|:---:|
| Female | 1 |
| Male | 2 |
| C | 1 |
| Q | 2 |
| S | 3 |

### 08. Correlation Analysis

A correlation matrix is generated for selected numerical features.

```r
numeric_cols <- df[
  , c("Survived", "Pclass", "Age",
      "SibSp", "Parch", "Fare")
]

cor(numeric_cols)
```

This helps examine relationships among selected numerical variables.

### 09. Export Cleaned Data

```r
write.csv(
  df,
  "titanic_cleaned.csv",
  row.names = FALSE
)
```

<row align="center" gap={2}>
  <icon name="check-circle-filled" color="success" size="lg"/>
  **Week 1 Output: `titanic_cleaned.csv`**
</row>

---

# 📈 06 — WEEK 2 — DATA VISUALIZATION

<badge color="info">SCRIPT: week2_visualization.R</badge>

The second stage uses the processed dataset to generate four visualizations using Base R Graphics.

### Loading the Processed Dataset

```r
df <- read.csv(
  "titanic_cleaned.csv",
  stringsAsFactors = FALSE
)
```

### 📊 Visualization 01 — Survival Count by Gender

<badge>BAR CHART</badge>

Compares survived and non-survived passenger counts across gender categories.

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

**Analytical Purpose:**
- Compare gender-wise survival counts.
- Explore differences between survival categories.

### 📊 Visualization 02 — Passenger Age Distribution

<badge>HISTOGRAM</badge>

Displays the frequency distribution of passenger ages.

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

**Analytical Purpose:**
- Understand passenger age distribution.
- Identify age ranges with higher passenger frequency.

### 🔵 Visualization 03 — Age vs Fare by Passenger Class

<badge>SCATTER PLOT</badge>

Explores the relationship between passenger age and ticket fare, with passenger class represented through point colors.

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

**Analytical Purpose:**
- Explore the relationship between Age and Fare.
- Distinguish observations across passenger classes.

### 📉 Visualization 04 — Fare Variation Across Passenger Records

<badge>LINE CHART</badge>

Displays fare values against Passenger ID.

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

**Analytical Purpose:**
- Observe fare variation across passenger records.
- Examine changes in fare values across Passenger IDs.

### Visualization Summary

| No. | Chart | Main Purpose |
|:---:|---|---|
| 01 | Bar Chart | Gender-wise survival comparison |
| 02 | Histogram | Age distribution |
| 03 | Scatter Plot | Age vs Fare by class |
| 04 | Line Chart | Fare variation by Passenger ID |

<row align="center" gap={2}>
  <icon name="chart-no-axes-combined" color="success" size="lg"/>
  **Week 2 Output: Four statistical visualizations**
</row>

---

# 🛠️ 07 — TECHNOLOGY STACK

<div align="center">

### POWERED BY MODERN DATA ANALYSIS TOOLS

*Simple tools. Statistical thinking. Meaningful insights.*

<br/>

<img src="https://skillicons.dev/icons?i=r,git,github&theme=dark&perline=3" alt="R, Git and GitHub"/>

</div>

### Technology & Purpose

| Technology | Purpose |
|---|---|
| <img src="https://cdn.simpleicons.org/r/276DC3" width="22" alt="R"/> **R Programming** | Statistical computing and data analysis |
| <img src="https://cdn.simpleicons.org/rstudio/75AADB" width="22" alt="RStudio"/> **Base R** | Data manipulation and statistical operations |
| <img src="https://cdn.simpleicons.org/r/276DC3" width="22" alt="R Graphics"/> **R Graphics** | Statistical charts and visualizations |
| <img src="https://cdn.simpleicons.org/git/F05032" width="22" alt="Git"/> **Git** | Version control |
| <img src="https://cdn.simpleicons.org/github/FFFFFF" width="22" alt="GitHub"/> **GitHub** | Source code hosting |
| 📄 **CSV** | Structured dataset storage |

### Core Concepts Demonstrated

- Exploratory Data Analysis (EDA)
- Data Cleaning and Transformation
- Missing Value Imputation
- Outlier Inspection
- Min-Max Normalization
- Categorical Encoding
- Correlation Analysis
- Statistical Visualization

---

# 📁 08 — PROJECT STRUCTURE

```text
titanic-r-analysis/
│
├── README.md
│
├── tested.csv
│   └── Original Titanic passenger dataset
│
├── titanic_analysis.R
│   └── Week 1: Data cleaning and preprocessing
│
├── titanic_cleaned.csv
│   └── Processed passenger dataset
│
└── week2_visualization.R
    └── Week 2: Statistical data visualization
```

### File Directory

| File | Description |
|---|---|
| `tested.csv` | Original dataset |
| `titanic_analysis.R` | Data analysis and preprocessing |
| `titanic_cleaned.csv` | Cleaned dataset |
| `week2_visualization.R` | Four visualization scripts |
| `README.md` | Project documentation |

---

# 🚀 09 — INSTALLATION & EXECUTION

### Prerequisites

- [R Programming Language](https://www.r-project.org/)
- [RStudio Desktop](https://posit.co/download/rstudio-desktop/) — Optional

### Step 01 — Clone Repository

```bash
git clone https://github.com/Sanhita2006/titanic-r-analysis.git
```

### Step 02 — Navigate to Project

```bash
cd titanic-r-analysis
```

### Step 03 — Open RStudio

Open the cloned project folder in RStudio.

### Step 04 — Execute Week 1

Run the following command:

```r
source("titanic_analysis.R")
```

This will:

- Load the original dataset.
- Perform exploratory analysis.
- Handle missing values.
- Normalize selected features.
- Encode categorical variables.
- Generate the correlation matrix.
- Create the initial charts.
- Export `titanic_cleaned.csv`.

### Step 05 — Execute Week 2

After Week 1 completes successfully:

```r
source("week2_visualization.R")
```

This generates the four additional visualizations.

<box border radius="lg" padding={3} gap={2}>
  <row align="center" gap={2}>
    <icon name="info" color="info" size="lg"/>
    **Execution Note**
  </row>
  Always run Week 1 before Week 2 because the second script depends on `titanic_cleaned.csv`.

  The current scripts use Base R functions and do not require external R packages.
</box>

---

# 🧠 10 — KEY LEARNINGS

By completing this project, the following practical concepts were explored:

| Skill | Learning Outcome |
|---|---|
| R Programming | Working with R syntax and functions |
| Data Import | Reading and handling CSV files |
| EDA | Exploring dataset structure and statistics |
| Data Cleaning | Handling incomplete records |
| Imputation | Applying median-based missing value treatment |
| Normalization | Scaling numerical features |
| Encoding | Transforming categorical variables |
| Statistics | Understanding correlation |
| Visualization | Creating different chart types |
| Data Export | Saving processed datasets |

---

# 🔮 11 — FUTURE ROADMAP

The project can be extended with additional analytical capabilities.

| Planned Enhancement | Description |
|---|---|
| Advanced EDA | Deeper analysis of passenger attributes |
| Correlation Heatmap | Visualize numerical relationships |
| Additional Charts | Add density plots and comparative boxplots |
| Statistical Testing | Perform hypothesis testing |
| Feature Engineering | Create new analytical variables |
| Interactive Dashboard | Build an interactive analytics interface |
| Machine Learning | Explore passenger survival prediction |
| Model Evaluation | Evaluate future predictive models |

<badge color="discovery">Future Scope</badge> These are planned enhancements, not currently implemented features.

---

# 👩‍💻 12 — AUTHOR

<div align="center">

### SANHITA BHATTACHARJEE

**Computer Science & Engineering Student**

Interested in Data Analytics, Programming, and Technology.

<br/>

<a href="https://github.com/Sanhita2006">
<img src="https://img.shields.io/badge/GitHub-Sanhita2006-181717?style=for-the-badge&logo=github&logoColor=white" alt="GitHub"/>
</a>

<br/><br/>

---

### 🚢 EXPLORE · ANALYZE · VISUALIZE

**Turning Data Into Understanding.**

*Built with R Programming and a passion for learning Data Analytics.*

⭐ If you find this project useful, consider giving it a star!

</div>
