#FRED Financial Analysis

#Libraries

library(tidyverse)

library(ggplot2)

library(dplyr)

# 1. Loading the data from the FRED website (no API)

SP_500 <- read.csv("https://fred.stlouisfed.org/graph/fredgraph.csv?bgcolor=
                   %23ebf3fb&chart_type=line&drp=0&fo=open%20sans&graph_bgcolor=
                   %23ffffff&height=450&mode=fred&recession_bars=on&txtcolor=%23
                   444444&ts=12&tts=12&width=1320&nt=0&thu=0&trc=0&show_legend=
                   yes&show_axis_titles=yes&show_tooltip=yes&id=SP500&scale=left
                   &cosd=2021-03-05&coed=2026-03-05&line_color=%230073e6&link_va
                   lues=false&line_style=solid&mark_type=none&mw=3&lw=3&ost=-999
                   99&oet=99999&mma=0&fml=a&fq=Daily%2C%20Close&fam=avg&fgst=lin
                   &fgsnd=2020-02-01&line_index=1&transformation=lin&vintage_dat
                   e=2026-03-06&revision_date=2026-03-06&nd=2016-03-07")

# 2. Cleaning the data

#Removing the missing data

sp500_clean <- na.omit(SP_500) 

#Setting the Observation date column to date format

sp500_clean$observation_date <- as.Date(sp500_clean$observation_date,
                                        format = "%Y-%m-%d")

#Renaming the observation date and SP500 column

colnames(sp500_clean) <- c('Date', 'Price')

#Descriptive statistics

summary(sp500_clean)

sd(sp500_clean$Price)

# 2. Plotting the S&P 500

ggplot(
  data = sp500_clean,
  aes(x=observation_date, y=SP500)
) + 
  geom_line(color='red') + 
  theme_minimal() +
  labs(
    title = 'S&P 500',
    x='Prices',
    y='Year'
  )


# 3. Calculating Daily Returns

sp500_clean <- sp500_clean %>%
  mutate(daily_return = (Price - lag(Price)) / lag(Price))

# Plotting the daily returns percentage

ggplot(
  data = sp500_clean,
  aes(x=Date, y=daily_return)
) + 
  geom_line(color='red') +
  theme_minimal() +
  labs(
    title = 'Daily Return Percentage',
    x='Year',
    y='Return'
  )

# 4. Calculating the volatility of the S&P 500 

#Daily
daily_vol <- sd(sp500_clean$daily_return, na.rm = TRUE)

#Annual
annual_vol <- sd(sp500_clean$daily_return, na.rm = TRUE) * sqrt(252)
