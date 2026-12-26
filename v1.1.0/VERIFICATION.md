# What was checked for v1.1.0

The [mathematical supplement](paper/supplement.pdf) states the theorem for arbitrary congruent-ball packings, proves the reduction to finitely checkable inequalities and explains the certificate arithmetic. The [table](bounds.csv) gives the exact rational upper endpoints. Each row includes two proof records, the corresponding input hash and the historical reference. See [SOURCES.md](SOURCES.md) for provenance and limits of the comparisons.

## Recalculation on 26 December 2026 UTC

Both proof computations were run again for every **selected** witness. The [replay index](replay.csv) records their commands, witness identifiers, exact numerators and the SHA-256 digests of both archived JSON records. The commands in its `check_A` and `check_B` fields are arguments to Python in this subdirectory. Use the dispatcher below to isolate outputs. The index is a log of the author's checks. The evidence can be tested without trusting that log.

| Set | Replayed pairs | Cross-check |
|---|---:|---|
| 51, 97, 119 | 3 | Two computations of the free constant-mode charge, including both cube checks for 51 |
| Other selected rows in 49–128 | 11 | Partition, angular positivity, radial intervals and both half-lines |
| 151, 154, 164, 186, 196, 210, 234 | 7 | Direct reruns on the selected replacements, including the row with the largest percentage decrease |
| Remaining selected dimensions above 128 | 144 | Both computations in the full high-dimensional review |

The seven highlighted reruns use exactly the files in the released table. In particular dimension 164 uses [peak0.json](H457/d164/peak0.json). A replay of a weaker witness in the same dimension would not count. The 15 [alternative witnesses](alternatives.csv) have paired earlier proof records and were checked for consistency, selection and price. They are excluded from the 165 rerun pairs.

The computations above took place in batches. The release driver also underwent a separate test beginning with an empty extraction and no external data. Retrieval and digest checks succeeded. For 55, 150, 164, 190 and 279 the driver regenerated both output records from scratch in temporary directories and compared their entire decoded JSON values. This test includes the smallest reported relative decrease, the largest, a profile substitution and the last dimension. The default audit and these temporary-directory tests are distinct. No claim of an outside referee's review is made.

## Running the checks

From the repository root with assertions enabled, use CPython 3.12 and the pinned python-flint package. The tests used CPython 3.12.16 and python-flint 0.9.0 on 64-bit Windows. Read the [setup and offline instructions](README.md#reproduction) before using the following commands.

```sh
python -B v1.1.0/inputs.py
python -B v1.1.0/reproduce.py
python -B v1.1.0/reproduce.py --replay 164
```

1. The input script fetches pinned data only. The default audit checks the base and extension manifests, the data hashes, the two receipt bindings, the row-wise objective cells and the proof metadata. It recomputes the selection among all 29 eligible low-dimensional witnesses. It also checks the replay index against the current dispatch code. This audit alone does not run the expensive polynomial proofs.
2. The option `--replay 164` requests both proof computations on that input. New records must agree with the archived JSON after parsing. The byte hashes in the CSV refer to the original serialization. Line endings may differ on a new machine. Use `--all` instead of `--replay 164` for all 165 pairs, or `--all --alternatives` for all 180. Keep the original CSV and witness files byte-for-byte unchanged.
3. The proof methods share FLINT for arithmetic. They use different polynomial and positivity tests as detailed in the paper. The separate rational evaluation of the objective cells uses integer inequalities, rational arithmetic and explicit enclosures of pi. Proofs of the new bounds do not require that a reference solution be optimal.
4. The [negative controls](negative.py) exercise false endpoint claims, invalid constant charges, singular and indefinite blocks, a polynomial negative in the interior and a duplicated JSON field. [The determinant check](origin_check.py) computes the charge in all seven blocks of the five free-origin candidates by determinant expansion. With the coupling fixed, a reduction of the exact fee by one unit of 10^(-65) makes the augmented determinant negative. Charging only for the projection onto the old direction also fails for each of these blocks. These tests guard against specific errors. The global inequalities require the proof calculations.
5. [Lean 4 verification](formal/README.md) applies only to the older endpoints in [targets.csv](formal/targets.csv). The Python audit verifies stored compiler output and source/dependency bindings. A fresh Lean compilation or kernel replay requires the separate commands given there. Every new selected endpoint is strictly smaller than its first-release counterpart when one exists. None is certified by substituting the earlier Lean result.

## Archive integrity

The [base manifest](../SHA256SUMS.txt) covers the files in the base tree, including updated version metadata. The [extension manifest](SHA256SUMS.txt) covers the supplement. The release also supplies a separate checksum file for the downloadable assets. To reconstruct the full source archive from a checkout, choose an output path that does not already exist and run

```sh
python -B v1.1.0/package.py rebuilt.zip
```

Only files listed by these two manifests and the manifests themselves enter the archive. Separately retrieved inputs are excluded. The packager uses sorted names and fixed entry timestamps. Compression libraries can produce different compressed bytes. Compare the enclosed file hashes when using a different environment.
