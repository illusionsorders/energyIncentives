# calculatePAC
# John Stalnaker - PEH
# February 2026

# This module calculates the Program Administrator Cost (PAC)
# ratio for a proposed incentive level.
#
# PAC is defined as:
#
#   PAC = NPV_avoided / (Incentive × (1 + admin%))
#
# Lifetime avoided cost is calculated as the present value (NPV)
# of annual energy savings over the measure life.

cat("\n--- PAC Calculator ---\n")

# Inputs ------------------------------------------------------------------

annual_kwh_savings <- as.numeric(dlg_input("Annual kWh Savings:")$res)
measure_life <- as.numeric(dlg_input("Measure Life (years):")$res)
wholesale_cost_per_kwh <- as.numeric(dlg_input("Wholesale Energy Cost ($/kWh):")$res)
discount_rate <- as.numeric(dlg_input("Discount Rate (e.g., 0.05):")$res)
incentive <- as.numeric(dlg_input("Incentive Amount ($):")$res)
admin_percent <- as.numeric(dlg_input("Admin % of Incentive (e.g., 0.10):")$res)

if (measure_life <= 0) stop("Measure life must be > 0")
if (discount_rate < 0) stop("Discount rate must be ≥ 0")
if (admin_percent < 0) stop("Admin percent must be ≥ 0")
if (incentive < 0) stop("Incentive must be ≥ 0")

# Compute NPV Avoided Cost ------------------------------------------------

npv_factor <- sum(1 / (1 + discount_rate)^(1:measure_life))
npv_avoided_cost <- annual_kwh_savings * wholesale_cost_per_kwh * npv_factor

# Compute PAC --------------------------------------------------------------

admin_cost <- incentive * admin_percent
total_utility_cost <- incentive + admin_cost

if (total_utility_cost == 0) {
  pac <- Inf
} else {
  pac <- npv_avoided_cost / total_utility_cost
}

# Output -------------------------------------------------------------------

cat("\n========== RESULTS ==========\n")
cat("NPV Avoided Cost: $", round(npv_avoided_cost, 2), "\n")
cat("Incentive: $", round(incentive, 2), "\n")
cat("Admin Cost: $", round(admin_cost, 2), "\n")
cat("Total Utility Cost: $", round(total_utility_cost, 2), "\n")
cat("PAC:", round(pac, 3), "\n")

if (pac >= 1) {
  cat("Status: Meets PAC ≥ 1\n")
} else {
  cat("Status: Below PAC ≥ 1\n")
}

cat("=============================\n")