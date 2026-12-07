 <div align="center">

# 🚢 TITANIC DATA ANALYTICS

### A THREE-STAGE DATA ANALYSIS & MODELING JOURNEY USING R

**EXPLORE → TRANSFORM → VISUALIZE → MODEL → EVALUATE**

A practical R-based data analytics project that transforms raw Titanic passenger records into cleaned data, meaningful visualizations, statistical insights, and a Logistic Regression classification model.

<br/>

<img src="https://img.shields.io/badge/R-Programming-276DC3?style=for-the-badge&logo=r&logoColor=white" alt="R"/>
<img src="https://img.shields.io/badge/EDA-Data_Analytics-0D9488?style=for-the-badge" alt="EDA"/>
<img src="https://img.shields.io/badge/Visualization-Base_R-7C3AED?style=for-the-badge" alt="Visualization"/>
<img src="https://img.shields.io/badge/Model-Logistic_Regression-EA580C?style=for-the-badge" alt="Logistic Regression"/>
<img src="https://img.shields.io/badge/Project-3_Stages-16A34A?style=for-the-badge" alt="Three stages"/>

<br/><br/>

<img src="https://skillicons.dev/icons?i=r,git,github&theme=dark&perline=3" alt="Technology Stack"/>

<br/><br/>

[📂 Repository](https://github.com/Sanhita2006/titanic-r-analysis) · [🧹 Data Cleaning](titanic_analysis.R) · [📊 Visualization](week2_visualization.R) · [🤖 Modeling](week3_modeling.R)

</div>

---

# 📑 TABLE OF CONTENTS

| No. | Section |
|:---:|---|
| 01 | [Project Overview](#-01--project-overview) |
| 02 | [Project Objectives](#-02--project-objectives) |
| 03 | [Dataset Information](#-03--dataset-information) |
| 04 | [System Architecture](#-04--system-architecture) |
| 05 | [Stage 01 — Data Cleaning](#-05--stage-01--data-cleaning--preprocessing) |
| 06 | [Stage 02 — Data Visualization](#-06--stage-02--data-visualization) |
| 07 | [Stage 03 — Statistical Modeling](#-07--stage-03--statistical-analysis--predictive-modeling) |
| 08 | [Technology Stack](#-08--technology-stack) |
| 09 | [Repository Structure](#-09--repository-structure) |
| 10 | [Installation & Execution](#-10--installation--execution) |
| 11 | [Key Learnings](#-11--key-learnings) |
| 12 | [Future Roadmap](#-12--future-roadmap) |
| 13 | [Author](#-13--author) |

---

# 🎯 01 — PROJECT OVERVIEW

The Titanic disaster is one of the most widely studied datasets in data analytics and machine learning education.

This project uses the Titanic passenger dataset to demonstrate a complete foundational data analytics workflow using **R Programming**.

Rather than focusing on a single analysis, the project is organized into three connected stages.

<details>
<summary><b>🧹 STAGE 01 — Data Cleaning & Preprocessing</b></summary>

Transform the original passenger dataset into a structured dataset suitable for further analysis.

- Dataset inspection and Exploratory Data Analysis.
- Missing value identification and treatment.
- Fare outlier inspection.
- Min-Max normalization.
- Categorical feature encoding.
- Correlation analysis.
- Cleaned CSV generation.

</details>

<details>
<summary><b>📊 STAGE 02 — Data Visualization</b></summary>

Explore passenger characteristics and survival-related patterns through statistical charts.

- Survival count by gender.
- Passenger age distribution.
- Age vs Fare scatter plot by passenger class.
- Fare variation across passenger IDs.

</details>

<details>
<summary><b>🤖 STAGE 03 — Statistical Analysis & Modeling</b></summary>

Apply statistical hypothesis testing and build a Logistic Regression model to classify passenger survival.

- Shapiro-Wilk normality tests.
- Wilcoxon rank-sum test.
- Chi-square association test.
- Correlation analysis.
- Train-test split.
- Logistic Regression classification.
- Confusion matrix and accuracy.
- Model diagnostic plots.

</details>

### 💡 Project Vision

To demonstrate how raw data evolves into analytical insights and how statistical modeling can be used to investigate classification problems.

---

# 🎯 02 — PROJECT OBJECTIVES

| Objective | Implementation |
|---|---|
| Data Exploration | Inspect dataset structure and summary |
| Data Cleaning | Handle missing values |
| Feature Transformation | Normalization and categorical encoding |
| Statistical Analysis | Hypothesis testing and correlation |
| Data Visualization | Generate statistical charts |
| Predictive Modeling | Build Logistic Regression classifier |
| Model Evaluation | Confusion matrix and test accuracy |
| Model Diagnostics | Examine diagnostic plots |

---

# 📂 03 — DATASET INFORMATION

### Titanic Passenger Dataset

<box border radius="lg" padding={3} gap={3}>
  <grid columns={2} gap={3}>
    <grid-item>
      <text color="secondary" size="xs">PASSENGER RECORDS</text>
      <title size="2xl" color="default" tabularNums>418</title>
    </grid-item>
    <grid-item>
      <text color="secondary" size="xs">ORIGINAL FEATURES</text>
      <title size="2xl" color="default" tabularNums>12</title>
    </grid-item>
    <grid-item>
      <text color="secondary" size="xs">DATA FORMAT</text>
      **CSV**
    </grid-item>
    <grid-item>
      <text color="secondary" size="xs">TARGET VARIABLE</text>
      **Survived**
    </grid-item>
  </grid>
</box>

### Dataset Features

| Feature | Description |
|---|---|
| PassengerId | Unique passenger identifier |
| Survived | Survival status (0 = No, 1 = Yes) |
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

### Input & Processed Dataset

| File | Role |
|---|---|
| `tested.csv` | Original input dataset |
| `titanic_cleaned.csv` | Processed dataset used in subsequent stages |

The cleaned dataset contains additional normalized and encoded features, including `Age_Normalized`, `Fare_Normalized`, `Sex_Encoded`, and `Embarked_Encoded`.

---

# 🏗️ 04 — SYSTEM ARCHITECTURE

## The Complete Data Analytics Pipeline

This is the central architecture of the project.

The three stages are connected through a shared dataset, allowing each stage to build on the results of the previous stage.

```mermaid
flowchart TB

    A(["🚢 ORIGINAL DATASET<br/>tested.csv"])

    subgraph S1["STAGE 01 — DATA PREPARATION"]
        direction TB
        B["📥 Load & Inspect Data"]
        C["🔍 Exploratory Data Analysis"]
        D["🧩 Missing Value Treatment"]
        E["📦 Fare Outlier Inspection"]
        F["⚖️ Min-Max Normalization"]
        G["🔢 Categorical Encoding"]
        H["📈 Correlation Analysis"]
        I[("💾 CLEANED DATASET<br/>titanic_cleaned.csv")]

        B --> C --> D --> E --> F --> G --> H --> I
    end

    subgraph S2["STAGE 02 — VISUAL ANALYTICS"]
        direction TB
        J["👥 Survival by Gender"]
        K["📊 Age Distribution"]
        L["🔵 Age vs Fare"]
        M["📉 Fare Variation"]

        J --> N["📊 VISUAL INSIGHTS"]
        K --> N
        L --> N
        M --> N
    end

    subgraph S3["STAGE 03 — STATISTICAL MODELING"]
        direction TB
        O["🧪 Hypothesis Testing"]
        P["📐 Correlation Analysis"]
        Q["✂️ 80/20 Train-Test Split"]
        R["🤖 Logistic Regression"]
        T["🎯 Survival Classification"]
        U["📋 Confusion Matrix & Accuracy"]
        V["🔬 Model Diagnostics"]

        O --> P --> Q --> R --> T --> U --> V
    end

    W(["🏁 ANALYTICAL OUTPUT<br/>Insights + Model Evaluation"])

    A --> B
    I --> J
    I --> O
    N --> W
    V --> W

    style A fill:#172554,color:#ffffff,stroke:#60A5FA
    style I fill:#164E63,color:#ffffff,stroke:#22D3EE
    style N fill:#312E81,color:#ffffff,stroke:#A78BFA
    style R fill:#713F12,color:#ffffff,stroke:#FBBF24
    style W fill:#14532D,color:#ffffff,stroke:#4ADE80
```

### Architecture Explanation

| Stage | Input | Processing | Output |
|---|---|---|---|
| Stage 01 | `tested.csv` | Cleaning, transformation, EDA | `titanic_cleaned.csv` |
| Stage 02 | `titanic_cleaned.csv` | Statistical visualization | Four charts |
| Stage 03 | `titanic_cleaned.csv` | Hypothesis testing and Logistic Regression | Model evaluation and diagnostics |

### How the Stages Connect

**01 → 02:** The cleaned dataset becomes the foundation for visual analysis.

**01 → 03:** The same cleaned dataset is used for statistical testing and model development.

**02 + 03:** Visualization and modeling provide complementary ways to explore passenger survival patterns.

---

# 🧹 05 — STAGE 01 — DATA CLEANING & PREPROCESSING

<badge color="success">titanic_analysis.R</badge>

The first stage focuses on preparing the original dataset for statistical analysis.

### Processing Steps

**1. Dataset Loading & Inspection**

```r
df <- read.csv(
  "tested.csv",
  stringsAsFactors = FALSE,
  na.strings = c("", "NA")
)

str(df)
summary(df)
colSums(is.na(df))
```

**2. Missing Value Treatment**

Median imputation is applied to Age and Fare.

```r
df$Age[is.na(df$Age)] <-
  median(df$Age, na.rm = TRUE)

df$Fare[is.na(df$Fare)] <-
  median(df$Fare, na.rm = TRUE)

df$Embarked[is.na(df$Embarked)] <- "S"
```

**3. Removing Cabin Column**

```r
df$Cabin <- NULL
```

**4. Fare Outlier Inspection**

```r
boxplot(
  df$Fare,
  main = "Outlier Detection in Fare",
  col = "lightblue",
  ylab = "Fare"
)
```

**5. Min-Max Normalization**

Formula:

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

**6. Categorical Encoding**

```r
df$Sex_Encoded <-
  as.numeric(factor(df$Sex))

df$Embarked_Encoded <-
  as.numeric(factor(df$Embarked))
```

**7. Correlation Analysis**

```r
numeric_cols <- df[
  , c("Survived", "Pclass", "Age",
      "SibSp", "Parch", "Fare")
]

cor(numeric_cols)
```

**8. Export Processed Data**

```r
write.csv(
  df,
  "titanic_cleaned.csv",
  row.names = FALSE
)
```

<row align="center" gap={2}>
  <icon name="check-circle-filled" color="success"/>
  **Stage 01 Output:** `titanic_cleaned.csv`
</row>

---

# 📊 06 — STAGE 02 — DATA VISUALIZATION

<badge color="info">week2_visualization.R</badge>

The second stage uses the processed dataset to explore passenger characteristics through four statistical charts.

### Dataset Input

```r
df <- read.csv(
  "titanic_cleaned.csv",
  stringsAsFactors = FALSE
)
```

### Visualization 01 — Survival Count by Gender

<badge>BAR CHART</badge>

Compares the survival and non-survival counts across gender categories.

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

### Visualization 02 — Passenger Age Distribution

<badge>HISTOGRAM</badge>

Shows the frequency distribution of passenger ages.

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

### Visualization 03 — Age vs Fare by Passenger Class

<badge>SCATTER PLOT</badge>

Explores the relationship between passenger age and ticket fare, with different passenger classes represented through point colors.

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

### Visualization 04 — Fare Variation Across Passenger Records

<badge>LINE CHART</badge>

Displays the variation in fare values against passenger IDs.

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

### Visualization Overview

| Visualization | Purpose |
|---|---|
| Bar Chart | Gender-wise survival comparison |
| Histogram | Age distribution |
| Scatter Plot | Age vs Fare by passenger class |
| Line Chart | Fare variation by Passenger ID |

<row align="center" gap={2}>
  <icon name="chart-no-axes-combined" color="success"/>
  **Stage 02 Output:** Four statistical visualizations
</row>

---

# 🤖 07 — STAGE 03 — STATISTICAL ANALYSIS & PREDICTIVE MODELING

<badge color="warning">week3_modeling.R</badge>

The third stage moves beyond visualization into statistical inference and predictive classification.

The objective is to investigate relationships in the dataset and build a Logistic Regression model to classify passenger survival.

### 01. Processed Dataset Loading

```r
df <- read.csv(
  "titanic_cleaned.csv",
  stringsAsFactors = FALSE
)

df$Survived <- as.factor(df$Survived)
df$Sex <- as.factor(df$Sex)
df$Pclass <- as.factor(df$Pclass)
```

### 02. Statistical Hypothesis Testing

The project applies three main statistical testing techniques.

| Test | Purpose |
|---|---|
| Shapiro-Wilk Test | Check normality of sampled Age and Fare values |
| Wilcoxon Rank-Sum Test | Compare Fare distributions between genders |
| Chi-Square Test | Examine association between survival and gender |

**Shapiro-Wilk Test**

```r
set.seed(42)

shapiro.test(sample(df$Age, 100))
shapiro.test(sample(df$Fare, 100))
```

**Wilcoxon Rank-Sum Test**

```r
wilcox.test(Fare ~ Sex, data = df)
```

**Chi-Square Test**

```r
chisq.test(table(df$Survived, df$Sex))
```

### 03. Correlation Analysis

```r
cor(
  df[, c("Age", "SibSp", "Parch", "Fare")],
  use = "complete.obs"
)
```

This explores numerical relationships among selected passenger features.

### 04. Train-Test Split

The dataset is divided into training and testing subsets.

<box border radius="lg" padding={3} gap={2}>
  **80% Training Data / 20% Testing Data**
  <row height="18px" radius="md" clip gap="2px">
    <box background="#2563EB" flex={8}/>
    <box background="#16A34A" flex={2}/>
  </row>
  <row justify="between">
    <row align="center" gap={1}>
      <box size="9px" radius="xs" background="#2563EB"/>
      <text color="secondary" size="xs">80% Training</text>
    </row>
    <row align="center" gap={1}>
      <box size="9px" radius="xs" background="#16A34A"/>
      <text color="secondary" size="xs">20% Testing</text>
    </row>
  </row>
</box>

```r
n <- nrow(df)

train_idx <- sample(
  seq_len(n),
  size = floor(0.8 * n)
)

train_data <- df[train_idx, ]
test_data <- df[-train_idx, ]
```

### 05. Logistic Regression Model

A Logistic Regression classifier is trained using:

- Pclass
- Sex
- Age
- Fare
- SibSp
- Parch

```r
model_logit <- glm(
  Survived ~ Pclass + Sex + Age +
    Fare + SibSp + Parch,
  data = train_data,
  family = binomial()
)

summary(model_logit)
```

### 06. Prediction & Classification

The model generates survival probabilities for the testing dataset.

```r
pred_prob <- predict(
  model_logit,
  newdata = test_data,
  type = "response"
)

pred_class <- ifelse(
  pred_prob > 0.5,
  1,
  0
)

pred_class <- factor(
  pred_class,
  levels = c(0, 1)
)
```

### 07. Confusion Matrix & Accuracy

```r
conf_matrix <- table(
  Predicted = pred_class,
  Actual = test_data$Survived
)

print(conf_matrix)

accuracy <- sum(diag(conf_matrix)) /
  sum(conf_matrix)

cat(
  "Test Accuracy:",
  round(accuracy * 100, 2),
  "%\n"
)
```

**Evaluation Metrics**

| Metric | Purpose |
|---|---|
| True Positive | Correctly predicted survival |
| True Negative | Correctly predicted non-survival |
| False Positive | Incorrectly predicted survival |
| False Negative | Missed survival prediction |
| Accuracy | Overall correct predictions |

### 08. Model Diagnostics

The project generates four standard diagnostic plots using the built-in R plotting method.

```r
par(mfrow = c(2, 2))

plot(model_logit)

par(mfrow = c(1, 1))
```

These plots help inspect model fit, residual patterns, and potentially influential observations.

<row align="center" gap={2}>
  <icon name="check-circle-filled" color="success"/>
  **Stage 03 Output:** Logistic Regression model, test predictions, confusion matrix, accuracy and diagnostic plots.
</row>

---

# 🛠️ 08 — TECHNOLOGY STACK

<div align="center">

### BUILT WITH R & STATISTICAL COMPUTING

*Simple tools powering a complete analytical workflow.*

<br/>

<img src="https://skillicons.dev/icons?i=r,git,github&theme=dark&perline=3" alt="R Git GitHub"/>

</div>

### Technology & Purpose

| Technology | Purpose |
|---|---|
| <img src="https://cdn.simpleicons.org/r/276DC3" width="22" alt="R"/> **R Programming** | Statistical computing and analysis |
| **Base R** | Data manipulation and processing |
| **R Graphics** | Statistical visualization |
| **GLM** | Logistic Regression classification |
| **CSV** | Dataset storage and exchange |
| <img src="https://cdn.simpleicons.org/git/F05032" width="22" alt="Git"/> **Git** | Version control |
| <img src="https://cdn.simpleicons.org/github/FFFFFF" width="22" alt="GitHub"/> **GitHub** | Repository hosting |

### Core Statistical Concepts

- Exploratory Data Analysis
- Median Imputation
- Min-Max Normalization
- Categorical Encoding
- Correlation Analysis
- Hypothesis Testing
- Logistic Regression
- Confusion Matrix
- Model Diagnostics

---

# 📁 09 — REPOSITORY STRUCTURE

```text
titanic-r-analysis/
│
├── README.md
│
├── tested.csv
│   └── Original Titanic passenger dataset
│
├── titanic_analysis.R
│   └── Stage 01: Data cleaning and preprocessing
│
├── titanic_cleaned.csv
│   └── Processed dataset shared between stages
│
├── week2_visualization.R
│   └── Stage 02: Statistical visualizations
│
└── week3_modeling.R
    └── Stage 03: Statistical testing and
        Logistic Regression modeling
```

### File Responsibilities

| File | Responsibility |
|---|---|
| `tested.csv` | Original passenger data |
| `titanic_analysis.R` | Data cleaning, EDA and preprocessing |
| `titanic_cleaned.csv` | Shared processed dataset |
| `week2_visualization.R` | Four statistical visualizations |
| `week3_modeling.R` | Hypothesis testing and Logistic Regression |
| `README.md` | Complete project documentation |

---

# 🚀 10 — INSTALLATION & EXECUTION

### Prerequisites

- [R Programming Language](https://www.r-project.org/)
- [RStudio Desktop](https://posit.co/download/rstudio-desktop/) (Optional)

No external R packages are required by the current scripts.

### Step 01 — Clone the Repository

```bash
git clone https://github.com/Sanhita2006/titanic-r-analysis.git
```

### Step 02 — Open Project Directory

```bash
cd titanic-r-analysis
```

### Step 03 — Execute Stage 01

```r
source("titanic_analysis.R")
```

This creates the cleaned dataset.

### Step 04 — Execute Stage 02

```r
source("week2_visualization.R")
```

This generates the four visualizations.

### Step 05 — Execute Stage 03

```r
source("week3_modeling.R")
```

This performs statistical testing, trains the Logistic Regression model, and displays its evaluation outputs.

### Execution Order

```text
tested.csv
    |
    v
titanic_analysis.R
    |
    v
titanic_cleaned.csv
    |
    +----------------------+
    |                      |
    v                      v
week2_visualization.R   week3_modeling.R
    |                      |
    v                      v
Four Charts             Model Evaluation
```

**Important:** Run the first script before running Week 2 or Week 3 because both later scripts depend on `titanic_cleaned.csv`.

---

# 🧠 11 — KEY LEARNINGS

| Area | Skills Developed |
|---|---|
| R Programming | R syntax, functions and data structures |
| Data Preparation | Importing, cleaning and transforming data |
| EDA | Understanding data distributions |
| Statistics | Hypothesis testing and correlation |
| Visualization | Creating and interpreting charts |
| Classification | Logistic Regression |
| Evaluation | Confusion matrix and accuracy |
| Diagnostics | Inspecting model diagnostic plots |
| Reproducibility | Organizing a multi-stage workflow |

---

# 🔮 12 — FUTURE ROADMAP

The following improvements can expand the analytical capabilities of this project.

| Enhancement | Proposed Improvement |
|---|---|
| Advanced EDA | More detailed passenger survival analysis |
| Visual Analytics | Correlation heatmaps and additional charts |
| Cross-Validation | More robust model validation |
| Model Comparison | Compare Logistic Regression with Decision Trees |
| Performance Metrics | Precision, Recall, F1-score and ROC-AUC |
| Feature Engineering | Create additional passenger features |
| Interactive Dashboard | Build an interactive analytics dashboard |
| Model Deployment | Create an interface for survival predictions |

<badge color="discovery">Future Scope</badge> These are planned enhancements, not existing implementations.

---

# 👩‍💻 13 — AUTHOR

<div align="center">

## SANHITA BHATTACHARJEE

**Computer Science & Engineering Student**

Interested in Data Analytics, Programming, and Technology.

<br/>

<a href="https://github.com/Sanhita2006">
<img src="https://img.shields.io/badge/GitHub-Sanhita2006-181717?style=for-the-badge&logo=github&logoColor=white" alt="GitHub Profile"/>
</a>

<br/><br/>

---

# 🚢 FROM DATA TO DECISIONS

### EXPLORE. ANALYZE. VISUALIZE. PREDICT.

*Built with R Programming and a passion for Data Analytics.*

⭐ If you find this project interesting, consider giving it a star!

</div>
