"""Amplitude spectrum of a real, evenly sampled series."""
import numpy as np


def amplitude_spectrum(x, dt):
    """Return frequencies 0..Nyquist and one-sided amplitudes.

    A cosine of amplitude a that falls on a Fourier frequency gives a at that
    frequency; the value at f = 0 is the mean of x.
    """
    x = np.asarray(x, dtype=float)
    n = len(x)
    X = np.fft.rfft(x)
    a = 2 * np.abs(X) / n
    a[0] /= 2
    if n % 2 == 0:
        a[-1] /= 2                       # the Nyquist term is not doubled
    f = np.arange(len(X)) / (n * dt)
    return f, a
