# Heart Disease Analysis Dashboard

## Project Overview

This project explores heart disease patterns using the UCI Machine Learning Repository's Cleveland Heart Disease dataset.

The analysis uses Tableau Public to create interactive visualizations that examine the relationship between heart disease and patient characteristics such as age, gender, chest pain type, and cholesterol levels.

## Project Objectives

- Analyze the relationship between chest pain type and heart disease.
- creating a complete clean Excel workbook
- Creating a well commented SQL demonstrating table and query creation
- Identify patterns using interactive Tableau visualizations.
- Present insights through an interactive dashboard.

## Dataset Information

**Dataset:** Heart Disease – Cleveland Dataset

**Source:** UCI Machine Learning Repository

**Dataset Link:** https://archive.ics.uci.edu/dataset/45/heart+disease

**Number of Records:** 303

**Important Attributes:**

| Attribute | Description |
|---|---|
| age | Patient age |
| sex | Patient gender |
| cp | Chest pain type |
| trestbps | Resting blood pressure |
| chol | Serum cholesterol |
| thalach | Maximum heart rate achieved |
| num | Heart disease diagnosis |

## Tools and Technologies

- Tableau Public
- Microsoft Excel
- GitHub
- UCI Machine Learning Repository
- Oracle Apex

## Data Preparation

The dataset was prepared by:

1. Checking and handling missing values.
2. Converting numerical chest pain codes into readable categories.
3. Grouping heart disease diagnosis values (1–4) into Heart Disease.
4. Creating gender categories.
5. Creating calculated fields for visualization.

## Dashboard Visualizations

### 1. Chest Pain Type vs Heart Disease
A bar chart comparing patients with and without heart disease across the four chest pain categories.

### 2. Heart Disease by Gender
A comparison of heart disease distribution between male and female patients.

### 3. Cholesterol vs Heart Disease
A box-and-whisker plot comparing cholesterol distributions between the two diagnosis groups.

### 4. Heart disease by age group
A bar chart which compares the rate of heart disease per age group.

## Interactive Filters

The Tableau dashboard includes:

- Age
- Sex
- Chest Pain Type

These filters allow users to explore different patient groups.

## Tableau Public Dashboard

**Live Dashboard Link:**

https://us-east-1.online.tableau.com/#/site/alwayne-cb6b1e6e1a/workbooks/6226810?:origin=card_share_link

## Dashboard Screenshot

<img width="958" height="601" alt="Screenshot (20)" src="https://github.com/user-attachments/assets/9a714511-6d93-4e25-b967-132a2a505af5" />


## Key Findings

1. Examine which chest pain category has the highest proportion of heart disease.
2. Compare heart disease percentages between male and female patients.
3. Investigate differences in cholesterol distributions between diagnosis groups.

## Recommendations

- Consider chest pain characteristics alongside other clinical measurements.
- Evaluate age and gender patterns when studying cardiovascular health.
- Interpret cholesterol levels as part of a broader cardiovascular assessment.
- Avoid using individual dataset variables as standalone diagnostic indicators.

## Critical Reflection

The Cleveland dataset contains only 303 patient records from the Cleveland Clinic, with the cleaned version having even less, limiting its representativeness of the wider population. It may not adequately capture differences across ethnic groups, socioeconomic backgrounds, geographical locations, and healthcare settings. Some demographic and lifestyle information is also unavailable, while historical data collection and measurement practices may introduce limitations. The findings should therefore be interpreted as associations within this dataset rather than universal conclusions about heart disease. Ethical care is necessary to avoid misleading medical interpretations or treating gender and other characteristics as direct causes of disease.

## Conclusion

This project demonstrates how interactive data visualization can help explore patterns in heart disease data. Tableau makes it possible to compare patient groups and communicate findings through accessible visualizations.



## Author

Alwayne Foster

GitHub: https://github.com/YourUsername
