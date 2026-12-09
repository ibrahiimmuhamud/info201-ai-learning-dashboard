# AI Use and Science Scores

An INFO 201 group project at the University of Washington.

**[Open the dashboard](https://ibrahiimmuhamud.github.io/info201-ai-learning-dashboard/)**

Authors: Mohamed Nasir, Ibrahiim Muhamud, Salah Kassim, and Hafid Hassan.

## Our questions

1. How often do daily AI users have higher adjusted science scores than students who never or almost never use AI?
2. How is national internet use related to that score difference?
3. How does accounting for socioeconomic background change the comparison across internet-use groups?

The dashboard joins OECD PISA 2025 science-score estimates with World Bank internet-use data for 2024. The analysis uses 78 countries and economies with the measurements needed for all three questions.

## Explore the charts

All three charts use Plotly. Hover to see values, drag on the scatterplot to zoom, double-click to reset, and click a legend label on the grouped chart to hide or show that series.

## Files

- `INFO201_Final_Dashboard.qmd`: the dashboard source and visible R code.
- `index.html`: the rendered, self-contained dashboard served by GitHub Pages.
- `data/`: the original source snapshots, prepared OECD extract, joined data, analysis sample, exclusions, and chart summaries.
- `prepare_oecd.R`: recreates the OECD CSV from the original workbook cells selected in our Join Data project.
- `assets/`: the workflow diagram and a short spacing rule.

## Data sources

- [OECD PISA 2025 Table I.B1.4.61](https://stat.link/xmra2f), learning-purpose scores, version 1, September 8, 2026.
- [World Bank / International Telecommunication Union: Individuals using the Internet](https://data.worldbank.org/indicator/IT.NET.USER.ZS), indicator `IT.NET.USER.ZS`, observation year 2024.
- Background reading: [UNESCO, Guidance for generative AI in education and research](https://www.unesco.org/en/articles/guidance-generative-ai-education-and-research), Miao and Holmes, 2023.

The snapshots are the same files used in Join Data. On December 7, 2026, the OECD workbook matched a fresh official download, and all 217 retained World Bank observations, including missing values, matched the API response.

## Render the dashboard

Download the repository and keep its folders together. You need R, Quarto, and these R packages:

```r
install.packages(c("readr", "dplyr", "tidyr", "ggplot2", "plotly", "knitr"))
```

Open the QMD in RStudio and select **Render**, or run this command from the repository folder:

```sh
quarto render INFO201_Final_Dashboard.qmd
```

The output is `index.html`. Rendering uses the saved data and does not need a live data download. The HTML can also be opened directly without R.

The prepared OECD CSV is included. To recreate it from the workbook, install `readxl` and run:

```sh
Rscript prepare_oecd.R
```
