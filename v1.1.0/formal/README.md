# Lean 4 certificates for the earlier endpoints

These proofs are for the v1.0.0 objectives. No theorem in this directory claims one of the smaller v1.1.0 endpoints. Each target has an unrestricted sphere packing constant theorem and a statement for arbitrary sets of centers and arbitrary positive radii, using the limsup volume fraction in balls.

- [targets.csv](targets.csv) binds each dimension, old witness hash, exact numerator over 10^65, source hash, theorem names and log hash.
- [records.json](records.json) contains the import graph, source and build hashes, original object digests and compiler messages. Each endpoint's two axiom reports contain only `propext`, `Classical.choice` and `Quot.sound`. Compiler logs are evidence of the earlier build. They do not substitute for compilation.
- Dimension 72 uses [the original module](../../formal/Sharp72.lean). The additional source modules are in [src](src). We include no precompiled object files. The base code and its upstream attribution are in the [original formal directory](../../formal).

## Verify or compile

Run the commands from the project root. The offline record check requires only Python with assertions enabled.

```sh
python -B v1.1.0/formal/verify.py
```

For a clean build, use the exact Lean 4.37.0 toolchain and the nine pinned package revisions from [the first release](../../formal/README.md). In the root `formal` directory, set up the Lake packages with `lake exe cache get` and find the actual compiler with `elan which lean`. Return to the project root. Replace PATH_TO_LEAN with that compiler's absolute path and PATH_TO_PACKAGES with the absolute path of the populated `formal/.lake/packages`. Use new directories for both outputs.

```sh
python -B formal/rebuild.py --all --deps PATH_TO_PACKAGES --lean PATH_TO_LEAN --out old-build -j 1
python -B v1.1.0/formal/build.py --deps PATH_TO_PACKAGES --lean PATH_TO_LEAN --old old-build --out extra-build -j 1 --threads 1 Sharp55
```

Omit the target name to build the entire extension. Other targets are listed in the `module` column. Retain the same two build directories to resume with unchanged inputs. Add `--retry` for recompilation. To request a separate kernel recheck after compiling a specified extension target, append `--fresh` and the target name to the build command. The compiler's sibling `leanchecker` executable must be available. Use [the original replay command](../../formal/README.md) for Sharp72.

The build invokes the compiler on each module and rejects warnings, error messages and unexpected axiom reports. The record checker independently scans dependencies and disallowed tokens, including `sorry`, `admit` and new axiom declarations. Neither a signature scan nor the Python comparison calculation proves a new Lean theorem.
