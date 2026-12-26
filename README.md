# Certified upper bounds for sphere packing

**janahesse580 · Preprint v1.1.0 · 26 December 2026**

[Release](https://github.com/janahesse580-star/sphere-packing-49-128/releases/tag/v1.1.0) · [English paper](v1.1.0/paper/supplement.pdf) · [中文报告](v1.1.0/paper/report-zh.pdf) · [Exact bounds](v1.1.0/bounds.csv) · [Proof and reproduction guide](v1.1.0/README.md) · [中文说明](v1.1.0/README.zh.md)

The [v1.1.0 supplement](v1.1.0/) improves 14 first-release endpoints and gives 151 further upper bounds in dimensions 129 through 279 relative to the pinned [a18 objectives](https://github.com/JUrban/sp2/tree/fcd7f658e7b1b15bf1811608e59fe8775300dc1a/sprint/a18). All apply to unrestricted congruent-ball packings. The [full coverage table](v1.1.0/coverage.csv) includes the 66 unchanged dimensions. The [formal theorems](v1.1.0/formal/targets.csv) concern the earlier values only.

From the repository root, install the dependencies in `requirements.txt`, run `python -B v1.1.0/inputs.py`, then `python -B v1.1.0/reproduce.py`. Add `--replay 164` to the latter command to regenerate both proofs in dimension 164.

The original [v1.0.0 tag](https://github.com/janahesse580-star/sphere-packing-49-128/tree/v1.0.0), release assets and version DOI remain available. The older report and the root-level `bounds.csv` below describe that first release.

---

# Three-shell upper bounds for sphere packing in dimensions 49 through 128

**janahesse580 · Preprint v1.0.0 · 26 December 2026**  
[DOI 10.5281/zenodo.25654836](https://doi.org/10.5281/zenodo.25654836) · [Release and checksums](https://github.com/janahesse580-star/sphere-packing-49-128/releases/tag/v1.0.0)  
[Paper](paper/shells.pdf) · [中文报告](paper/report-zh.pdf) · [逐维精确端点](bounds.csv) · [中文复现说明](README.zh.md) · [Sources](proof/PROVENANCE.md)

The 80 rows bound the volume fraction of arbitrary packings of congruent Euclidean balls. Each new upper bound is strictly below the corresponding **unrounded** objective in [JUrban/sp2 a18, revision fcd7f658](https://github.com/JUrban/sp2/tree/fcd7f658e7b1b15bf1811608e59fe8775300dc1a/sprint/a18). This preprint has not undergone peer review. It makes no claim to exact optimality or global priority.

| Dimension | New strict upper bound | Reduction exceeds |
| ---: | ---: | ---: |
| 51 | 1.36975595139942E-7 | 0.022109063155% |
| 68 | 2.63266682404316E-10 | 0.236360390924% |
| 72 | 5.81746354460871E-11 | 0.276470434310% |
| 73 | 3.96982153142366E-11 | 0.307703738751% |
| 97 | 4.68074765303895E-15 | 0.307866407203% |
| 103 | 4.86503584766463E-16 | 0.232450396876% |
| 119 | 1.02624004877822E-18 | 0.757764347569% |
| 128 | 3.16406841180494E-20 | 0.447022205352% |

For each shell component 19 bivariate tests suffice to control the cyclic three-point condition. There are 79 single-component witnesses. Dimension 51 combines two shell components and an extra matrix kernel. The [article](paper/shells.pdf) gives the reduction for any number of shells, the exact certificate procedure and an explicit counterexample to an unsuccessful trial. The two full verifiers cover all 80 dimensions. The **end-to-end Lean theorem** for arbitrary packings covers **dimension 72** in this release.

## Restore the separate reference inputs

The source tree contains all 80 new witnesses. It omits the 80 historical JSON files and the old angular input for the extra kernel in dimension 51. Use CPython 3.12 from the repository root with assertions enabled. The first command below is always offline. The second retrieves fixed revisions over HTTPS, reconstructs the 51-dimensional block data and checks every SHA-256 hash. The third checks the restored files offline.

```text
python -I -S -B scripts/integrity.py
python -I -S -B scripts/fetch.py
python -I -S -B scripts/fetch.py --check
```

A local copy of the source files also works. Place `frozen.json` and the 80 a18 files `d49.json` through `d128.json` in a single directory and run `python -B scripts/fetch.py --from-dir DIRECTORY`. For the 51-dimensional kernel alone use `--only-51`. The option `--previous` obtains the identical normalized angular input from the previous published 51-dimensional project. All identifiers, formulas and hashes are in [the source notes](proof/PROVENANCE.md), [fetch.py](scripts/fetch.py) and [pin.json](price/pin.json). The script never overwrites an existing input.

To verify any of the other 79 new witnesses without comparisons, install the arithmetic dependency below and run either verifier with the selected dimensions. For instance `python -B verify.py 72` needs no reference download. Compiling the Lean proofs also needs no JSON download.

## A short check using only the Python standard library

After restoring the inputs, the four commands below require no package installation. Run them with Python assertions enabled.

```text
python -I -S -B scripts/integrity.py
python -I -S -B scripts/endpoints.py
python -I -S -B scripts/rational.py
python -I -S -B scripts/negative.py
```

[Absolute intervals](scripts/endpoints.py) checks 160 strict brackets, both display columns and the input hashes. It uses a gamma recurrence and the identity π/4 = arctan(1/2) + arctan(1/3). [Ratios](scripts/rational.py) checks the percentage floors by exact squaring, without using π, and decomposes all 2,627 harmonic matrices. [Rejection tests](scripts/negative.py) runs in a temporary directory beside the package, so this optional step needs a writable parent. The checks above do not establish feasibility of the complete analytic certificates. See the [arithmetic note](proof/Arithmetic.md) for details.

## Check the full certificates

Use CPython 3.12, a fresh virtual environment and python-flint 0.9.0. Keep assertions on and do not set PYTHONOPTIMIZE. Run the following from the directory containing this file. Once the reference inputs are restored and the arithmetic dependency is installed, both verifiers run offline. They require no optimizer or Lean installation. The two full checks can take substantial CPU time. Decrease the worker count if memory is limited.

```text
python -B scripts/integrity.py
python -m pip install -r requirements.txt
python -B scripts/fetch.py --check
python -B compare.py
python -B verify.py -j 4 --report first.json
python -B recheck/all.py -j 4 --report second.json
python -B scripts/audit.py --primary first.json --secondary second.json
python -B scripts/adversarial.py
python -B scripts/tables.py
```

The two new report files must have fresh names. For a short proof run use `python -B verify.py 72` or `python -B recheck/all.py 72`. A partial report cannot replace either full report in the audit. Running `scripts/audit.py` alone compares saved records and does not repeat the mathematics.

* [verify.py](verify.py) performs rational sign checks, calls [cube.py](cube.py) for the matrix term and computes strict volume brackets. [recheck/all.py](recheck/all.py) implements a separate arithmetic path with polynomial interpolation, root isolation and interval arithmetic. The programs share the coefficient files, Python and FLINT. They never call a numerical optimizer.
* [compare.py](compare.py) checks Git blob identities and recomputes both objectives. Comparison with a historical expression is separate from the sign proof for the new witnesses.
* [evidence](evidence/) records the primary proof, the independent arithmetic checks and the Lean build. The coverage sheet counts only shell Gram blocks. In dimension 51 there are also 30 matrix blocks and a three-variable sign calculation. The counts in the paper refer to actual certificate checks.
* [bounds.csv](bounds.csv) stores the reference display value, an upward-rounded new display bound and integer endpoints. Multiply the two columns ending in `_e65` by 10^(-65). The new upper endpoint is below the lower endpoint of the reference **upper-bound expression**. Divide the `_e12` integer by 10^12 for the percentage decrease rounded down. Use integer or rational arithmetic. Spreadsheet software can round long strings.
* [proof/scalars.csv](proof/scalars.csv) also stores the integer floor of the midpoint of the two endpoints. It is an intermediate ordering check. The strict comparisons and percentage floors use the endpoints themselves.

## Lean 4 verification

The dimension-72 theorem requires only positive radius and pairwise separation. In [Sharp72.lean](formal/Sharp72.lean), `Shells.Example72.density_72_exact` and `Shells.Example72.packing_72_exact` establish the endpoint in `bounds.csv` at scale 10^-65. The suffix refers to exact rounding of this upper endpoint. The numerical improvement over the a18 objective exceeds 0.276470434310 percent. [Comparison72.lean](formal/Comparison72.lean) includes a direct comparison to a18 using the coarser 10^-45 bound.

[PriceTheorem.lean](formal/PriceTheorem.lean) proves the strict comparisons of the objective expressions in all 80 dimensions. [AllRays.lean](formal/AllRays.lean) combines all the Euler expansions and both half-line tests in each dimension. The full concrete argument for the contact intervals and three-point geometry is in Lean for dimension 72. The other 79 dimensions rely on the exact computations described in the paper for these steps.

Run these commands from the package root, with a fresh output directory. Git, Lean 4.37.0 and a compiled Lake packages cache at the exact revisions in [lake-manifest.json](formal/lake-manifest.json) are required for the second and third commands. To prepare the cache from scratch use the pinned toolchain and `lake exe cache get` within `formal`. After preparation the rebuild is local. Allow substantial time for the integer computations. Set -j 1 to reduce peak memory.

```text
python -B formal/crosswalk.py
python -B formal/rebuild.py --deps PATH_TO_PACKAGES --lean PATH_TO_LEAN --out ../check72 -j 2
python -B formal/rebuild.py --deps PATH_TO_PACKAGES --lean PATH_TO_LEAN --out ../check-all --all -j 2
```

The first command checks the generated numerical inputs against the rational source files after running `scripts/fetch.py`. It is independent of the theorem proof. The second compiles the 129 local modules required for the dimension-72 theorem. The third compiles all 166 modules, including rejection tests. Either compilation starts with no local proof objects. The script checks tracked dependency files, Git revisions, source hashes and compiler version. It reports warnings, failing modules and the axiom dependencies of the final statements.

The mathematical proof refers to the explicit integer data in the Lean files, without invoking a solver or an external arithmetic oracle. The match between those integers and the supplied files, the identity of the Git blobs and the literature search are separate reproducibility and provenance checks. See [the proof map](formal/README.md) for the proof structure.

For the optional fresh-kernel replay of the main theorem and its imports using the same Lean kernel, see [the replay instructions](formal/README.md#kernel-replay).

## Typesetting

The English article and Chinese report are in [paper](paper/). From that directory run `tectonic shells.tex` and `tectonic report-zh.tex` with the corresponding TeX resources, including Fandol. The included PDFs have already been compiled. The table fragments are generated by `scripts/tables.py --write`. Without the flag the script checks the existing files. Run the integrity check on an unmodified copy before regenerating anything.

## Citation, authorship and licenses

janahesse580. *Three-shell upper bounds for sphere packing in dimensions 49 through 128*. Preprint, v1.0.0, 26 December 2026. [doi:10.5281/zenodo.25654836](https://doi.org/10.5281/zenodo.25654836). See [CITATION.cff](CITATION.cff).

janahesse580 set the research scope and directed the release. OpenAI Codex contributed substantially to the derivations, searches, experiments, programs, verification, Lean development and writing. Neither program constitutes an external referee report.

The original papers, documentation and certificate data are available under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). Original software, including Lean sources, is licensed under [Apache 2.0](LICENSE). See [NOTICE](NOTICE) and [provenance](proof/PROVENANCE.md) for third-party rights, upstream attribution and the scope of the computational checks.
