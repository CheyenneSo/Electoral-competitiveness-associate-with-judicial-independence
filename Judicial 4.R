library(tidyverse)
library(fixest)
library(broom)
library(ggplot2)
library(ggplot2)
library(dplyr)
library(patchwork)

df<- read.csv("democracy.csv")
selected_variables <- df %>%
  select(
    country_name, #country
    year, #year
    v2juhcind,#high court independence
    v2x_regime, #regime type
    v2x_polyarchy, #degree of electoral democracy
    v2elmulpar, #multiparty election
    v2psoppaut, #opposition autonomy
    v2psbars, #openness to party entry
    e_gdppc, #gdp per capita
    v2svstterr, #state authority over territory
    v2clrspct, #rigorous and impartial public administration
    v2x_corr, #political corruption
    v2casoe_4 #national state emergency
  ) %>%
  filter(year >=1992 & year <=2019,v2x_regime %in% c(1,2)) %>% #2019 chosen due to data avability constraint
  drop_na() %>%
  mutate(
    country_name = as.factor(country_name),
    year = as.integer(year),
    electoral_democracy = ifelse(
      v2x_regime == 2,1,0 #categorical regime classification for H2 and H3
    ),
    electoral_democracy_index = v2x_polyarchy, #use continuous electoral democracy index for H1
    log_gdp_pc = log(e_gdppc), #log GDP per capita
    multiparty_z = as.numeric(scale(v2elmulpar)), #standardised institutional indicators 
    opposition_autonomy_z = as.numeric(scale(v2psoppaut)), #standardised institutional indicators 
    party_barriers_z = as.numeric(scale(v2psbars))#standardised institutional indicators 
  )

nrow(selected_variables) #2947 variables in total
table(selected_variables$electoral_democracy) #check regime distribution, results show they are roughly equal
colSums(is.na(selected_variables)) #check missing data, result shows no missing data

#Assessing whether there are enough within-country variation for fixed-effects model
# Number of countries
n_distinct(selected_variables$country_name)

# Number of regime transitions
selected_variables %>%
  arrange(country_name, year) %>%
  group_by(country_name) %>%
  summarise(
    regime_changes = sum(
      electoral_democracy != lag(electoral_democracy),
      na.rm = TRUE
    )
  ) %>%
  summarise(
    countries_with_changes = sum(regime_changes > 0),
    total_changes = sum(regime_changes)
  )

# Within-country variation of institutional indicators
selected_variables %>%
  group_by(country_name) %>%
  summarise(
    multiparty_sd = sd(v2elmulpar),
    opposition_sd = sd(v2psoppaut),
    barriers_sd = sd(v2psbars),
    democracy_index_sd = sd(v2x_polyarchy)
  ) %>%
  summarise(
    across(
      everything(),
      ~ mean(.x, na.rm = TRUE)
    )
  )

#Control mode
model_con <- feols(
  v2juhcind ~
    log_gdp_pc +
    v2svstterr +
    v2clrspct +
    v2x_corr +
    v2casoe_4 |
    country_name + year,
  data = selected_variables,
  vcov = ~country_name
)
summary(model_con)

#Model 1: Testing relationship between electoral democracy index and judicial independence
  #Tests H1
model_baseline <- feols(
  v2juhcind ~
    electoral_democracy_index +
    log_gdp_pc +
    v2svstterr +
    v2clrspct +
    v2x_corr +
    v2casoe_4 |
    country_name + year,
  data = selected_variables,
  vcov = ~country_name
)
summary(model_baseline)

#Model 2: Testing relationship between institutional characteristics and judicial independence
  #Tests H2a, H2b, and H2c
model_add <- feols(
  v2juhcind ~
    multiparty_z +
    opposition_autonomy_z +
    party_barriers_z +
    log_gdp_pc +
    v2svstterr +
    v2clrspct +
    v2x_corr +
    v2casoe_4 |
    country_name + year,
  data = selected_variables,
  vcov = ~country_name
)
summary(model_add)

