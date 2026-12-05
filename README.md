 <div align="center">

# 🚢 TITANIC DATA ANALYSIS

### Exploratory Data Analysis & Data Preprocessing Using R

**Discovering Patterns. Understanding Data. Extracting Insights.**

An R-based data analysis project focused on exploring the Titanic passenger dataset, handling missing values, detecting outliers, transforming variables, and understanding survival-related patterns through statistical analysis and visualization.

<br/>

<img src="https://img.shields.io/badge/Language-R-276DC3?style=for-the-badge&logo=r&logoColor=white" alt="R"/>
<img src="https://img.shields.io/badge/Analysis-EDA-00A67E?style=for-the-badge" alt="EDA"/>
<img src="https://img.shields.io/badge/Data-Preprocessing-orange?style=for-the-badge" alt="Data Preprocessing"/>
<img src="https://img.shields.io/badge/Visualization-Statistical-blue?style=for-the-badge" alt="Visualization"/>
<img src="https://img.shields.io/badge/Status-Completed-success?style=for-the-badge" alt="Project Status"/>

<br/><br/>

[📂 Repository](https://github.com/Sanhita2006/week1-titanic-r-analysis) · [📊 R Script](titanic_analysis.R) · [📁 Dataset](tested.csv)

</div>

---

# 📑 TABLE OF CONTENTS

- [01 — Project Overview](#-01--project-overview)
- [02 — Project Objectives](#-02--project-objectives)
- [03 — Dataset Information](#-03--dataset-information)
- [04 — Analysis Workflow](#-04--analysis-workflow)
- [05 — Data Preprocessing](#-05--data-preprocessing)
- [06 — Data Visualization](#-06--data-visualization)
- [07 — Technology Stack](#-07--technology-stack)
- [08 — Project Structure](#-08--project-structure)
- [09 — Getting Started](#-09--getting-started)
- [10 — Key Learnings](#-10--key-learnings)
- [11 — Future Improvements](#-11--future-improvements)
- [12 — License](#-12--license)

---

# 🎯 01 — PROJECT OVERVIEW

The Titanic dataset is a well-known dataset in the field of data analysis and data science.

This project explores passenger information using the **R programming language** to understand the dataset, identify missing values, prepare data for further analysis, and visualize meaningful patterns.

The project follows a structured data analysis workflow:

- Loading and inspecting the dataset.
- Performing Exploratory Data Analysis (EDA).
- Identifying and handling missing values.
- Detecting potential outliers.
- Applying numerical normalization.
- Encoding categorical variables.
- Performing descriptive statistics and correlation analysis.
- Creating statistical visualizations.
- Exporting the processed dataset.

### 💡 Project Goal

To understand how raw data can be transformed into a structured and analysis-ready dataset using fundamental R programming and statistical techniques.

---

# 🎯 02 — PROJECT OBJECTIVES

| Objective | Description |
|---|---|
| Data Exploration | Understand dataset structure and summary statistics |
| Missing Value Analysis | Identify incomplete observations |
| Data Cleaning | Handle missing values and remove highly incomplete columns |
| Outlier Detection | Explore extreme fare values using a boxplot |
| Normalization | Apply Min-Max scaling to numerical features |
| Encoding | Convert categorical variables into numerical representations |
| Statistical Analysis | Explore descriptive statistics and correlations |
| Visualization | Generate meaningful charts |
| Data Export | Save the processed dataset as a CSV file |

---

# 📊 03 — DATASET INFORMATION

The project uses the following CSV files:

### 1. Original Dataset — `tested.csv`

Contains Titanic passenger information used as the input for the analysis.

**Dataset attributes:**

| Column | Description |
|---|---|
| PassengerId | Unique passenger identifier |
| Survived | Survival indicator |
| Pclass | Passenger class |
| Name | Passenger name |
| Sex | Passenger gender |
| Age | Passenger age |
| SibSp | Number of siblings/spouses aboard |
| Parch | Number of parents/children aboard |
| Ticket | Ticket identifier |
| Fare | Passenger fare |
| Cabin | Cabin information |
| Embarked | Port of embarkation |

### 2. Processed Dataset — `titanic_cleaned.csv`

The output file generated after data cleaning and feature transformation.

It includes additional processed columns:

- `Age_Normalized`
- `Fare_Normalized`
- `Sex_Encoded`
- `Embarked_Encoded`

It also excludes the original `Cabin` column.

---

# 🔄 04 — ANALYSIS WORKFLOW

### From Raw Data to Processed Data

The project follows a step-by-step analytical pipeline.

```mermaid
flowchart TD

    A(["🚢 Titanic Dataset<br/>tested.csv"])

    B["📥 Data Loading<br/>read.csv()"]

    C["🔍 Exploratory Data Analysis<br/>str() & summary()"]

    D["🧩 Missing Value Analysis<br/>colSums(is.na())"]

    E["🧹 Data Cleaning<br/>Median Imputation & Column Removal"]

    F["📦 Outlier Detection<br/>Fare Boxplot"]

    G["⚖️ Min-Max Normalization<br/>Age & Fare"]

    H["🔢 Categorical Encoding<br/>Sex & Embarked"]

    I["📈 Statistical Analysis<br/>Correlation Matrix"]

    J["📊 Data Visualization<br/>Histogram & Bar Chart"]

    K(["💾 Cleaned Dataset<br/>titanic_cleaned.csv"])

    A --> B --> C --> D --> E --> F --> G --> H --> I --> J --> K

    style A fill:#172554,color:#fff,stroke:#60A5FA
    style E fill:#164E63,color:#fff,stroke:#22D3EE
    style I fill:#713F12,color:#fff,stroke:#FBBF24
    style J fill:#312E81,color:#fff,stroke:#A78BFA
    style K fill:#14532D,color:#fff,stroke:#4ADE80
```

### Workflow Explanation

| Step | Operation | R Function / Technique |
|---|---|---|
| 01 | Dataset loading | `read.csv()` |
| 02 | Structure inspection | `str()` |
| 03 | Statistical summary | `summary()` |
| 04 | Missing value detection | `is.na()` |
| 05 | Missing value handling | `median()` |
| 06 | Outlier visualization | `boxplot()` |
| 07 | Feature normalization | Min-Max Scaling |
| 08 | Categorical encoding | `factor()` |
| 09 | Correlation analysis | `cor()` |
| 10 | Visualization | `hist()` and `barplot()` |
| 11 | Export processed data | `write.csv()` |

---

# 🧹 05 — DATA PREPROCESSING

This project applies several fundamental data preprocessing techniques.

### 1. Missing Value Detection

Missing values are identified using:

```r
colSums(is.na(df))
```

This helps identify columns containing incomplete observations.

### 2. Missing Value Handling

Numerical missing values are replaced using median imputation.

```r
df$Age[is.na(df$Age)] <-
  median(df$Age, na.rm = TRUE)

df$Fare[is.na(df$Fare)] <-
  median(df$Fare, na.rm = TRUE)
```

Missing values in the `Embarked` column are replaced with `"S"`.

```r
df$Embarked[is.na(df$Embarked)] <- "S"
```

### 3. Removing Cabin Column

The Cabin column is removed because it contains a large number of missing values.

```r
df$Cabin <- NULL
```

### 4. Outlier Detection

A boxplot is generated to inspect extreme values in the Fare column.

```r
boxplot(
  df$Fare,
  main = "Outlier Detection in Fare",
  col = "lightblue",
  ylab = "Fare"
)
```

### 5. Min-Max Normalization

A custom function is used to normalize Age and Fare between 0 and 1.

Formula:

\[
X_{normalized}=\frac{X-X_{min}}{X_{max}-X_{min}}
\]

R implementation:

```r
min_max_norm <- function(x) {
  (x - min(x)) / (max(x) - min(x))
}

df$Age_Normalized <- min_max_norm(df$Age)

df$Fare_Normalized <- min_max_norm(df$Fare)
```

### 6. Categorical Encoding

Categorical variables are converted into numerical representations.

```r
df$Sex_Encoded <-
  as.numeric(factor(df$Sex))

df$Embarked_Encoded <-
  as.numeric(factor(df$Embarked))
```

The script documents the following encodings:

| Variable | Encoding |
|---|---|
| Female | 1 |
| Male | 2 |
| C | 1 |
| Q | 2 |
| S | 3 |

### 7. Correlation Analysis

A correlation matrix is generated for selected numerical columns.

```r
numeric_cols <- df[
  , c("Survived", "Pclass", "Age",
      "SibSp", "Parch", "Fare")
]

cor(numeric_cols)
```

This helps explore relationships between numerical variables.

---

# 📈 06 — DATA VISUALIZATION

Data visualization makes statistical patterns easier to explore and understand.

The project generates two main charts.

### 📊 1. Passenger Age Distribution

A histogram is used to visualize the distribution of passenger ages.

```r
hist(
  df$Age,
  main = "Passenger Age Distribution",
  xlab = "Age",
  col = "skyblue",
  border = "white"
)
```

<details>
<summary><b>What does this visualization show?</b></summary>

- Distribution of passenger ages.
- Frequency of passengers across age ranges.
- Overall age distribution patterns.

</details>

### 👥 2. Survival Count by Gender

A grouped bar chart compares survival counts across gender categories.

```r
barplot(
  table(df$Survived, df$Sex),
  beside = TRUE,
  col = c("salmon", "lightgreen"),
  main = "Survival Count by Gender",
  xlab = "Gender",
  legend = c("Not Survived", "Survived")
)
```

<details>
<summary><b>What does this visualization show?</b></summary>

- Survival categories across gender groups.
- Comparison of survival counts.
- Gender-related patterns in the dataset.

</details>

*Both charts are generated by the R script during execution.*

---

# 🛠️ 07 — TECHNOLOGY STACK

<div align="center">

### Built with Data Analysis Tools

*Using R and statistical techniques to transform raw data into meaningful insights.*

<br/>

<img src="https://skillicons.dev/icons?i=r&theme=dark" alt="R Programming Language"/>

</div>

<br/>

### 💻 Technology & Purpose

| Technology | Purpose |
|---|---|
| 🔵 **R Programming** | Data analysis, statistical computing and preprocessing |
| 📊 **Base R Functions** | Dataset manipulation and statistical operations |
| 📈 **R Graphics** | Histogram, barplot and boxplot visualization |
| 📄 **CSV** | Dataset storage and processed data export |
| 🐙 **Git & GitHub** | Version control and source code hosting |

---

# 📁 08 — PROJECT STRUCTURE

```text
week1-titanic-r-analysis/
│
├── README.md
│
├── tested.csv
│   └── Original input dataset
│
├── titanic_analysis.R
│   └── R analysis and preprocessing script
│
└── titanic_cleaned.csv
    └── Processed output dataset
```

### File Description

| File | Description |
|---|---|
| `README.md` | Project documentation |
| `tested.csv` | Original Titanic dataset |
| `titanic_analysis.R` | Complete R analysis script |
| `titanic_cleaned.csv` | Cleaned and transformed dataset |

---

# 🚀 09 — GETTING STARTED

Follow these steps to run the project on your local machine.

### Prerequisites

- [R Programming Language](https://www.r-project.org/)
- [RStudio IDE (Optional)](https://posit.co/download/rstudio-desktop/)

### Step 1 — Clone the Repository

```bash
git clone https://github.com/Sanhita2006/week1-titanic-r-analysis.git
```

### Step 2 — Open the Project Folder

```bash
cd week1-titanic-r-analysis
```

### Step 3 — Open R or RStudio

Open the `titanic_analysis.R` file in RStudio or your preferred R environment.

### Step 4 — Execute the Script

Run:

```r
source("titanic_analysis.R")
```

### Step 5 — View the Output

After successful execution:

- Dataset information will be displayed.
- Missing values will be inspected.
- Data cleaning and normalization will run.
- Statistical analysis will be performed.
- Visualizations will be generated.
- `titanic_cleaned.csv` will be created in the working directory.

**Note:** The script uses base R functions and does not require additional R packages.

---

# 🧠 10 — KEY LEARNINGS

Through this project, the following practical concepts were explored:

- Working with CSV datasets in R.
- Understanding dataset structure and statistical summaries.
- Identifying and handling missing values.
- Applying median imputation.
- Detecting potential outliers.
- Implementing Min-Max normalization.
- Encoding categorical variables.
- Performing correlation analysis.
- Creating statistical charts.
- Exporting processed datasets.

This project demonstrates foundational skills in data analysis and preprocessing.

---

# 🔮 11 — FUTURE IMPROVEMENTS

Possible enhancements for future versions include:

| Enhancement | Description |
|---|---|
| Advanced EDA | Explore more relationships between passenger features |
| Additional Visualizations | Add scatter plots, density plots and survival comparisons |
| Statistical Testing | Perform hypothesis testing |
| Feature Engineering | Create additional analytical features |
| Interactive Dashboard | Build an interactive Titanic analysis dashboard |
| Predictive Modeling | Explore survival prediction using Machine Learning |
| Model Evaluation | Evaluate future predictive models using suitable metrics |

---

# 📜 12 — LICENSE

This project is available for educational and learning purposes.

Please refer to the repository for applicable licensing information.

---

<div align="center">

# 🚢 TITANIC DATA ANALYSIS

### Turning Raw Data Into Meaningful Insights.

**Exploring Data • Cleaning Data • Visualizing Patterns**

<br/>

<a href="https://github.com/Sanhita2006">
<img src="https://img.shields.io/badge/GitHub-Sanhita2006-181717?style=for-the-badge&logo=github" alt="GitHub Profile"/>
</a>

<br/><br/>

*Built with R Programming and a passion for Data Analytics.*

**⭐ If you find this project interesting, consider giving it a star!**

</div>
