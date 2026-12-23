library(depmixS4)
library(ggplot2)

# Read the dataset
methane_df <- read.csv("C:\\Users\\Furkan Kahveci\\Desktop\\MultiHMM\\hmmdata.csv")

# Check columns
colnames(methane_df)

# Build the combined dataset with all 8 reactors
# (Adjust the variable names below if they differ in your CSV)
all_reactors_df <- data.frame(
  methane = methane_df$methane,
  
  fostac1 = methane_df$fostac1, ph1 = methane_df$ph1, temp1 = methane_df$temp1,
  oxidationreduction1 = methane_df$oxidationreduction1,
  inputvolume1 = methane_df$inputvolume1, drysubstrate1 = methane_df$drysubstrate1,
  
  fostac2 = methane_df$fostac2, ph2 = methane_df$ph2, temp2 = methane_df$temp2,
  oxidationreduction2 = methane_df$oxidationreduction2,
  inputvolume2 = methane_df$inputvolume2, drysubstrate2 = methane_df$drysubstrate2,
  
  fostac3 = methane_df$fostac3, ph3 = methane_df$ph3, temp3 = methane_df$temp3,
  oxidationreduction3 = methane_df$oxidationreduction3,
  inputvolume3 = methane_df$inputvolume3, drysubstrate3 = methane_df$drysubstrate3,
  
  fostac4 = methane_df$fostac4, ph4 = methane_df$ph4, temp4 = methane_df$temp4,
  oxidationreduction4 = methane_df$oxidationreduction4,
  inputvolume4 = methane_df$inputvolume4, drysubstrate4 = methane_df$drysubstrate4,
  
  fostac5 = methane_df$fostac5, ph5 = methane_df$ph5, temp5 = methane_df$temp5,
  oxidationreduction5 = methane_df$oxidationreduction5,
  inputvolume5 = methane_df$inputvolume5, drysubstrate5 = methane_df$drysubstrate5,
  
  fostac6 = methane_df$fostac6, ph6 = methane_df$ph6, temp6 = methane_df$temp6,
  oxidationreduction6 = methane_df$oxidationreduction6,
  inputvolume6 = methane_df$inputvolume6, drysubstrate6 = methane_df$drysubstrate6,
  
  fostac7 = methane_df$fostac7, ph7 = methane_df$ph7, temp7 = methane_df$temp7,
  oxidationreduction7 = methane_df$oxidationreduction7,
  inputvolume7 = methane_df$inputvolume7, drysubstrate7 = methane_df$drysubstrate7,
  
  fostac8 = methane_df$fostac8, ph8 = methane_df$ph8, temp8 = methane_df$temp8,
  oxidationreduction8 = methane_df$oxidationreduction8,
  inputvolume8 = methane_df$inputvolume8, drysubstrate8 = methane_df$drysubstrate8,
  
  dailymethane = methane_df$dailymethane
)

all_reactors_df <- na.omit(all_reactors_df)

# --- Fit 3-state HMM ---
model_all <- depmix(
  response = list(
    methane ~ 1,
    
    fostac1 ~ 1, ph1 ~ 1, temp1 ~ 1, oxidationreduction1 ~ 1, inputvolume1 ~ 1, drysubstrate1 ~ 1,
    fostac2 ~ 1, ph2 ~ 1, temp2 ~ 1, oxidationreduction2 ~ 1, inputvolume2 ~ 1, drysubstrate2 ~ 1,
    fostac3 ~ 1, ph3 ~ 1, temp3 ~ 1, oxidationreduction3 ~ 1, inputvolume3 ~ 1, drysubstrate3 ~ 1,
    fostac4 ~ 1, ph4 ~ 1, temp4 ~ 1, oxidationreduction4 ~ 1, inputvolume4 ~ 1, drysubstrate4 ~ 1,
    fostac5 ~ 1, ph5 ~ 1, temp5 ~ 1, oxidationreduction5 ~ 1, inputvolume5 ~ 1, drysubstrate5 ~ 1,
    fostac6 ~ 1, ph6 ~ 1, temp6 ~ 1, oxidationreduction6 ~ 1, inputvolume6 ~ 1, drysubstrate6 ~ 1,
    fostac7 ~ 1, ph7 ~ 1, temp7 ~ 1, oxidationreduction7 ~ 1, inputvolume7 ~ 1, drysubstrate7 ~ 1,
    fostac8 ~ 1, ph8 ~ 1, temp8 ~ 1, oxidationreduction8 ~ 1, inputvolume8 ~ 1, drysubstrate8 ~ 1
  ),
  data = all_reactors_df,
  nstates = 4,
  family = rep(list(gaussian()), 1 + 8 * 6)  # methane + 8 reactors * 6 vars each
)

set.seed(42)
fit_all <- fit(model_all, verbose = FALSE)

# Summary and BIC
summary(fit_all)
bic_value <- BIC(fit_all)
cat("BIC for 3-state HMM with all reactors:", bic_value, "\n")

# Posterior probabilities and most likely states
posterior_probs <- posterior(fit_all)
all_reactors_df$state <- as.factor(posterior_probs$state)

# Plot methane and hidden states
ggplot(all_reactors_df, aes(x = 1:nrow(all_reactors_df), y = methane)) +
  geom_line(color = "gray40") +
  geom_point(aes(color = state)) +
  theme_minimal() +
  labs(
       x = "Time",
       y = "Methane",
       color = "Hidden State")

# State durations
rle_states <- rle(posterior_probs$state)
state_durations <- data.frame(State = rle_states$values,
                              Duration = rle_states$lengths)
print(state_durations)

all_reactors_df$state

sessionInfo()