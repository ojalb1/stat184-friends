# Sleep and Late-Night Phone Habits

STAT 184 Final Group Project (Fall 2026)

**Group members:** Ojal Bhattarai, Kevin Nguyen, Rajath Babu Krishna, Laiya Marrow

## Question

Do chronotype, the app used in bed before sleep, and use of a blue-light
filter each make a difference in how many total hours of sleep a person gets?

## Data

| Source | Link | License |
|---|---|---|
| *The Bedtime Addiction: Sleep Debt & Screen Time*, by Samar Talwar (Kaggle) | <https://www.kaggle.com/datasets/samartalwar/sleep-debt-and-screen-time-late-night-phone-habits> | [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) |


## How to render the report

1. Clone this repository and open `stat184-friends.Rproj` in RStudio or
   Posit Cloud.
2. Install the packages once, in the Console:
   `install.packages(c("tidyverse", "knitr"))`
3. Choose **Session > Restart R**.
4. Open `report.qmd` and click **Render**. Use the arrow next to Render and
   choose **Render MS Word** for the Word version.

The report reads only files in this repository, so it needs no internet
connection or API key.

## Files

| File or folder | What it is |
|---|---|
| `README.md` | This page: question, data, how to render, file guide |
| `report.qmd` | The Quarto report (all code and writing) |
| `report.html` | Rendered report (HTML) |
| `report.docx` | Rendered report (Word) |
| `R/functions.R` | Our function `summarise_sleep()`, loaded by the report |
| `data/raw/` | The original Kaggle CSV, unchanged |
| `Analysis.R` | Early draft of the hypothesis tests (now moved into `report.qmd`) |
| `Stat184ProjectExploratoryAnyalysis.R` | Early draft of the summary statistics and plots (now moved into `report.qmd`) |
| `Stat 184 Final Project Working Report.pdf` | Our working draft of the report text |
| `ai-log-*.md` | Each member's AI use log |

## Plan

1. **Question:** compare mean total sleep hours across groups of three
   factors: chronotype (3 groups), primary bedtime app (6 groups) and
   blue-light filter (on or off).
2. **Data:** one Kaggle data set. We do not join a second data set; we
   confirmed with the instructor on December 3 that a single data set was
   acceptable for our project.
3. **Wrangling:** check for missing values; keep only the variables we use;
   recode the filter variable from 0/1 to "Filter off"/"Filter on" and set
   the order of the chronotype and app groups; remove impossible sleep
   values; summarise sleep by group with our own function,
   `summarise_sleep()`, used three times.
4. **Exploring:** summary statistics table and a histogram of total sleep
   hours.
5. **Analysis:** one-way ANOVA for chronotype, one-way ANOVA for bedtime
   app, and a two-sample t-test for the blue-light filter.
6. **Graphics:** boxplots of sleep by group and a narrative graphic.

## AI use and other code sources
