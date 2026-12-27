# Amplitude spectrum of a real, evenly sampled series.
using FFTW

"""
    amplitude_spectrum(x, dt)

Return frequencies 0..Nyquist and one-sided amplitudes. A cosine of amplitude a
that falls on a Fourier frequency gives a at that frequency; the value at f = 0
is the mean of x.
"""
function amplitude_spectrum(x, dt)
    n = length(x)
    X = rfft(Float64.(x))
    a = 2 .* abs.(X) ./ n
    a[1] /= 2
    if iseven(n)
        a[end] /= 2                      # the Nyquist term is not doubled
    end
    f = (0:length(X)-1) ./ (n * dt)
    return f, a
end
