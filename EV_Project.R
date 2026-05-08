library(tidyverse)
library(tidytext)

# Washington EV Data as DataFrame
ev_df <- read.csv("Electric_Vehicle_Population_Data.csv")

# Data Cleaning
ev_df %>% distinct()

sum(is.na(ev_df))

# Columns with null values 
colSums(is.na(ev_df))

# Rows with null values in Postal.Code
ev_df[is.na(ev_df$Postal.Code), ]

# Rows with null values in Legislative.District
ev_df[is.na(ev_df$Legislative.District), ]
## I don't think these null values will have a significant impact on the analysis

# Count of records outside WA
ev_df %>% 
  filter(State != "WA") %>% 
  count()

# Remove records outside WA
ev_df <- ev_df %>% 
  filter(State == "WA")

# Re-check columns with null values
colSums(is.na(ev_df))

# General overview of data
colnames(ev_df)

glimpse(ev_df)

# Range of Model.Year
min(ev_df$Model.Year)

max(ev_df$Model.Year)


# EDA
summary(ev_df$Electric.Range, na.rm = TRUE) # There seems to be a lot of 0s

# Count 0s
ev_df %>% 
  filter(Electric.Range == 0) %>% 
  count()
# Over half the rows have electric range of 0. This will skew any analysis I do on the data

# Count battery range not researched
unique(ev_df$Clean.Alternative.Fuel.Vehicle..CAFV..Eligibility)

ev_df %>% 
  select(Clean.Alternative.Fuel.Vehicle..CAFV..Eligibility) %>% 
  group_by(Clean.Alternative.Fuel.Vehicle..CAFV..Eligibility) %>% 
  count()

# Vehicles with no recorded range  
ev_df %>% 
  select(Make, 
         Model, 
         Model.Year, 
         Electric.Range) %>% 
  group_by(Make, Model, Model.Year) %>% 
  filter(Electric.Range == 0) %>% 
  arrange(Make, Model, Model.Year)

# Make graph of range w/o 0 
ev_df %>% 
  filter(Electric.Range != 0) %>% 
ggplot(aes(x = Electric.Range)) +
  geom_histogram() +
  theme_minimal()+
  theme(axis.title.y = element_blank())+
  labs(
    title = "Distribution of Range ",
    x = "Range"
  )

# 2 clusters because of BEV and PHEV?

# Hypothesis BEV vs PHEV range
# H0: there is no significant difference between the range of BEV and PHEV
# H1: There is a significant difference between the range of BEV and PHEV

t.test(Electric.Range ~ Electric.Vehicle.Type, data=ev_df)

# Reject null hypothesis. Avg BEV range is 8.3-9.1 more than avg PHEV


# BEV VS PHEV
ev_df %>% 
  select(Electric.Vehicle.Type) %>% 
  group_by(Electric.Vehicle.Type) %>% 
  count()

ggplot(ev_df, aes(x = Electric.Vehicle.Type)) +
  geom_bar()

# Make Top 10 makes BEV vs PHEV  Interesting (impressive?)
ev_df %>% 
  count(Electric.Vehicle.Type, Make, sort = TRUE) %>% 
  group_by(Electric.Vehicle.Type) %>% 
  slice_max(n, n = 10) %>% 
  ungroup() %>% 
  ggplot(aes(x = reorder_within(Make, n, Electric.Vehicle.Type), y = n, fill = Make)) +
  geom_col() +
  scale_x_reordered()+
  coord_flip() +
  facet_wrap(~Electric.Vehicle.Type, scales = "free_y") +
  theme_minimal() +
  theme(axis.title.x = element_blank(),
        legend.position = "none") +
  labs(
    title = "Top 10 EV Makes, BEV vs. PHEV",
    x = "Make"
  ) 


# Counts of make and model
ev_df %>% 
  select(Make, 
         Model, 
         Model.Year, 
         Electric.Range) %>% 
  group_by(Make, Model, Model.Year) %>% 
  arrange(Make, Model, Model.Year) %>% 
  count()

length(unique(ev_df$Make))

# Top 10 EV Makes  Interesting
ev_df %>% 
  count(Make, sort = TRUE) %>% 
  slice_head(n = 10) %>% 
  ggplot(aes(x = reorder(Make, n), y = n)) +
  geom_col() +
  coord_flip() +
  labs(
    title = "Top 10 EV Makes",
    x = "Make",
    y = "Count"
  )
  

# Top EV Models
ev_df %>% 
  count(Model, Make, sort = TRUE) %>% 
  slice_head(n = 5) %>% 
  ggplot(aes(x = reorder(Model, n), y = n, fill = Make)) +
  geom_col() +
  labs(
    title = "Top 5 EV Models",
    x = "Make",
    y = "Count"
  )
