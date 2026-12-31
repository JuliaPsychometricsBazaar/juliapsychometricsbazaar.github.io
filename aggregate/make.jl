import MultiDocumenter as MD

const root = dirname(@__DIR__)
const tutorials = joinpath(root, "docs", "build")
isfile(joinpath(tutorials, "index.html")) || error("Build docs/make.jl first.")

function package(name, version = "stable")
    repo = "$name.jl"
    MD.MultiDocRef(;
        name = repo,
        path = name,
        upstream = joinpath(@__DIR__, "clones", repo),
        giturl = "https://github.com/JuliaPsychometricsBazaar/$repo.git",
        versions = MD.VersionSelection(version;
            all_versions_url = "https://juliapsychometricsbazaar.github.io/$repo/"),
        fix_canonical_url = false)
end

# Packages without a stable documentation deployment publish only dev.
packages = [
    package("FittedItemBanks"),
    package("ComputerAdaptiveTesting", "dev"),
    package("AdaptiveTestPlots", "dev"),
    package("ItemResponseDatasets", "dev"),
    package("RIrtWrappers"),
    package("PsychometricsBazaarBase"),
]
navigation = [
    MD.MultiDocRef(; name = "JuliaPsychometricsBazaar", path = "learn",
        upstream = tutorials, fix_canonical_url = false),
    MD.DropdownNav("Packages", packages),
    MD.Link("GitHub", "https://github.com/JuliaPsychometricsBazaar"),
]

# FlexSearch indexes the first matching directory. The tutorials are unversioned.
output = joinpath(root, "build")
MD.make(output, navigation;
    rootpath = get(ENV, "SITE_ROOT", "/"),
    search_engine = MD.SearchConfig(; index_versions = ["stable", "dev", "."],
        engine = MD.FlexSearch))

# Documenter pages request both files even for an unversioned site. Normally
# deploydocs creates them, but the tutorials are published by Pages directly.
write(joinpath(output, "learn", "siteinfo.js"), "var DOCUMENTER_VERSION_SELECTOR_DISABLED = true;\n")
write(joinpath(output, "versions.js"), "var DOC_VERSIONS = [];\n")
