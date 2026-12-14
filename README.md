**AI Assistance Declaration:** I used ChatGPT for synthetic data preparation, formula suggestions, R troubleshooting, chart formatting and documentation. Prompts used:

- “Explain what sections a good GitHub README for an R data analysis project should include.”
- “Revise the sections list so it’s concise and uses Markdown headers and bullet formatting.”
- “Check the Markdown syntax for correctness and readability.”
- “Generate a professional README.md file using Markdown.”
- “Add sections for Installation, Example Code, and License. Keep tone concise and professional.”
- “Review the Markdown for syntax errors and suggest 2 improvements for clarity.”
- “please create all final files”

I verified outputs using Google Sheets, independent checks in R, manual record comparisons and visual inspection of the exported chart. All final calculations are done by myself. I am responsible for the accuracy and originality of this work.

# Municipal Water Infrastructure Asset Analysis

**Shoumen Paul** · CDI College · BDA400 – Data Science Tools and Techniques  
Repository `markdown-buddy-shoumenpaul`

## Overview

This project uses R to analyse 20 synthetic water mains with a combined length of **5,239.9 metres**. It compares pipe materials, lengths and condition ratings across the inventory.

## Project objectives

- Check asset identifiers, measurements and inspection dates for inconsistencies.
- Compare the inventory by main type, material and condition.
- Summarize pipe lengths and visualize the number of mains in each condition category.

## Results

![Asset counts by condition. Excellent 4, Good 5, Fair 5, Poor 4, Very Poor 2.](./images/water_asset_condition.png)

[Open the full-size condition chart](./images/water_asset_condition.png)

Good and Fair were the most common ratings, with five mains each. Four mains were rated Poor and two were rated Very Poor. Each bar counts individual mains. To find how many metres of pipe fall into each category, a reader would need to group and sum the lengths by rating.

| Inventory feature | Distribution |
|---|---|
| Main type | 13 distribution mains and 7 transmission mains |
| Material | 7 PVC, 5 ductile iron, 4 cast iron and 4 steel |

| Pipe length statistic | Metres |
|---|---:|
| Total | 5,239.900 |
| Minimum | 105.200 |
| Median | 215.350 |
| Mean | 261.995 |
| Maximum | 520.000 |

The table shows three decimal places to preserve the mean reported by R. The input measurements have one decimal place.

## Project files

| Path | Purpose |
|---|---|
| `README.md` | Project overview, findings and instructions |
| `water_assets.csv` | Input data with one main per row |
| `water_asset_analysis.R` | Data checks, statistical summaries and chart |
| [water_asset_analysis.Rmd](water_asset_analysis.Rmd) | Script documentation and annotated R examples |
| `images/water_asset_condition.png` | Exported chart displayed above |

## Dataset

| Field | Meaning |
|---|---|
| `Asset_ID` | Unique identifier such as WM001 |
| `Asset_Type` | Distribution Main or Transmission Main |
| `Installation_Year` | Year the main was installed |
| `Material` | Pipe material |
| `Diameter_mm` | Diameter in millimetres |
| `Length_m` | Length in metres |
| `Condition_Rating` | 1 = Excellent, 2 = Good, 3 = Fair, 4 = Poor, 5 = Very Poor |
| `Inspection_Year` | Year the main was inspected |

## Installation

Tested on Windows with R 4.6.2 and RStudio Desktop.

1. Install [R](https://cran.r-project.org/) and [RStudio Desktop](https://posit.co/download/rstudio-desktop/).
2. Extract the repository and keep the CSV and R script in the same folder.
3. In RStudio, choose **File → New Project → Existing Directory** and select the extracted project folder.
4. Run this command once in the Console to install the plotting packages.

```r
install.packages(c("ggplot2", "scales"))
```

To render the documentation, install `rmarkdown` and `knitr` if needed. Open `water_asset_analysis.Rmd` in RStudio and select **Knit → Knit to HTML**.

## Usage and Example Code

### Running the analysis

1. Open `water_asset_analysis.R` in the project folder.
2. In the script editor, press **Ctrl+A** and then **Ctrl+Enter**.
3. Review the Console and **Plots** pane.

### Example code

Run this excerpt from the project folder to preview the first six records and check the dataset dimensions.

```r
water_assets <- read.csv("water_assets.csv")
head(water_assets)
dim(water_assets)
```

### Expected outputs

- A preview of six records and dimensions of 20 rows by 8 columns.
- Quality checks, frequency tables and pipe length statistics in the Console.
- A bar chart in **Plots**. Export it separately to `images/water_asset_condition.png` if the data changes.

## Methodology

1. Import the CSV and inspect the field names, data types and dimensions.
2. Check for missing values, duplicate IDs, non-positive measurements and inspection years that precede or equal installation years.
3. Review the range of condition ratings and count mains by type, material and rating.
4. Summarize pipe lengths and plot the ratings in order from Excellent to Very Poor.

## Validation and limitations

Google Sheets provided the initial summaries. Independent checks in R found no `NA` values, duplicate identifiers or non-positive pipe dimensions. Each inspection year followed the corresponding installation year. The chart counts matched the spreadsheet.

All records are fictional and intended for education. The condition ratings cannot establish maintenance priorities for a real municipal network.

## License

The author has not selected a licence for this project.

## AI Assistance Disclosure

ChatGPT helped draft synthetic records and spreadsheet checks, troubleshoot the chart and organize the README. The main documentation prompts asked for a section list, a concise Markdown outline, a syntax review and a README based on the project summary. A follow-up prompt requested concise Installation, Example Code and License sections.

During review, I corrected the display of pipe lengths, rechecked a missing-value discrepancy and replaced a plotting placeholder with `Condition_Rating`. I connected the ggplot2 layers, re-exported a compressed chart and compared its labels with the frequency table.

The final review simplified the overview and separated the instructions, example code and expected outputs.
