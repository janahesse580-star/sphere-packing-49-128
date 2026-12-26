# Certified sphere packing upper bounds in 165 dimensions

**janahesse580 · v1.1.0 · 26 December 2026 · Preprint**

[English supplement](paper/supplement.pdf) · [中文报告](paper/report-zh.pdf) · [中文说明](README.zh.md) · [Exact table](bounds.csv) · [Reproduction notes](#reproduction)

This supplement bounds the occupied volume fraction for arbitrary packings of congruent balls in Euclidean space. The proof applies to all positive radii and all separated sets of centers. The table makes two different comparisons.

| Dimensions | Rows | Unrounded reference objective | Range of conservative decreases |
|---|---:|---|---:|
| 51, 55, 64, 68, 72, 73, 97–103, 119 | 14 | [Our first release](https://github.com/janahesse580-star/sphere-packing-49-128/releases/tag/v1.0.0) | 0.00005729% to 0.00891980% |
| 129–196 | 68 | [JUrban/sp2, sprint/a18](https://github.com/JUrban/sp2/tree/fcd7f658e7b1b15bf1811608e59fe8775300dc1a/sprint/a18) | 0.00000869% to 9.51810328% |
| [197–279, each row listed](extension.csv) | 83 | Same pinned a18 batch | 0.00001595% to 6.21864154% |

The percentages above are rounded down to eight decimal places. The largest reduction in the last two groups occurs at 164. The strict new endpoint there is

```
2765356152692375362209526359121226123936 / 10^65.
```

These are comparisons with fixed feasible objectives. We do not claim an exact packing density, a universal priority result, or a lower bound on the packing density. [Search and provenance](SOURCES.md) records the comparison scope. [Coverage](coverage.csv) retains the 66 unchanged first-release dimensions.

## Reading the evidence

The theorem uses the row in [bounds.csv](bounds.csv). With D = 10^65, the new objective lies strictly between (E−1)/D and E/D. The reference objective lies strictly between L/D and (L+1)/D. Read E from `upper_e65` and L from `reference_lower_e65`. The inequality E < L certifies a decrease. The column `strict_gap_e65` stores L−E. The lower percentage is floor((L−E) × 10^24 / L) / 10^22. Use arbitrary-precision integers. Opening the CSV as floating-point spreadsheet cells can destroy these distinctions.

- [low.csv](low.csv) and [high.csv](high.csv) bind each selected witness to two proof records. The paths in the tables are relative to this directory. The column `source` refers to the historical a18 data. The old project inputs, where applicable, are in [../witness](../witness) with hashes in the table. The entries in [alternatives.csv](alternatives.csv) give 15 other checked low-dimensional witnesses. A smaller integer upper endpoint wins in each dimension.
- In 51, 97 and 119 we use a vector in the constant harmonic space. Dimension 51 also includes the matrix component and two shell partitions. The other improved low-dimensional rows use four to six shells. Each k-shell component requires 1 + 3k(k−1) face tests. The separate matrix term requires a cube check.
- Among dimensions 129–279 there are 21 compact-kernel rows, 44 single-shell rows with a changed radial function, six profile substitutions and 80 purely radial rows. The latter use genuinely changed radial coefficients. The six substitutions keep the radial coefficients and scale, and rigorously lower the origin charge. None of the 165 rows is a scale-only change or a display-only change.

## Reproduction

Use a fresh checkout or the release archive. Run all commands from the **repository root**, one level above this directory. Python 3.12 and python-flint 0.9.0 are the tested combination. Keep assertions enabled. The scripts neither fetch code nor require a numerical optimizer.

```sh
python -m pip install -r requirements.txt
python -B v1.1.0/inputs.py
python -B v1.1.0/reproduce.py
```

The first Python script restores hash-pinned historical inputs, including the 51-dimensional angular data. It verifies Git object IDs for a18 and far and SHA-256 for all restored inputs. Run it again after a network interruption. For an offline source directory use `inputs.py --from-dir PATH`, with `d49.json` through `d279.json` at its root, the six indicated `far/dN.json` files under `far`, and the pinned `frozen.json` at its root. Alternatively supply the previous 51-dimensional `angular.json` and add `--previous`. To verify an already populated directory without networking, use `python -B v1.1.0/inputs.py --check`.

The default audit checks the two manifests, proof-record bindings, cells, selection, display rounding, negative controls and older Lean evidence. To recompute the polynomial and interval proofs from scratch, choose a row or a list of rows.

```sh
python -B v1.1.0/reproduce.py --replay 164
python -B v1.1.0/reproduce.py --replay 51 55 68 72 97 119 129 150 190 279
python -B v1.1.0/reproduce.py --all
```

Each replay writes to a separate temporary tree. It begins without proof receipts and compares both regenerated JSON objects with the archived ones. The interpreter checks the two input digests and endpoint integers. An individual proof may take several minutes. An all-row run may take hours. Add `--alternatives` to include the other 15 low-dimensional witnesses, or `--skip-audit` to skip the repeated table audit after it has already passed. [Verification details](VERIFICATION.md) describe exactly what the author ran.

## Proof map

| Role | Primary calculation | Second calculation |
|---|---|---|
| Partitioned shells | [examine](H374/examine.py) and [primary](H374/primary.py) | [check](H372/check.py) and [bins](H372/bins.py) |
| Free origin | [freeA](H466/freeA.py) | [freeB](H466/freeB.py) |
| 51-dimensional cube | [integer enclosure](../cube.py) | [interval gradients](../recheck/tight.py) |
| One shell | [short arrays](H371/exact.py) or [long arrays](H430/front.py) | [root test](H372/check.py) or [Taylor balls](H421/verify.py), including [higher working precision](H453/verify.py) |
| Two-point inequality | [integer ray](H423/checkA.py) | [enclosed Taylor test](H423/checkB.py) |

Directory numbers keep the historical program paths of the certificates. The [dispatcher](reproduce.py) selects the two computations. The implementations share FLINT arithmetic. [tables.py](tables.py) also verifies the integer cells and charge using standard-library fractions, independent of floating-point optimization. [negative.py](negative.py) tests false endpoint, singular matrix and other invalid cases.

## Formal statements and reuse

[Lean evidence](formal/README.md) concerns precisely indicated v1.0.0 endpoints. **No tighter v1.1.0 value is claimed to follow from an older Lean theorem.** The new results use mathematical proofs with computer-assisted checks. To typeset the papers, run `tectonic supplement.tex` and `tectonic report-zh.tex` in [paper](paper).

Author janahesse580. OpenAI Codex assisted with derivation, programming, computation, checking and writing. The preprint has not been peer reviewed. Original software is under [Apache 2.0](../LICENSE). The author's original papers, documentation and certificate data are under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). External contributions retain their own terms. See [NOTICE](../NOTICE) and [sources](SOURCES.md).
