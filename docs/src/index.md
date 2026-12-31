# Julia Psychometrics Bazaar

An item bank describes how the probability of an answer changes with ability.
Start with a single item of difficulty zero and discrimination one. How likely
is a correct response at three different ability levels?

```@example start
using FittedItemBanks
bank = ItemBank2PL([0.0], [1.0])
item = ItemResponse(bank, 1)
[resp(item, true, θ) for θ in (-1.0, 0.0, 1.0)]
```

At the item's difficulty, the probability is one half. Compare two common
[item response functions](examples/irfs.md) to see how the probability
changes across the full ability range.

## Build an adaptive test

* [Simulate a test](examples/ability_convergence_3pl.md) and watch the ability
  estimate change after each response.
* [Estimate two abilities](examples/ability_convergence_mirt.md) and compare
  each estimate with the value used to generate the answers.
* [Fit a vocabulary test](examples/vocab_iq.md) with R and take it in Julia.
* [Compare numerical integrators](examples/perf_plots.md) by runtime and error.

## Choose a package

Use the **Packages** menu to open each package's guides and API reference.

| Task | Package |
| --- | --- |
| Load response data | ItemResponseDatasets.jl |
| Fit item parameters with R | RIrtWrappers.jl |
| Evaluate item probabilities and information | FittedItemBanks.jl |
| Choose items, estimate ability and stop a test | ComputerAdaptiveTesting.jl |
| Plot estimates and response histories | AdaptiveTestPlots.jl |
| Configure integration and optimization | PsychometricsBazaarBase.jl |

## Run the examples locally

With Julia 1.13 or later, run the following from the root of
[the documentation repository](https://github.com/JuliaPsychometricsBazaar/juliapsychometricsbazaar.github.io).
Keep the project active so the examples can find the data and package versions
used here.

```sh
julia --project=docs -e 'using Pkg; Pkg.instantiate(; allow_autoprecomp=false)'
julia --project=docs
```

The figures here are static. To use the controls, run the script at the Julia prompt.

```julia
include("docs/examples/ability_convergence_3pl.jl")
```

The vocabulary example also needs [R setup](examples/vocab_iq.md).
