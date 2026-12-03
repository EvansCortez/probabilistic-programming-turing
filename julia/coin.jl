# ============================================================
# coin.jl — Example 1: Is this coin fair?
# Model based on the Turing.jl coin-flipping tutorial (turinglang.org)
# ============================================================

# ------------------------------------------------------------
# STEP 1: Load the packages
# Written by: Evans Cortez
# ------------------------------------------------------------
import Pkg
Pkg.activate(@__DIR__)   # use the packages in this julia/ folder
using Turing
using StatsPlots
using Random
Random.seed!(12)         # same results every run

# ------------------------------------------------------------
# WARM-UP: Normal programming (we KNOW the chance, we get flips)
# Written by: Evans Cortez
# ------------------------------------------------------------
coin = Bernoulli(0.5)
flip = rand(coin)
println("Coin flipped: $flip")

# ------------------------------------------------------------
# STEP 2: The data (what actually happened)
# Written by: Evans Cortez
# ------------------------------------------------------------
flips = [1, 0, 0, 1, 0, 1, 0, 1, 0, 0]   # 1 = heads, 0 = tails
println("Heads: $(sum(flips)), Tails: $(length(flips) - sum(flips)), Total flips: $(length(flips))")

# ------------------------------------------------------------
# STEP 3: The model (describe the problem)
# Written by: Evans Cortez
# ------------------------------------------------------------
@model function coinflip(y)
    # PRIOR: p could be anything from 0 to 1
    p ~ Beta(1, 1)

    # DATA: each flip is heads with chance p
    # (check_args=false skips a false alarm at p = 1.0)
    for i in eachindex(y)
        y[i] ~ Bernoulli(p; check_args=false)
    end
end

# ------------------------------------------------------------
# STEP 4: Run the inference (the language does the work)
# Written by: Evans Cortez
# ------------------------------------------------------------
model = coinflip(flips)
chain = sample(model, NUTS(), 1000)

# ------------------------------------------------------------
# STEP 5: Show the results as a range
# Written by: Evans Cortez
# ------------------------------------------------------------
p_samples = vec(chain[:p])        # the 1000 guesses Turing kept
best = mean(p_samples)        # the average guess
low  = quantile(p_samples, 0.05)  # 5% of guesses are below this
high = quantile(p_samples, 0.95)  # 5% of guesses are above this
println("Best guess for p: ", round(best, digits=2))
println("Probably between: ", round(low, digits=2), " and ", round(high, digits=2))

# TODO: a plain-language verdict with if / else:
#   if 0.5 is between low and high → "Can't say it's unfair"
#   otherwise  
if low <= 0.5 <= high
    println("Verdict: Can't say it's unfair")
else
    println("Verdict: Looks unfair")
end                     

# ------------------------------------------------------------
# STEP 6: Chart for the slides
# Written by: Evans Cortez
# ------------------------------------------------------------
histogram(p_samples, label="", xlabel="p (chance of heads)",
          ylabel="number of guesses", title="What we believe about the coin")
vline!([0.5], label="fair coin", linewidth=3, color=:red)
vline!([low, high], label="90% range", linestyle=:dash, color=:black)
savefig(joinpath(@__DIR__, "..", "plots", "coin.png"))