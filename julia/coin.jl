# ============================================================
# coin.jl — Example 1: Is this coin fair?
# Model based on the Turing.jl coin-flipping tutorial (turinglang.org)
# ============================================================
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
