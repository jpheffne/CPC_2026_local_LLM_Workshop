# CPC_2026_local_LLM_Workshop
Joseph Heffner
July 9th, 2026

## Getting Started

Open `CPC_2026_local_LLM_Workshop.Rproj` in RStudio before running any scripts. This sets 
the working directory to the project root so all relative file paths resolve 
correctly.

## Folder Structure

### `analysis/`
Contains scripts and R Markdown files for data analysis and live sentiment analysis. 

- `amazon_reviews_analysis.Rmd` — Analysis of the `amazon_reviews.csv` file
- `ollamar_example.R` — Example script demonstrating how to run local LLM 
  sentiment scoring using the `ollamar` package.

### `data/`
Contains processed data used in the analysis.

- `amazon_reviews.csv` — A small dataset of Amazon product reviews. Full dataset (~50GB) can be found on Kaggle by Cynthia Rempel: [Amazon US Customer Reviews Dataset](https://www.kaggle.com/datasets/cynthiarempel/amazon-us-customer-reviews-dataset).
- `ollama/` — Precomputed sentiment analysis of the `amazon_reviews.csv` using different LLMs run via Ollama on Yale's HPC Cluster.

### `graphs/`
Contains graphs from `amazon_review_analysis.Rmd` but I would encourage you to make your own to add :)

### `study_docs/`
Contains `download_instructions_workshop.doc` for downloading the necessary programs. 
