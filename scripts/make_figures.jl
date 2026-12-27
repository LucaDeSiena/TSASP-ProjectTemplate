# Make every figure and number of the paper from the data.
# Writes figures/spectrum_julia.png and results/results_julia.txt. The results file starts with
# the code version and the parameters (Vistnes 4.9).
# Run with  julia --project=. scripts/make_figures.jl
using DelimitedFiles, Dates, Printf, Plots
const ROOT = normpath(joinpath(@__DIR__, ".."))
include(joinpath(ROOT, "src", "spectrum.jl"))

# ---- parameters: every value that changes a result is set here --------------
const DATA_FILE = joinpath(ROOT, "data", "example_series.csv")
const N_PEAKS = 2

function code_version()
    try
        return strip(read(pipeline(Cmd(`git describe --always --dirty --tags`, dir=ROOT), stderr=devnull), String))
    catch
        return "not a git repository"
    end
end

d = readdlm(DATA_FILE, ',', skipstart=1)
t, x = d[:, 1], d[:, 2]
dt = t[2] - t[1]
f, a = amplitude_spectrum(x .- sum(x) / length(x), dt)
peaks = sort(sortperm(a, rev=true)[1:N_PEAKS])

mkpath(joinpath(ROOT, "results"))
open(joinpath(ROOT, "results", "results_julia.txt"), "w") do out
    println(out, "code version: ", code_version())
    println(out, "run: ", Dates.format(now(UTC), "yyyy-mm-dd HH:MM"), " UTC, Julia ", VERSION)
    println(out, "parameters: DATA_FILE = ", basename(DATA_FILE), ", N_PEAKS = ", N_PEAKS)
    for k in peaks
        @printf(out, "peak: period %.2f, amplitude %.3f\n", 1 / f[k], a[k])
    end
end

mkpath(joinpath(ROOT, "figures"))
p = plot(f, a, c=:black, label="", xlabel="frequency (cycles per time unit)", ylabel="amplitude", size=(700, 350))
savefig(p, joinpath(ROOT, "figures", "spectrum_julia.png"))
print(read(joinpath(ROOT, "results", "results_julia.txt"), String))
