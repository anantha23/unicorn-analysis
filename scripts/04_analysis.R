genai <- yearly_count %>%
  filter(Industry == "GenAI") %>%
  arrange(Year) %>%
  mutate(Growth_Rate = (New_Unicorns - lag(New_Unicorns)) / lag(New_Unicorns) * 100)

print(genai)


genai_numeric <- genai %>%
  mutate(Year = as.numeric(Year))

correlation <- cor(genai_numeric$Year, genai_numeric$New_Unicorns)
print(paste("Correlation:", round(correlation, 3)))