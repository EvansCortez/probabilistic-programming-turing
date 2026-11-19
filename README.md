# Probabilistic Programming with Julia & Turing.jl
CUS 1168 – Theory of Programming, Fall 2026
Evans Cortez & Joseph Bartholomew Picarella

## What this is
A demonstration of probabilistic programming: you describe a model
with uncertainty, and the language performs inference automatically.

## Concepts demonstrated
1. Random variables and prior distributions
2. Conditioning on observed data
3. Automatic inference (MCMC sampling)
4. Predictions with uncertainty (credible intervals)

## Comparison
The same problem implemented by hand in Scheme (`scheme/`), showing
the difference between declaring a model and writing inference yourself.

## How to run
julia --project=julia -e 'using Pkg; Pkg.instantiate()'
julia --project=julia julia/01_rigged_die.jl
