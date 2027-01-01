# Screen Time: The Silent Productivity Killer

### A Data-Driven Analysis Using R and Machine Learning

A data science project investigating the relationship between daily screen time and productivity using statistical analysis and machine learning techniques.

## About the Project

This project analyses how digital habits and daily behavioural patterns influence productivity.

Using a 60-day dataset, it explores the relationship between screen time, social media usage, working hours, sleep duration, phone unlock frequency and productivity scores.

The project also includes an interactive Shiny application that predicts productivity based on user-provided behavioural inputs.

## Objectives

- Analyse the relationship between screen time and productivity.
- Identify behavioural factors influencing productivity.
- Apply statistical and machine learning models.
- Compare model performance.
- Develop an interactive productivity prediction application.

## Technologies & Libraries

- **Language:** R
- **IDE:** RStudio
- **Data Visualisation:** ggplot2
- **Data Manipulation:** dplyr
- **Model Training:** caret
- **Machine Learning:** randomForest
- **Web Application:** Shiny

## Methodology

1. Dataset loading and inspection.
2. Data cleaning and preprocessing.
3. Exploratory Data Analysis (EDA).
4. Correlation analysis.
5. Training and testing data split (80:20).
6. Multiple Linear Regression.
7. Random Forest Regression.
8. Model evaluation and comparison.
9. Interactive prediction using Shiny.

## Machine Learning Models

**1. Multiple Linear Regression**

Used to understand the relationship between behavioural variables and productivity scores.

**2. Random Forest Regression**

Used to capture potentially non-linear relationships and improve prediction performance.

## Key Findings

- Screen time has a negative relationship with productivity.
- Social media usage is another important negative predictor.
- Sleep duration and working hours show positive relationships with productivity.
- Phone unlock frequency has a comparatively weaker relationship.

## Interactive Application

The Shiny application allows users to enter:
- Daily screen time
- Social media usage
- Work hours
- Sleep hours
- Phone unlock count

It then generates a predicted productivity score.

## Application Preview

![Productivity Predictor](productivity-predictor.png)

## Project Structure

```text
screen-time-productivity-analysis/
│
├── app.R
├── project.R
├── screen_time_dataset.csv
└── README.md
```

## How to Run

1. Install R and RStudio.
2. Clone or download this repository.
3. Open the project folder in RStudio.
4. Install the required packages:

```r
install.packages(c(
  "ggplot2",
  "dplyr",
  "caret",
  "randomForest",
  "shiny"
))
```

5. Run `project.R` for data analysis and model training.
6. Run `app.R` to launch the Shiny application.

## Authors

**Priyal Rathi & Aaditya Kishore**

Department of Computer Science and Engineering  
UPES, Dehradun
