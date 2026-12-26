# Provenance and comparison scope

The mathematical statement is about upper **volume density** for arbitrary Euclidean packings of congruent balls. The endpoints in [the main table](bounds.csv) compare specific feasible objectives. They do not establish optimality or priority. The [supplement](paper/supplement.pdf) gives the proof and bibliography.

## Which objective is compared?

- For the 14 improved rows in 49–128 the reference is [our original release](https://github.com/janahesse580-star/sphere-packing-49-128/tree/0097a0d0ed9ad2c7691b72c0cc87948a205021e6), also archived as [v1.0.0](https://doi.org/10.5281/zenodo.25654836). The 66 other dimensions keep their previous bounds. The DOI identifies the earlier work only.
- All 165 selected rows also give a comparison with the [a18 input files](https://github.com/JUrban/sp2/tree/fcd7f658e7b1b15bf1811608e59fe8775300dc1a/sprint/a18/certificates) in JUrban/sp2 at revision `fcd7f658e7b1b15bf1811608e59fe8775300dc1a`. These are the primary reference for every row above 128. We evaluate the objective from the coefficients and its origin charge. The decimal entries in the [sprint summary](https://github.com/JUrban/sp2/blob/fcd7f658e7b1b15bf1811608e59fe8775300dc1a/sprint/results.csv) are insufficient for this purpose. A lower endpoint in this calculation bounds a **reference objective** from below.
- Alexey Kravatskiy's [two-shell table](https://github.com/alexlegeartis/SpherePackings/blob/f9bbca3fdd4734ee73628494690a8cec1e111622/research/two_shells_20261225/BOUNDS.md) and [separate entry for 51](https://github.com/alexlegeartis/SpherePackings/blob/f9bbca3fdd4734ee73628494690a8cec1e111622/NUMERICAL_BENCHMARKS49_96.md#L71) are relevant to dimensions 49–96. We transcribed the displayed density values separately. The column `kravatskiy_display_only` is for orientation. We did not reconstruct all 48 unrounded objectives from that table. They play no role in the certified percentages.

## Inputs and intellectual sources

The analytic background includes [Cohn and Elkies](https://doi.org/10.4007/annals.2003.157.689), the cyclic three-point argument of [Cohn, de Laat and Salmon](https://arxiv.org/abs/2206.15373) and [Schoenberg's characterization](https://doi.org/10.1215/S0012-7094-42-00908-6). The shell construction builds on [Kravatskiy's analysis](https://github.com/alexlegeartis/SpherePackings/blob/f9bbca3fdd4734ee73628494690a8cec1e111622/research/two_shells_20261225/PROOF.md). The [multi-kernel work of ramuza0113-sketch](https://github.com/ramuza0113-sketch/sphere-packing-3pt-lean4/tree/e06b31f7faaa505a462cd2e7be38a2f3ebfdb0b8) informed the direct-sum approach. Prior solutions and profiles informed our search. We make no claim to have originated every coefficient, starting vector or mathematical ingredient.

[inputs.py](inputs.py) and the [base retrieval script](../scripts/fetch.py) download only pinned data. The archive does not bundle the external source collections. Use the original authors' terms for those works.

| Data | Origin | Local checks |
|---|---|---|
| a18 in 49–128 | JUrban/sp2, fixed revision above | [base pins](../price/pin.json) |
| a18 in 129–279 | Same revision | [source pins](source-pins.json) |
| Profiles at 150, 152, 153, 155, 156 and 157 | [far/certificates](https://github.com/JUrban/sp2/tree/fcd7f658e7b1b15bf1811608e59fe8775300dc1a/far/certificates) at the same revision | [far pins](far-pins.json) and [assembly recipes](recipes.json) |
| Matrix component in 51 | [Kravatskiy's power-six input](https://github.com/alexlegeartis/SpherePackings/blob/1b95e843f074417369fe054a00c3a4dc007db098/verifications/general51_jointp6_20261117/geometry/dim51/frozen.json) | [normalization and earlier source](../proof/PROVENANCE.md) |

For the six profile substitutions the same a18 radial function and scale are used with the indicated harmonic coefficients. Restoration checks the hashes of the downloads and the reconstructed witnesses. The 51-dimensional matrix input is normalized as in the first release. Its constant-mode coupling in the selected new witness is certified separately.

The [Lean source map](../formal/vendor.json), [upstream notice](../formal/NOTICE-CohnElkies) and [license](../formal/LICENSE-CohnElkies) credit Seewoo Lee's [CohnElkies project](https://github.com/seewoo5/cohn-elkies-refactor/tree/faf12d21dd315d8998aec11601fe005bb6f0769c) and predecessors. See [NOTICE](../NOTICE) for authorship, software and document licenses and AI assistance. The new formal records concern exclusively the older rational endpoints in [targets.csv](formal/targets.csv).

## Literature check, 26 December 2026 UTC

The check was a screen of publicly retrievable material. Seven GitHub repository searches returned 91 distinct owner/repository pairs. We checked relevant project descriptions, recent activity, comparison tables and the pinned revisions above. In particular we checked the heads of JUrban/sp2, alexlegeartis/SpherePackings and ramuza0113-sketch/sphere-packing-3pt-lean4 again when fixing the endpoints. They agreed with the cited revisions.

The arXiv search included the December listings in [math.MG](https://arxiv.org/list/math.MG/2026-12), [math.OC](https://arxiv.org/list/math.OC/2026-12), [math.CO](https://arxiv.org/list/math.CO/2026-12), [math.NT](https://arxiv.org/list/math.NT/2026-12) and [cs.IT](https://arxiv.org/list/cs.IT/2026-12). These were title screens with cross-listings, followed by inspection of selected results. The [asymptotic improvement in arXiv:2612.31342](https://arxiv.org/abs/2612.31342) does not, on its own, furnish the required row-wise finite-dimensional certificate. We also searched Zenodo and DataCite. The relevant general-packing results described in [Zenodo 25251616](https://zenodo.org/records/25251616) and [Zenodo 25259526](https://zenodo.org/records/25259526) concern dimensions at most 48.

We found no newer same-normalization certified upper bound in the screened material that displaced a reported endpoint. Access, indexing and search terms limit this assessment. It is not an exhaustive survey or an independent referee report. Results for lattices only, lower bounds, center densities without conversion, kissing numbers and asymptotic exponents were excluded from the comparison.
