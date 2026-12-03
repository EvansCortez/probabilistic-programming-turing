# ============================================================
# coin.jl — Example 1: Is this coin fair?
# Model based on the Turing.jl coin-flipping tutorial (turinglang.org)
# ============================================================
import Pkg
Pkg.activate(@__DIR__)   # use the packages installed in this julia/ folder
using Turing       # the probabilistic language (includes Distributions)
using StatsPlots   # for the charts
using Random
Random.seed!(12); # Set seed for reproducibility

# ------------------------------------------------------------
# WARM-UP: Normal programming (we KNOW the chance, we get flips)
# Written by: Evans Cortez
# ------------------------------------------------------------
coin = Bernoulli(0.5)        # a fair coin: heads 50% of the time
flip = rand(coin)            # flip it once
println("Coin flipped: $flip")   # true = heads, false = tails

# ------------------------------------------------------------
# STEP 2: The data (what actually happened)
# Written by: Evans Cortez
# ------------------------------------------------------------
# TODO: your 10 real flips as a list (1 = heads, 0 = tails)
# TODO: print how many heads out of how many flips

flips = [1, 0, 0, 1, 0, 1, 0, 1, 0, 0] # Example data: replace with your actual flips
println("Heads: $(sum(flips)), Tails: $(length(flips) - sum(flips)), Total flips: $(length(flips))")

# ------------------------------------------------------------
# STEP 3: The model (describe the problem)
# Written by: Evans Cortez
# ------------------------------------------------------------
@model function coinflip(y)
    # PRIOR: before seeing data, p could be anything from 0 to 1
    p ~ Beta(1, 1)

    # DATA: each flip is heads with chance p
    for i in eachindex(y)
        y[i] ~ Bernoulli(p)
    end
end

