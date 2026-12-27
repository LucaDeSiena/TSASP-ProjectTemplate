# Project title: one line that states the question

**Author:** Your Name, MSc in Physics of the Earth's Interior, Ocean and Atmosphere (PoE), University of Bologna
**Course:** Time Series Analysis and Signal Processing, 2026-27

## Question
Two or three sentences: what you want to find out, and why it matters physically.

## Data
What the data are, where they come from (with DOI or URL and the date you downloaded them) and their licence.
Details in [data/README.md](data/README.md).

## Methods
The course methods you use, with a book reference for each (e.g. "multitaper spectrum, AB Ch. 4").

## How to reproduce the results
Use **one** language. Delete the files of the other two (see "Files" below).

```bash
git clone https://github.com/<your-user>/<this-repository>.git
cd <this-repository>

# Python 3.12
python -m venv .venv && source .venv/bin/activate      # Windows: .venv\Scripts\activate
pip install -r requirements.txt
python scripts/get_data.py
python -m unittest discover tests
python scripts/make_figures.py

# Julia 1.11
julia --project=. -e 'using Pkg; Pkg.instantiate()'
julia --project=. tests/runtests.jl
julia --project=. scripts/make_figures.jl

# MATLAB R2024b or later, base MATLAB only (list any toolbox you add)
#   addpath('src'); runtests('tests'); run('scripts/make_figures.m')
```

Every figure of the paper is in `figures/` and every number in `results/`, written by `make_figures`.
The first line of each results file is the code version (`git describe`), so each number can be traced
to the commit that produced it.

## Files
| Path | Content |
|---|---|
| `data/` | raw data, never edited by hand, and its README |
| `src/` | functions (`spectrum.py`, `spectrum.jl`, `amplitude_spectrum.m`) |
| `scripts/` | `get_data`, `make_figures`: the analysis from data to figures |
| `tests/` | known-answer tests of the functions |
| `figures/`, `results/` | output of `make_figures` |
| `.github/workflows/` | tests run by GitHub on every push: keep the file of your language |

## Results
The main result in one sentence, with its uncertainty, and the figure that shows it.

## Citation and licence
Cite with [CITATION.cff](CITATION.cff). Code under the MIT licence ([LICENSE](LICENSE)); the data keep their own licence.
