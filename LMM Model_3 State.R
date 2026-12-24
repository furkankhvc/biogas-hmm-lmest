library(LMest)

# Step 1: Load data
data <- read.csv("C:/Users/Furkan Kahveci/Desktop/LMM/lmm.csv")

# Use only the first 8 IDs
data_subset <- subset(data, ID %in% 1:8)
                                                        
# Ensure ID and Time are integers and sort data
data_subset$ID <- as.integer(data_subset$ID)
data_subset$Time <- as.integer(data_subset$Time)
data_subset <- data_subset[order(data_subset$ID, data_subset$Time), ]

# Fit latent Markov model with continuous responses and covariates
mod <- lmestCont(
  responsesFormula = fostac+ ph+ temp ~ NULL,
  latentFormula = ~ oxidationreduction + inputvolume + drysubstrate,
  data = data_subset,
  index = c("ID", "Time"),
  k = 3,                     # number of latent states
  modBasic = 1,              # time-homogeneous Markov chain
  paramLatent = "difflogit",
  output = TRUE
)

# Model summary
summary(mod)

# AIC anb BIC
cat("AIC:", mod$aic, "\n")
cat("BIC:", mod$bic, "\n")

# Save ONLY this 3-state model object (.rds)
saveRDS(mod, "C:/Users/Furkan Kahveci/Desktop/LMM/mod_k3.rds")

# Optional: also save printed summary & slots to a text file
sink("C:/Users/Furkan Kahveci/Desktop/LMM/mod_k3_output.txt")
print(mod)
print(summary(mod))
cat("AIC:", mod$aic, "\n")
cat("BIC:", mod$bic, "\n")
sink()

sessionInfo()