# energyIncentives
# John Stalnaker - PEH
# February 2026

# PURPOSE

# This script serves as the central interface for evaluating and
# setting energy efficiency incentive levels using PAC-based analysis.
#
# The framework is structured around two complementary tools:
#
# 1. solvePAC.R
#    - Solves analytically for the PAC-based incentive ceiling.
#    - Applies incremental cost (IC) constraints.
#    - Generates a range of incentive levels above and below the
#      center value.
#    - Displays the resulting PAC at each level to support
#      decision-making and portfolio tradeoff analysis.
#
# 2. calculatePAC.R
#    - Computes the PAC ratio for any proposed incentive level.
#    - Allows direct testing of incentive decisions outside the
#      analytically derived ceiling.
#
# Core equation used throughout:
#
#   PAC = NPV_avoided / (Incentive × (1 + admin%))
#
# Where:
#   - NPV_avoided is the present value of lifetime avoided energy cost.
#   - admin% represents program delivery cost as a percentage of incentive.
#
# Conceptual Role:
#   - solvePAC defines the economic constraint space.
#   - calculatePAC evaluates discretionary incentive decisions.
#
# Together, these tools support measure-level and portfolio-level
# incentive setting within PAC governance constraints.


# Current Agency Assumptions ----------------------------------------------
#Wholesale rate: .06
#Discount rate: .03


#Load packages
source("packages.R")

#Set incentives using a PAC target
source("solvePAC.R", echo = FALSE)

#Check PAC at a particular incentive
source("calculatePAC.R", echo = FALSE)