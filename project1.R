dat <- read.csv("femaleMiceWeights.csv")

library(dplyr)

controls <- filter(dat, Diet=="chow")
controls <- select(controls, Bodyweight)
unlist(controls)

controls <- filter(dat, Diet=="chow") |> select(Bodyweight) |> unlist()
controls

msleep <- read.csv("msleep_ggplot2.csv")
View(msleep)

sleepData <- select(msleep, name, sleep_total)
head(sleepData)

head(select(msleep, -name))

msleep |> select(name:order) |> head(n=10)
View(msleep)

msleep |> select(starts_with("sl")) |> head(n=10)
msleep |> select(starts_with("sl")) 

msleep |> filter(sleep_total>=16) |> select(contains("sleep"))
msleep |> filter(sleep_total>=16) |> select(name)

msleep |>
  select(name, order, sleep_total) |>
  arrange(name, sleep_total) |> 
  head(n=10)


msleep %>% 
  group_by(order) %>%
  summarise(avg_sleep = mean(sleep_total), 
            min_sleep = min(sleep_total), 
            max_sleep = max(sleep_total),
            total = n())


msleep |>
  mutate(rem_proportion = sleep_rem / sleep_total, 
         bodywt_grams = bodywt * 1000) |>
  head(n=7)
