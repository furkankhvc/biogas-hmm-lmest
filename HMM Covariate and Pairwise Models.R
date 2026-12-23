library(depmixS4)
library(ggplot2)

methane_df <- read.csv("C:\\Users\\Furkan Kahveci\\Desktop\\newHMM\\methanephtemp.csv")

# Step 1: Prepare the data
methane_df <- data.frame(
  methane = methane_df$methane,
  fostac = methane_df$fostac2,
  ph = methane_df$ph2,
  temp = methane_df$temp2,
  dailymethane = methane_df$dailymethane
)

# Step 2: Define HMM with covariates (ph, fostac) influencing methane
n_states <- 3  # Number of hidden states

# Only methane is the response, with fostac and ph as covariates
hmm_model <- depmix(
  methane ~ fostac + ph + temp, 
  family = gaussian(),
  nstates = n_states,
  data = methane_df
)

# Step 3: Fit the model
set.seed(1234)
hmm_fit <- fit(hmm_model, verbose = TRUE)

# Step 4: Summarize and decode states
summary(hmm_fit)
states <- posterior(hmm_fit)$state

# Step 5: Plot Methane with hidden states
plot_data <- data.frame(
  Time = 1:nrow(methane_df),
  Methane = methane_df$methane,
  fostac = methane_df$fostac,
  ph = methane_df$ph,
  temp = methane_df$temp,
  State = as.factor(states)
)

state_colors <- c("#440154FF", "#21908CFF", "#FDE725FF")

ggplot(plot_data, aes(x = Time, y = ph)) +
  geom_line(color = "steelblue", size = 1) +
  geom_point(aes(color = State), size = 2) +
  scale_color_manual(values = state_colors) +
  labs(title = "HMM with Covariates - Reactor 1",
       x = "Time", y = "pH", color = "Hidden State") +
  theme_minimal(base_size = 14) +
  theme(legend.position = "right")

# Step 6: Compute and print BIC
bic_value <- BIC(hmm_fit)
cat("BIC for 3-state HMM with covariates:", bic_value, "\n")

states

table(states)

rle_states <- rle(states)
rle_states$lengths  # durations
rle_states$values   # corresponding states

# Combine state and duration
data.frame(State = rle_states$values, Duration = rle_states$lengths)


