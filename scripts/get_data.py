"""Get the data of the project into data/.

Replace the example below with your own source. Keep the raw file untouched:
every change to the data belongs in the analysis code, where it can be seen.
Run with  python scripts/get_data.py
"""
import hashlib
import urllib.request
from pathlib import Path

import numpy as np

DATA = Path(__file__).resolve().parents[1] / "data"


def download(url, path, sha256=None):
    """Download url to path and check its SHA-256 checksum, if given."""
    urllib.request.urlretrieve(url, path)
    if sha256 is not None:
        digest = hashlib.sha256(Path(path).read_bytes()).hexdigest()
        if digest != sha256:
            raise ValueError(f"{path}: checksum {digest} does not match {sha256}")


def make_example(path):
    """Synthetic example: two cosines (periods 20 and 5 samples) plus noise, fixed seed."""
    n, dt = 500, 1.0                     # periods 20 and 5 fall on Fourier frequencies
    t = np.arange(n) * dt
    rng = np.random.default_rng(2026)
    x = 2.0 * np.cos(2 * np.pi * t / 20) + 0.5 * np.cos(2 * np.pi * t / 5) + 0.3 * rng.standard_normal(n)
    np.savetxt(path, np.c_[t, x], delimiter=",", header="time,value", comments="", fmt="%.6f")


if __name__ == "__main__":
    DATA.mkdir(exist_ok=True)
    # download("https://example.org/your_data.csv", DATA / "your_data.csv", sha256="...")
    make_example(DATA / "example_series.csv")
    print("wrote", DATA / "example_series.csv")