#Model 3: Testing if the relationship between institutional characteristics and judicial independence change depending on regime type
  #Tests H3
model_inter <- feols(
  v2juhcind ~
    electoral_democracy *
    (multiparty_z +
       opposition_autonomy_z +
       party_barriers_z) +
    log_gdp_pc +
    v2svstterr +
    v2clrspct +
    v2x_corr +
    v2casoe_4 |
    country_name + year,
  data = selected_variables,
  vcov = ~country_name
)
summary(model_inter)

#Test interaction effects 
  #Wald test for electoral democracies
wald(
  model_inter,
  keep = "electoral_democracy:"
)

# Calculate simple slopes for both regime types
b <- coef(model_inter)
V <- vcov(model_inter)

simple_slope <- function(variable, interaction) {
  
  # Electoral autocracy: main coefficient
  L_auto <- setNames(rep(0, length(b)), names(b))
  L_auto[variable] <- 1
  
  # Electoral democracy: main + interaction
  L_demo <- L_auto
  L_demo[interaction] <- 1
  
  calculate <- function(L) {
    estimate <- sum(L * b)
    se <- sqrt(drop(t(L) %*% V %*% L))
    z <- estimate / se
    p <- 2 * pnorm(abs(z), lower.tail = FALSE)
    c(
      Estimate = estimate,
      SE = se,
      z = z,
      p_value = p
    )
  }
  rbind(
    Electoral_Autocracy = calculate(L_auto),
    Electoral_Democracy = calculate(L_demo)
  )
}

# Multiparty competition
simple_slope(
  "multiparty_z",
  "electoral_democracy:multiparty_z"
)

# Opposition autonomy
simple_slope(
  "opposition_autonomy_z",
  "electoral_democracy:opposition_autonomy_z"
)

# Party barriers
simple_slope(
  "party_barriers_z",
  "electoral_democracy:party_barriers_z"
)

#Visual Representations
  #Correlation between Electoral Democracy Index and Judicial Independence Index
ggplot(
  selected_variables,
  aes(
    x = electoral_democracy_index,
    y = v2juhcind
  )
) +
  geom_point(
    alpha = 0.15,
    color = "darkgrey"
  ) +
  geom_smooth(
    method = "lm",
    se = TRUE,
    color = "blue",
    fill = "blue"
  ) +
  labs(
    title = "Electoral Democracy and Judicial Independence",
    x = "Electoral Democracy Index",
    y = "Judicial Independence Index"
  ) +
  theme_minimal()

#Additive Model - Coefficient Plot
coef_data <- broom::tidy(
  model_add,
  conf.int = TRUE
) %>%
  filter(
    term %in% c(
      "multiparty_z",
      "opposition_autonomy_z",
      "party_barriers_z"
    )
  ) %>%
  mutate(
    term = dplyr::recode(
      term,
      "multiparty_z" = "Multiparty competition",
      "opposition_autonomy_z" = "Opposition autonomy",
      "party_barriers_z" = "Party barriers to entry"
    )
  )

# Create coefficient plot
ggplot(
  coef_data,
  aes(
    x = estimate,
    y = term
  )
) +
  geom_vline(
    xintercept = 0,
    linetype = "dashed",
    color = "darkgrey"
  ) +
  geom_errorbarh(
    aes(
      xmin = conf.low,
      xmax = conf.high
    ),
    height = 0.15
  ) +
  geom_point(
    size = 3,
    color = "darkblue"
  ) +
  labs(
    title = "Coefficient Plot for Institutional Characteristics and Judicial Independence",
    x = "Estimated Effect on Judicial Independence",
    y = "Institutional Characteristics of Electoral Competitiveness"
  ) +
  theme(plot.title = element_text(hjust=0.5))+
  theme_minimal()

#Interaction Plot

