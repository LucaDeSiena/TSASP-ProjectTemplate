"""Make every figure and number of the paper from the data.

Writes figures/spectrum.png and results/results_python.txt. The results file
starts with the code version and the parameters (Vistnes 4.9), so any number
in the paper can be traced to the exact code that produced it.
Run with  python scripts/make_figures.py
"""
import platform
import subprocess
import sys
from datetime import datetime, timezone
from pathlib import Path

import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
import numpy as np

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "src"))
from spectrum import amplitude_spectrum  # noqa: E402

# ---- parameters: every value that changes a result is set here --------------
DATA_FILE = ROOT / "data" / "example_series.csv"
N_PEAKS = 2


def code_version():
    try:
        return subprocess.run(["git", "describe", "--always", "--dirty", "--tags"], cwd=ROOT,
                              capture_output=True, text=True, check=True).stdout.strip()
    except (OSError, subprocess.CalledProcessError):
        return "not a git repository"


d = np.loadtxt(DATA_FILE, delimiter=",", skiprows=1)
t, x = d[:, 0], d[:, 1]
dt = t[1] - t[0]
f, a = amplitude_spectrum(x - x.mean(), dt)
peaks = np.argsort(a)[::-1][:N_PEAKS]

(ROOT / "results").mkdir(exist_ok=True)
with open(ROOT / "results" / "results_python.txt", "w") as out:
    out.write(f"code version: {code_version()}\n")
    out.write(f"run: {datetime.now(timezone.utc):%Y-%m-%d %H:%M} UTC, Python {platform.python_version()}, "
              f"numpy {np.__version__}\n")
    out.write(f"parameters: DATA_FILE = {DATA_FILE.name}, N_PEAKS = {N_PEAKS}\n")
    for k in sorted(peaks):
        out.write(f"peak: period {1 / f[k]:.2f}, amplitude {a[k]:.3f}\n")

(ROOT / "figures").mkdir(exist_ok=True)
fig, ax = plt.subplots(figsize=(7, 3.5))
ax.plot(f, a, "k")
ax.set_xlabel("frequency (cycles per time unit)")
ax.set_ylabel("amplitude")
fig.tight_layout()
fig.savefig(ROOT / "figures" / "spectrum.png", dpi=200)
print((ROOT / "results" / "results_python.txt").read_text())
