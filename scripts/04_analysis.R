library(readr)
library(dplyr)

df <- read_csv("output/cleaned_unicorn_data.csv")

yearly_count <- df %>%
  mutate(Year = format(`Date Joined`, "%Y")) %>%
  group_by(Year, Industry) %>%
  summarise(New_Unicorns = n(), .groups = "drop")

genai <- yearly_count %>%
  filter(Industry == "GenAI") %>%
  arrange(Year) %>%
  mutate(Growth_Rate = (New_Unicorns - lag(New_Unicorns)) / lag(New_Unicorns) * 100)

print(genai)

genai_numeric <- genai %>%
  mutate(Year = as.numeric(Year))
  

# Note: this version skips 2020 (no GenAI unicorns that year). See the full-year correlation below.

correlation <- cor(genai_numeric$Year, genai_numeric$New_Unicorns)
print(paste("Correlation:", round(correlation, 3)))

genai_full <- tibble(Year = 2018:2025) %>%
  left_join(select(genai_numeric, Year, New_Unicorns), by = "Year") %>%
  mutate(New_Unicorns = coalesce(New_Unicorns, 0L))

print(genai_full)

correlation_full <- cor(genai_full$Year, genai_full$New_Unicorns)
print(paste("Correlation (all years 2018-2025):", round(correlation_full, 3)))