# Extract coefficients and variance-covariance matrix
b <- coef(model_inter)
V <- vcov(model_inter)

# Create prediction data
prediction_data <- expand.grid(
  multiparty_z = seq(
    min(selected_variables$multiparty_z),
    max(selected_variables$multiparty_z),
    length.out = 100
  ),
  opposition_autonomy_z = 0,
  party_barriers_z = 0,
  electoral_democracy = c(0, 1)
)

# Set control variables to their means
prediction_data <- prediction_data %>%
  mutate(
    log_gdp_pc = mean(selected_variables$log_gdp_pc),
    v2svstterr = mean(selected_variables$v2svstterr),
    v2clrspct = mean(selected_variables$v2clrspct),
    v2x_corr = mean(selected_variables$v2x_corr),
    v2casoe_4 = mean(selected_variables$v2casoe_4)
  )
make_interaction_plot <- function(
    variable,
    interaction,
    title,
    x_label
) {
  
  x <- seq(
    min(selected_variables[[variable]]),
    max(selected_variables[[variable]]),
    length.out = 100
  )
  
  results <- lapply(0:1, function(regime) {
    
    main_effect <- b[variable]
    interaction_effect <- b[interaction]
    
    estimate <- (main_effect + regime * interaction_effect) * x
    
    se <- sapply(x, function(value) {
      
      L <- setNames(rep(0, length(b)), names(b))
      
      L[variable] <- value
      L[interaction] <- value * regime
      
      sqrt(drop(t(L) %*% V %*% L))
    })
    
    data.frame(
      x = x,
      estimate = estimate,
      lower = estimate - 1.96 * se,
      upper = estimate + 1.96 * se,
      regime = ifelse(
        regime == 0,
        "Electoral Autocracy",
        "Electoral Democracy"
      )
    )
  })
  
  plot_data <- bind_rows(results)
  
  ggplot(
    plot_data,
    aes(
      x = x,
      y = estimate,
      color = regime,
      fill = regime
    )
  ) +
    geom_ribbon(
      aes(
        ymin = lower,
        ymax = upper
      ),
      alpha = 0.15,
      color = NA
    ) +
    geom_line(linewidth = 1) +
    geom_hline(
      yintercept = 0,
      linetype = "dashed",
      color = "darkgrey"
    ) +
    labs(
      title = title,
      x = x_label,
      y = "Estimated change in judicial independence",
      color = "Regime type",
      fill = "Regime type"
    ) +
    theme_minimal() +
    theme(
      legend.position = "bottom",
      plot.title = element_text(face = "bold")
    )
}
p1 <- make_interaction_plot(
  "multiparty_z",
  "electoral_democracy:multiparty_z",
  "Multiparty Competition",
  "Multiparty Competition (z-score)"
)

p2 <- make_interaction_plot(
  "opposition_autonomy_z",
  "electoral_democracy:opposition_autonomy_z",
  "Opposition Autonomy",
  "Opposition Autonomy (z-score)"
)

p3 <- make_interaction_plot(
  "party_barriers_z",
  "electoral_democracy:party_barriers_z",
  "Party Barriers to Entry",
  "Party Barriers (z-score)"
)

(p1 / p2 / p3) +
  plot_layout(guides = "collect") &
  theme(legend.position = "bottom")


#Model Comparison using AIC 
aic_comparison <- data.frame(
  Model = c(
    "Electoral Democracy Index",
    "Additive Model",
    "Interaction Model"
  ),
  
  AIC = c(
    AIC(model_baseline),
    AIC(model_add),
    AIC(model_inter)
  )
) %>%
  mutate(
    Delta_AIC = AIC - min(AIC),
    
    AIC_weight = exp(-0.5 * Delta_AIC) /
      sum(exp(-0.5 * Delta_AIC))
  ) %>%
  arrange(AIC)

print(aic_comparison)

#Robustness tests
#Multicollinearity
predictors <- c(
  "multiparty_z",
  "opposition_autonomy_z",
  "party_barriers_z"
)

