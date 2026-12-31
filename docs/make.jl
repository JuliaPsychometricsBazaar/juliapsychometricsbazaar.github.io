using Documenter
using Literate
using CairoMakie

CairoMakie.activate!(type = "image/png")

examples = [
    "irfs",
    "ability_convergence_3pl",
    "ability_convergence_mirt",
    "vocab_iq",
    "perf_plots",
]
out = joinpath(@__DIR__, "src", "examples")
mkpath(out)
for name in examples
    script = joinpath(@__DIR__, "examples", "$name.jl")
    # The vocabulary test reads answers from stdin and needs an R installation.
    options = name == "vocab_iq" ? (; codefence = ("```julia" => "```")) : (;)
    cp(script, joinpath(out, basename(script)); force = true)
    Literate.notebook(script, out; execute = false, credit = false)
    Literate.markdown(script, out; options..., credit = false,
        postprocess = text -> text * "\n[Julia script]($name.jl) · [Notebook]($name.ipynb)\n")
end

makedocs(;
    sitename = "Julia Psychometrics Bazaar",
    remotes = nothing,
    format = Documenter.HTML(; prettyurls = true, edit_link = nothing,
        inventory_version = "main",
        repolink = "https://github.com/JuliaPsychometricsBazaar/juliapsychometricsbazaar.github.io"),
    pages = [
        "Getting started" => "index.md",
        "Examples" => ["examples/$name.md" for name in examples],
    ])
