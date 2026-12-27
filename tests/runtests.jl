# Known-answer tests (Vistnes 4.8): run with  julia --project=. tests/runtests.jl
using Test
include(joinpath(@__DIR__, "..", "src", "spectrum.jl"))

@testset "amplitude_spectrum" begin
    n, dt = 512, 0.1
    t = (0:n-1) .* dt
    @testset "cosine amplitude" begin
        f, a = amplitude_spectrum(2.5 .* cos.(2pi * 20 / (n * dt) .* t .+ 0.7), dt)
        @test a[21] ≈ 2.5 atol = 1e-12
        @test maximum(a[[1:20; 22:end]]) < 1e-12
    end
    @testset "mean" begin
        f, a = amplitude_spectrum(fill(3.0, n), dt)
        @test a[1] ≈ 3.0 atol = 1e-12
    end
    @testset "frequency axis" begin
        f, a = amplitude_spectrum(zeros(n), dt)
        @test length(f) == n ÷ 2 + 1
        @test f[end] ≈ 1 / (2dt) atol = 1e-12
    end
    @testset "Parseval" begin
        x = sin.((0:n-1) .^ 1.3)
        f, a = amplitude_spectrum(x, dt)
        @test a[1]^2 + sum(a[2:end-1] .^ 2) / 2 + a[end]^2 ≈ sum(x .^ 2) / n atol = 1e-12
    end
end
