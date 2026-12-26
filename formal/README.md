# A machine-checked sphere packing bound in dimension 72

**janahesse580 · v1.0.0 · 26 December 2026**

The theorem in [Sharp72.lean](Sharp72.lean) bounds the density of arbitrary equal balls. The second statement quantifies over every set of centers and every positive radius. It requires only the separation condition. No optimization routine, Python arithmetic or stored log is needed for the theorem.

* `Shells.Example72.density_72_exact` proves that the unrestricted packing constant is strictly below 5817463544608706384928236728506130233976182310790079942 / 10^65.
* `Shells.Example72.packing_72_exact` gives the upper limit in expanding Euclidean balls explicitly.
* [Comparison72.lean](Comparison72.lean) proves that even the coarser bound in [Density72.lean](Density72.lean) at scale 10^-45 is below (1 − 276470434310 / 10^14) times the historical objective defined in [Reference72.lean](Reference72.lean). The latter uses the 158 coefficients, common scaling of those coefficients and the origin charge, and Fourier scale from [a18](https://github.com/JUrban/sp2/blob/fcd7f658e7b1b15bf1811608e59fe8775300dc1a/sprint/a18/certificates/d72.json). The identity and date of that file are external provenance facts. No claim of priority is formalized.

## Rebuild

Use Lean 4.37.0, Git and Python 3.12 with assertions enabled. Set up the pinned Lake packages with their compiled mathlib cache. The dependency directory contains a checkout of each revision recorded in [lake-manifest.json](lake-manifest.json). With a populated cache this check is local and does not modify the dependencies. Choose a fresh output directory outside the source tree. Run the commands below inside `formal`. To obtain the dependencies first run `lake exe cache get` here using the supplied `lean-toolchain` and manifest. Use `.lake/packages` for PATH_TO_PACKAGES and the executable identified by `elan which lean` for PATH_TO_LEAN. Avoid changing package revisions. For a source-only scan without dependencies run `python -B rebuild.py --all --scan --out ../scan`.

```text
python -B rebuild.py --deps PATH_TO_PACKAGES --lean PATH_TO_LEAN --out ../proof-72 -j 2
python -B rebuild.py --deps PATH_TO_PACKAGES --lean PATH_TO_LEAN --out ../proof-all -j 2 --all
```

The first invocation follows the dependency graph of Sharp72 and builds 129 files. The second builds all 166 files including the Euler and ray families for all 80 dimensions and tests for rejection of invalid packed integers. Only 72 has the full concrete analytic certificate here. Large integer proofs are resource-intensive. Use -j 1 if memory is limited. Use `python -B crosswalk.py` after installing the arithmetic dependency and running `python -B ../scripts/fetch.py` to verify how the witness data give the constants used in the proof. The source hash table [sources.json](sources.json) binds the 166 source paths to their SHA-256 hashes. No compiled project files, git repository, or local installation paths are supplied.

## Kernel replay

After either rebuild, an optional check asks the same Lean kernel to replay the declarations imported by Sharp72 and the module itself in an empty environment. The command expects a real Lean executable with leanchecker in the same directory. Run it from the formal directory. The output directory must be the one populated by the earlier rebuild. This step can take longer than the original compilation.

```text
python -B fresh.py --deps PATH_TO_PACKAGES --lean PATH_TO_LEAN --out ../proof-72
```

For the full build replace the output path by the directory used for that build. This command targets only the imports of Sharp72 and Sharp72 itself, even when all 166 modules have been compiled. It does not use an independent proof kernel. For an initial environment test, the optional flag `--paths-only` skips replay.

## Where to inspect the argument

1. [Bridge.lean](Bridge.lean), [TripleShell.lean](TripleShell.lean) and the PackingM modules connect analytic certificates to the general packing problem. [Assembly.lean](Assembly.lean) supplies the finite harmonic kernel and the exact Euler representation. The earlier conditional transfer is used inside the concrete proof.
2. [Rays.lean](Rays.lean), [Pair72.lean](Pair72.lean) and [ToFaces72.lean](ToFaces72.lean) discharge the half-line tests, contact intervals, Gram construction, polynomial identities and scalar charges.
3. [GuardBits.lean](GuardBits.lean) through [GridForm.lean](GridForm.lean) prove a bivariate nonnegativity checker with exact integer evaluations and explicit no-borrow conditions. [FaceCode.lean](FaceCode.lean) generates the homogeneous expressions. Every module named F followed by three digits checks one closed panel's numerical condition with kernel reduction.
4. [PanelRules.lean](PanelRules.lean) proves the analytic interpretation, including the limiting endpoints. [Rectangles72.lean](Rectangles72.lean) combines all 24 panels into the 19 inequalities. The dimension-72 result follows with no remaining certificate assumption.
5. [PrecisePi.lean](PrecisePi.lean), [Values80.lean](Values80.lean) and [PriceTheorem.lean](PriceTheorem.lean) verify the complete table of old and new objectives. Identifier `Shells.Values.values80` quantifies over the 80 paired rows. All bounds use strict intervals of width 10^-65. The reference data use only parity sums and the charge. The comparison proves an inequality between numbers. It supplies no geometric certificate. [Sharp72.lean](Sharp72.lean) instantiates the separately constructed certificate for dimension 72.
6. Each final theorem lists only propext, Classical.choice and Quot.sound. Verification is by the Lean kernel. No external review is implied.

## Credits

The project builds on Seewoo Lee's CohnElkies formalization, with its own upstream contributors. See [vendor.json](vendor.json), [LICENSE-CohnElkies](LICENSE-CohnElkies) and [NOTICE-CohnElkies](NOTICE-CohnElkies). The prior 51-dimensional release and the computational manuscript describe related results. OpenAI Codex assisted with mathematical development, implementation, formalization, checks and writing.
