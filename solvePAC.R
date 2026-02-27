# solvePAC
# John Stalnaker - PEH
# February 2026

# This module calculates the PAC-based incentive ceiling and generates
# a range of incentive levels above and below that center point.
#
# PAC is defined as:
#
#   PAC = NPV_avoided / (Incentive × (1 + admin%))
#
# The PAC-based ceiling is:
#
#   Incentive_ceiling = NPV_avoided / (Target_PAC × (1 + admin%))
#
# If the ceiling exceeds Incremental Cost (IC), it is capped at IC.
#
# The module then generates a symmetric range of incentive options
# around the center value and reports the resulting PAC at each level.
# ------------------------------------------------------------------

cat("\n--- PAC Incentive Range Solver ---\n")

# Inputs ------------------------------------------------------------------

annual_kwh_savings <- as.numeric(dlg_input("Annual kWh Savings:")$res)
measure_life <- as.numeric(dlg_input("Measure Life (years):")$res)
wholesale_cost_per_kwh <- as.numeric(dlg_input("Wholesale Energy Cost ($/kWh):")$res)
discount_rate <- as.numeric(dlg_input("Discount Rate (e.g., 0.05):")$res)
admin_percent <- as.numeric(dlg_input("Admin % of Incentive (e.g., 0.10):")$res)
target_pac <- as.numeric(dlg_input("Target PAC (e.g., 1.0, 1.1):")$res)
incremental_cost <- as.numeric(dlg_input("Incremental Cost ($):")$res)

if (target_pac <= 0) stop("Target PAC must be > 0")
if (admin_percent < 0) stop("Admin percent must be ≥ 0")
if (discount_rate < 0) stop("Discount rate must be ≥ 0")

# Compute NPV Avoided Cost ------------------------------------------------

npv_factor <- sum(1 / (1 + discount_rate)^(1:measure_life))
npv_avoided_cost <- annual_kwh_savings * wholesale_cost_per_kwh * npv_factor

# Compute PAC-Based Ceiling -----------------------------------------------

incentive_pac_ceiling <- npv_avoided_cost / (target_pac * (1 + admin_percent))

# Apply IC Cap ------------------------------------------------------------

if (incentive_pac_ceiling > incremental_cost) {
  incentive_center <- incremental_cost
  constrained_by_ic <- TRUE
} else {
  incentive_center <- incentive_pac_ceiling
  constrained_by_ic <- FALSE
}

# Generate Symmetric Range ------------------------------------------------

percent_levels <- c(0.6, 0.7, 0.8, 0.9, 1.0, 1.1, 1.2, 1.3, 1.4)

incentive_options <- incentive_center * percent_levels

pac_options <- ifelse(
  incentive_options == 0,
  Inf,
  npv_avoided_cost / (incentive_options * (1 + admin_percent))
)

results <- data.frame(
  Percent_of_Center = percent_levels * 100,
  Incentive = round(incentive_options, 2),
  PAC = round(pac_options, 3),
  stringsAsFactors = FALSE
)

# Output ------------------------------------------------------------------

cat("\n========== RESULTS ==========\n")
cat("NPV Avoided Cost: $", round(npv_avoided_cost, 2), "\n")
cat("Incremental Cost: $", round(incremental_cost, 2), "\n")
cat("First-Year kWh Savings:", round(annual_kwh_savings, 0), "kWh\n")
cat("PAC-Based Ceiling: $", round(incentive_pac_ceiling, 2), "\n")
cat("Center Incentive Used: $", round(incentive_center, 2), "\n")

cat("\n")   # <-- This creates the blank space

print(results)

if (constrained_by_ic) {
  cat("\nConstraint Status: Constrained by Incremental Cost\n")
} else {
  cat("\nConstraint Status: Not constrained by Incremental Cost\n")
}

cat("=============================\n")