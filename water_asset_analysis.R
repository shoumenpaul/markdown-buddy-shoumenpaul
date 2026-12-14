# ============================================================
# Municipal Water Infrastructure Asset Analysis
# ============================================================
# Author: Shoumen Paul
# Institution: CDI College
# Course: BDA400 - Data Science Tools and Techniques
# Assignment: Assignment 1 - Markdown Buddy
# Dataset: water_assets.csv
# Data Source: Synthetic educational dataset
# ============================================================

# Purpose:
# Import and examine synthetic municipal water infrastructure
# asset records using R.

# ============================================================
# Section 1 - Import Dataset
# ============================================================
water_assets <- read.csv("water_assets.csv")

# ============================================================
# Section 2 - Preview and Examine Dataset Structure
# ============================================================

# Display the first six records
head(water_assets)
# Check dataset dimensions
dim(water_assets)
# Display column names
names(water_assets)
# Examine variable types and dataset structure
str(water_assets)
# ============================================================
# Section 3 - Data Quality Verification
# ============================================================

# Check for missing values
sum(is.na(water_assets))
# Check for duplicate asset identifiers
sum(duplicated(water_assets$Asset_ID))
# Examine unique asset types
unique(water_assets$Asset_Type)
# Examine unique pipe materials
unique(water_assets$Material)
# Check the range of condition ratings
range(water_assets$Condition_Rating)
# Check for invalid pipe diameters
sum(water_assets$Diameter_mm <= 0)
# Check for invalid pipe lengths
sum(water_assets$Length_m <= 0)
# Check installation and inspection year consistency
sum(water_assets$Installation_Year >= water_assets$Inspection_Year)
# ============================================================
# Section 4 - Descriptive Analysis
# ============================================================

# Frequency distribution of asset types
table(water_assets$Asset_Type)
# Frequency distribution of pipe materials
table(water_assets$Material)
# Frequency distribution of condition ratings
table(water_assets$Condition_Rating)
# Calculate total pipe length in metres
sum(water_assets$Length_m)
# Calculate average pipe length in metres
mean(water_assets$Length_m)
# Identify minimum pipe length
min(water_assets$Length_m)
# Identify maximum pipe length
max(water_assets$Length_m)
# Calculate median pipe length
median(water_assets$Length_m)
# Display descriptive statistics for pipe length
summary(water_assets$Length_m)

# ============================================================
# Section 5 - Data Visualization
# ============================================================

# Load the ggplot2 visualization package
library(ggplot2)

# Create a bar chart showing asset condition distribution
ggplot(water_assets,
       aes(x = factor(Condition_Rating),
           fill = factor(Condition_Rating))) +
  
  geom_bar(width = 0.7) +
  
  # Apply descriptive condition labels
  scale_x_discrete(
    labels = c("Excellent", "Good", "Fair",
               "Poor", "Very Poor")
  ) +
  
  # Apply meaningful condition-based colours
  scale_fill_manual(
    values = c("#1B7837", "#7FBF7B", "#F2C94C",
               "#F2994A", "#D73027")
  ) +
  
  # Display asset counts above each bar
  geom_text(
    stat = "count",
    aes(label = after_stat(count)),
    vjust = -0.5,
    size = 4,
    fontface = "bold"
  ) +
  
  # Add chart title and axis labels
  labs(
    title = "Municipal Water Infrastructure Condition Assessment",
    subtitle = "Distribution of Synthetic Water Main Assets by Condition",
    x = "Asset Condition",
    y = "Number of Assets",
    caption = "Source: Synthetic educational dataset | Shoumen Paul"
  ) +
  
  # Apply a professional chart theme
  theme_minimal(base_size = 12) +
  
  theme(
    legend.position = "none",
    plot.title = element_text(
      face = "bold",
      size = 15,
      hjust = 0.5
    ),
    plot.subtitle = element_text(
      size = 11,
      hjust = 0.5
    ),
    axis.title = element_text(face = "bold"),
    panel.grid.major.x = element_blank(),
    panel.grid.minor = element_blank()
  ) +
  
  # Adjust vertical axis and label spacing
  scale_y_continuous(
    breaks = scales::breaks_width(1),
    expand = expansion(mult = c(0, 0.15))
  )