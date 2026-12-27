"""Known-answer tests (Vistnes 4.8): run with  python -m unittest discover tests"""
import sys
import unittest
from pathlib import Path

import numpy as np

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "src"))
from spectrum import amplitude_spectrum  # noqa: E402


class TestAmplitudeSpectrum(unittest.TestCase):
    n, dt = 512, 0.1

    def test_cosine_amplitude(self):
        t = np.arange(self.n) * self.dt
        f, a = amplitude_spectrum(2.5 * np.cos(2 * np.pi * 20 / (self.n * self.dt) * t + 0.7), self.dt)
        self.assertAlmostEqual(a[20], 2.5, places=12)
        self.assertLess(np.delete(a, 20).max(), 1e-12)

    def test_mean(self):
        f, a = amplitude_spectrum(np.full(self.n, 3.0), self.dt)
        self.assertAlmostEqual(a[0], 3.0, places=12)

    def test_frequency_axis(self):
        f, a = amplitude_spectrum(np.zeros(self.n), self.dt)
        self.assertEqual(len(f), self.n // 2 + 1)
        self.assertAlmostEqual(f[-1], 1 / (2 * self.dt), places=12)

    def test_parseval(self):
        x = np.sin(np.arange(self.n) ** 1.3)              # any series
        f, a = amplitude_spectrum(x, self.dt)
        power = a[0] ** 2 + np.sum(a[1:-1] ** 2) / 2 + a[-1] ** 2
        self.assertAlmostEqual(power, np.mean(x ** 2), places=12)


if __name__ == "__main__":
    unittest.main()