# Remove country and year fixed effects
within_x <- fixest::demean(
  as.matrix(data_regime[, predictors]),
  f = list(data_regime$country_name, data_regime$year)
)
within_x <- as.data.frame(within_x)
names(within_x) <- predictors
vif_values <- sapply(names(within_x), function(v) {
  others <- setdiff(names(within_x), v)
  r_squared <- summary(
    lm(reformulate(others, response = v), data = within_x)
  )$r.squared
  1 / (1 - r_squared)
})
round(vif_values, 3)

#Two-way clustered standard errors
model_inter_se <- feols(
  v2juhcind ~
    electoral_democracy *
    (multiparty_z +
       opposition_autonomy_z +
       party_barriers_z) +
    log_gdp_pc +
    v2svstterr +
    v2clrspct +
    v2x_corr +
    v2casoe_4 |
    country_name + year,
  data = selected_variables,
  vcov = ~country_name + year
)
etable(
  model_inter,
  model_inter_se,
  headers = c(
    "Country clustered",
    "Country and year clustered"
  ),
  
  se.below = TRUE
)

#Lagged model
lag_data <- selected_variables %>%
  arrange(country_name, year) %>%
  group_by(country_name) %>%
  mutate(
    previous_year = lag(year),
    lag_multiparty_z = lag(multiparty_z), #lag multiparty election by 1 year
    lag_opposition_z = lag(opposition_autonomy_z),#lag opposition autonomy by 1 year
    lag_barriers_z = lag(party_barriers_z) #lag party barriers by 1 year
  ) %>%
  ungroup() %>%
  filter(year == previous_year + 1) %>%
  drop_na(
    lag_multiparty_z,
    lag_opposition_z,
    lag_barriers_z
  )

#Lagged interaction model
model_lagged <- feols(
  v2juhcind ~
    electoral_democracy *
    (lag_multiparty_z +
       lag_opposition_z +
       lag_barriers_z) +
    log_gdp_pc +
    v2svstterr +
    v2clrspct +
    v2x_corr +
    v2casoe_4 |
    country_name + year,
  data = lag_data,
  vcov = ~country_name
)
summary(model_lagged)

#Including liberal democracies
data_all <- df %>%
  select(
    country_name,
    year,
    v2juhcind,
    v2x_regime,
    v2elmulpar,
    v2psoppaut,
    v2psbars,
    e_gdppc,
    v2svstterr,
    v2clrspct,
    v2x_corr,
    v2casoe_4
  ) %>%
  filter(
    year >= 1992,
    year <= 2019,
    v2x_regime %in% c(1, 2, 3)
  ) %>%
  drop_na() %>%
  mutate(
    country_name = as.factor(country_name),
    year = as.integer(year),
    electoral_democracy = ifelse(
      v2x_regime >= 2, 1, 0
    ),
    
    log_gdp_pc = log(e_gdppc),
    multiparty_z = as.numeric(scale(v2elmulpar)),
    opposition_autonomy_z = as.numeric(scale(v2psoppaut)),
    party_barriers_z = as.numeric(scale(v2psbars))
  )
model_inter_lib <- feols(
  v2juhcind ~
    electoral_democracy *
    (multiparty_z +
       opposition_autonomy_z +
       party_barriers_z) +
    log_gdp_pc +
    v2svstterr +
    v2clrspct +
    v2x_corr +
    v2casoe_4 |
    country_name + year,
  data = data_all,
  vcov = ~country_name
)
etable(
  model_inter,
  model_inter_lib,
  headers = c(
    "Electoral regimes only",
    "Including liberal democracies"
  )
)
# Compare judicial independence distributions
data_all %>%
  group_by(v2x_regime) %>%
  summarise(
    n = n(),
    mean_jud = mean(v2juhcind),
    sd_jud = sd(v2juhcind)
  )

