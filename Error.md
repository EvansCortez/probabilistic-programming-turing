# Errors We Ran Into

### Error 1: Julia not found
- **Who:** Evans
- **File:** `julia/coin.jl`
- **Error message:** `zsh: command not found: julia`
- **Cause:** Julia wasn't installed on the laptop yet.
- **Fix:** Installed Julia with `curl -fsSL https://install.julialang.org | sh`, reloaded the terminal, and checked with `julia --version`.

### Error 2: Package Turing not found
- **Who:** Evans
- **File:** `julia/coin.jl`
- **Error message:** `ArgumentError: Package Turing not found in current path.`
- **Cause:** VS Code's Run Code button runs `julia` without `--project=julia`, so it didn't use our installed packages.
- **Fix:** Added `import Pkg; Pkg.activate(@__DIR__)` at the top of the file.

### Error 3: All-underscore identifiers
- **Who:** Evans
- **File:** `julia/coin.jl`
- **Error message:** `syntax: all-underscore identifiers are write-only and their values cannot be used in expressions`
- **Cause:** We left placeholder blanks (`________`) in the model code.
- **Fix:** Filled in the blanks with `Beta(1, 1)` and `Bernoulli(p)`.

### Error 4: Bernoulli DomainError during sampling
- **Who:** Evans
- **File:** `julia/coin.jl`
- **Error message:** `DomainError ... Bernoulli: the condition zero(p) <= p <= one(p) is not satisfied.`
- **Cause:** The NUTS sampler tried a guess at exactly p = 1.0, and Bernoulli's safety check falsely flagged it.
- **Fix:** Used `Bernoulli(p; check_args=false)`. This is safe because p comes from Beta(1, 1), which always stays between 0 and 1.
