**AI Assistance Declaration:** I used ChatGPT to suggest reflection questions and edit my written responses for clarity and Markdown formatting. Prompts used include “what would be reflecrtion questions?” and “can you please include reflection questions and recreate all files for final submission?” I verified the project results using Google Sheets, RStudio and visual inspection of the exported chart. All final calculations are done by myself. I am responsible for the accuracy and originality of this work.

# Reflection on AI-assisted documentation

**Shoumen Paul** · CDI College · BDA400 · Assignment 1  
Municipal Water Infrastructure Asset Analysis

## 1. How did AI help you create and improve your README and R Markdown documentation?

AI helped me decide what a reader would need to know before opening my R script. For the README, I used its suggestions to organize the project files, installation instructions and findings. Putting the eight dataset fields in a table made it easy to look up the units for pipe length and diameter.

In R Markdown, AI helped me explain the code in plain English and group related examples under headings. The most useful change was adding instructions for reproducing the analysis. A reader can now see that knitting displays the examples and that running the R script produces the calculations. This saved me time on formatting and made the instructions clearer.

## 2. What errors or limitations did you encounter, and how did you verify and correct them?

One problem came up when I tried to preview the README. I copied the R Console prompt symbols along with the command. R reported an unexpected `>`. I ran the command again without the extra symbols and checked that the HTML file opened.

I also learned that a successful export still needs a visual check. My first chart looked compressed, so I exported it again at 10 by 6 inches. I compared the five bar labels with the frequency table in Google Sheets and checked that the chart appeared in the knitted report. These checks helped me catch problems that a file existence check alone would have missed.

## 3. What did you learn about ethical AI use, and how will you apply these lessons in future projects?

I learned that I am responsible for what the documentation claims. For example, the chart counts water mains. A short main and a long main each contribute one count, so I cannot use the chart alone to say how many metres of pipe are in poor condition. I need to check that each conclusion matches what the analysis measures.

In future projects, I will use synthetic examples when asking for help, keep confidential information out of prompts and record where AI contributed. Before sharing a report, I will test the instructions, compare the results with my own calculations and review the wording for claims the data cannot support.
