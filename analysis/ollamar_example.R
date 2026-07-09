###### Using Local LLM Example ######
#
# Author: Joseph Heffner
# Date: 07/08/2026
#

## Libraries
library(here)        # relative paths
library(tidyverse)   # tidy functions
library(ollamar)     # ollama
library(lubridate)   # date times

## Paths
dir_parent <- here()
dir_data <- file.path(dir_parent, "data")

## Load data
df <- read_csv(file.path(dir_data, "amazon_reviews.csv"))
sentiment_instructions <- readLines(file.path(dir_data, "sentiment_instructions.txt"))

# If you prefer to modify the sentiment instructions
#sentiment_instructions <- paste0(
#  "The following text is a response to a prompt. ",
#  "Please provide an integer sentiment rating between 0 (very negative) ",
#  "and 10 (very positive) for the following text. ",
#  "Do not respond with anything besides an integer."
#)


###### Sentiment analysis ######
# make sure to open ollama GUI
test_connection()                # ensures ollama is open and hosting        
model_name <- "gemma3:1b"        # LLM model 


## Let's start by looping through just a few reviews
df_subset <- df |> 
  slice(1:10) |>
  select(product_title, review_body, stars)

df_subset$sentiment <- NA_real_
df_subset$sentiment_model <- model_name

for (i in seq_len(nrow(df_subset))) {
  # Get sentiment
  response <- chat(
    model = model_name, 
    messages = list(
      list(role = "system", content = sentiment_instructions), 
      list(role = "user", content = df_subset$review_body[i])
    ),
    output = "text", 
    temperature = 0
  )
  
  # Store
  df_subset$sentiment[i] <- response
  cat(i, "/", nrow(df_subset), "\n")
}


# Check sentiment ratings and convert to numbers
# Allows you to see if the model responded with more than integers
df_subset$sentiment <- as.numeric(df_subset$sentiment)
hist(df_subset$sentiment)


## Clean up and shut down ######
# if you've opened ollama terminal can type "/bye" and "exit"
# otherwise can close ollama if you want

