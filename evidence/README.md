# Verification records

All files record checks performed on the coefficients and sources in this archive. Use the [guide](../README.md) for commands. Saved outputs serve as comparison targets when rerunning the proofs.

## Arithmetic and geometric certificates

* [primary.json](primary.json) and [secondary.json](secondary.json) contain complete verification records for all 80 dimensions. The first uses integer coefficient signs. The second uses an alternative polynomial construction, interpolation, root isolation and interval bounds. Both use CPython 3.12 and FLINT via python-flint 0.9.0. Their independent code paths are described in the article. There is no claim of an independent human review.
* [coverage.csv](coverage.csv) records the numbers of kernels, rectangles, Gram matrices, subdivisions and contact intervals. The 51-dimensional three-variable problem is reported separately in the second run's matrix field. Its 30 matrix blocks are additional to the shell blocks counted by coverage.csv.
* [rational.csv](rational.csv) records percentages and Gram ranks. [rational.py](../scripts/rational.py) checks them with integer and rational arithmetic. [endpoints.py](../scripts/endpoints.py) checks absolute intervals using two arctangent series. [negative.py](../scripts/negative.py) checks rejections on altered temporary copies.
* [adversarial.py](../scripts/adversarial.py) proves a concrete failure in [rejected97.json](../proof/rejected97.json) and checks the corresponding accepted value. Only [witness/d97.json](../witness/d97.json) is asserted to give the new bound for dimension 97.

## Which checks establish which conclusions?

The two full verifiers establish the signs and objective bounds, including the special 51-dimensional kernel. After restoring the inputs, use `python -B scripts/audit.py` to check the consistency of these stored records. Give the audit script fresh full-run reports with `--primary` and `--secondary` to compare recomputations. The short consistency checks alone cannot establish feasibility. [The proof map](../formal/README.md) describes the three distinct operations of scanning sources, building the Lean modules and replaying the kernel checks. Only the 72-dimensional Lean proof in v1.0.0 covers the entire argument for arbitrary packings. The other rows also have Lean proofs for the objective inequalities and the two half-lines.
