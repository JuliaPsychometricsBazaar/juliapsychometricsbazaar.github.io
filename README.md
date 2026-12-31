# Julia Psychometrics Bazaar documentation

Cross-package tutorials and a searchable documentation site for the
[Julia Psychometrics Bazaar](https://github.com/JuliaPsychometricsBazaar) packages.

## Build and preview

From the repository root with Julia 1.13 and Git installed, run

```sh
./build.sh
python3 -m http.server 8000 --directory build
```

Open [the local site](http://localhost:8000/). The first build downloads Julia
dependencies and six published documentation sites. Set `SITE_ROOT=/some/path/`
when building for a subdirectory. Serve the result over HTTP so search can
load its index.

## Work on a tutorial

Edit [the overview](docs/src/index.md) or a [Julia example](docs/examples).
Register new examples in [docs/make.jl](docs/make.jl). To preview just the
tutorials, run

```sh
julia --project=docs -e 'using Pkg; Pkg.instantiate(; allow_autoprecomp=false)'
julia --project=docs docs/make.jl
python3 -m http.server 8000 --directory docs/build
```

Literate generates the example pages and downloadable notebooks. Documenter
runs the examples with CairoMakie, except for the interactive vocabulary test.
To try that test locally, allow CondaPkg to install R and the R packages
declared by RIrtWrappers, then start a fresh Julia process.

```sh
julia --project=docs docs/fix_r_preferences.jl
julia --project=docs docs/examples/vocab_iq.jl
```

The other examples run in the same project. For example, start Julia with
`julia --project=docs` and run `include("docs/examples/perf_plots.jl")` to
explore the [saved benchmark results](docs/data/integrator_benchmark_results.csv).

## Refresh package documentation

Keep API reference material and package-specific guides in the package
repositories. [MultiDocumenter](aggregate/make.jl) reads their published
`gh-pages` branches, so collecting them does not require resolving those
packages together. It selects stable docs for FittedItemBanks,
PsychometricsBazaarBase and RIrtWrappers. ComputerAdaptiveTesting,
AdaptiveTestPlots and ItemResponseDatasets currently publish only development
docs. Remove the corresponding `"dev"` argument once a stable site exists.

After building the tutorials, refresh the package pages and search index with

```sh
julia --project=aggregate -e 'using Pkg; Pkg.instantiate()'
julia --project=aggregate aggregate/make.jl
```

MultiDocumenter may warn that `docs/build` has no `.git` directory. This is
expected for the local tutorial output. Only package sites need a Git fetch.

The two projects have separate manifests. The tutorials temporarily use
[CAT #103](https://github.com/JuliaPsychometricsBazaar/ComputerAdaptiveTesting.jl/pull/103),
[AdaptiveTestPlots #5](https://github.com/JuliaPsychometricsBazaar/AdaptiveTestPlots.jl/pull/5)
and [RIrtWrappers #15](https://github.com/JuliaPsychometricsBazaar/RIrtWrappers.jl/pull/15)
with FittedItemBanks 0.8 and PsychometricsBazaarBase 0.9. Published package
pages may describe earlier releases. As compatible releases reach General,
remove the corresponding source overrides in [docs/Project.toml](docs/Project.toml),
run `julia --project=docs -e 'using Pkg; Pkg.free("PackageName")'` for each
package and commit the updated project and manifest together.

## Publish

This repository publishes the organization site at
[https://juliapsychometricsbazaar.github.io/](https://juliapsychometricsbazaar.github.io/).
In **Settings → Pages**, select **GitHub Actions** as the source.
Leave `SITE_ROOT` unset so the search index uses the domain root.
[The workflow](.github/workflows/docs.yml) builds pull requests and deploys
from `main` on pushes, manual runs and a weekly refresh.

The initial examples, benchmark data and R setup came from
[ComputerAdaptiveTesting.jl](https://github.com/JuliaPsychometricsBazaar/ComputerAdaptiveTesting.jl/tree/8f4ddba8c35ecd94219c36033e430718b0d71c72/docs)
under the [MIT license](LICENSE).
