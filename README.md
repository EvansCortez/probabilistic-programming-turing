# Probabilistic Programming with Julia & Turing.jl

**CUS 1168 – Theory of Programming, Fall 2026**
**Group:** Evans Cortez & Joseph Bartholomew Picarella
**Presentation:** December 9, 2026 (5–8 minutes)
**Final submission:** Finals week

---

## What is probabilistic programming?

In normal programming, you write step-by-step instructions to compute an answer.

In **probabilistic programming**, you describe the problem and what you're unsure about, give it data, and **the language figures out the answer for you**, including how confident it is.

Instead of one answer like *"70%"*, you get a range like *"probably between 55% and 80%."*

We use **Julia** with the **Turing.jl** library, a probabilistic programming language built into Julia.

---

## The core idea (foundational level)

Every model in this project follows the same three steps:

1. **Count the yes's and no's** (wins/losses, pulls/misses, rain/no rain)
2. **Feed them to the model**
3. **Read the answer as a range**, not a single number

### Key concepts demonstrated

| Concept | Plain-language meaning |
|---|---|
| **Prior** | What we believe *before* seeing any data ("could be anything") |
| **Observed data** | What actually happened |
| **Automatic inference** | The language updates the belief for us |
| **Uncertainty** | The answer is a range; more data means a narrower range |

**How the inference works (in one sentence):** the computer tries thousands of possible answers and keeps more of the ones that match the data. The pile it keeps shows what's likely. (This method is called MCMC sampling.)

---

## Our three examples

Each example is its own small model, written as a separate file.

| # | Example | Question | File | Written by |
|---|---|---|---|---|
| 1 | **Pokémon TCG** | Do the pack pull rates match what's advertised? | `julia/pokemon_tcg.jl` | Evans Cortez, Joseph Picarella |
| 2 | **Coin Flip** | Is this coin fair? (flipped live in class) | `julia/coin.jl` | Evans Cortez, Joseph Picarella |
| 3 | **Dice Roll** | Is this die fair? How often does a 6 really come up? | `julia/dice.jl` | Evans Cortez, Joseph Picarella |

**What each example teaches:**
- **Coin Flip:** the basic idea. Data goes in, and a belief with a range comes out.
- **Dice Roll:** checking a claim. A fair die should roll a 6 about 1 in 6 times (≈17%). Does our data agree?
- **Pokémon TCG:** a real-world use. Is the advertised pull rate believable from the packs we opened?

---

## Comparison: without a probabilistic language

`scheme/by_hand.scm` solves a small example **by hand in Scheme**, with no special libraries. It shows how much more work it takes when the language doesn't do the inference for you.

| | Julia + Turing.jl | Scheme (by hand) |
|---|---|---|
| What you write | Describe the model | Write the whole inference process yourself |
| Lines of code | About 5 | Many more |
| Uncertainty | Built in | You have to calculate it yourself |

---

## Errors we ran into

We log every error we hit, what caused it, and how we fixed it. See [`errors.md`](errors.md).

---

## Who wrote what

| File | Written by |
|---|---|
| `julia/pokemon_tcg.jl` | Evans Cortez, Joseph Picarella |
| `julia/coin.jl` | Evans Cortez, Joseph Picarella |
| `julia/dice.jl` | Evans Cortez, Joseph Picarella |
| `scheme/by_hand.scm` | Evans Cortez, Joseph Picarella |
| `errors.md` | Both |
| `README.md` | Both |

Inside each code file, comments mark which sections each of us wrote (for example, `# Written by Evans Cortez` above a block).

---

## Project structure

```
probabilistic-programming-turing/
├── README.md
├── errors.md
├── julia/
│   ├── Project.toml
│   ├── Manifest.toml
│   ├── coin.jl
│   ├── dice.jl
│   └── pokemon_tcg.jl
├── scheme/
│   └── by_hand.scm
└── slides/
```

---

## How to run

**1. Install Julia** from [julialang.org/downloads](https://julialang.org/downloads)

**2. Install the packages** (first time only, from the repo folder):
```bash
julia --project=julia -e 'using Pkg; Pkg.instantiate()'
```

**3. Run an example:**
```bash
julia --project=julia julia/coin.jl
julia --project=julia julia/dice.jl
julia --project=julia julia/pokemon_tcg.jl
```

**4. Run the Scheme comparison** (with Racket or any Scheme interpreter):
```bash
racket scheme/by_hand.scm
```

> Note: the first run of Turing.jl is slow because Julia compiles the packages. Later runs are much faster.
