# Checking the objective values and finite matrices

These checks are deliberately separate from the sign verifiers. They use only the Python 3.12 standard library. The checks neither import FLINT nor require a Lean environment. Commands are in the [package guide](../README.md).

## Absolute scale

The positive quantity
\[
 T=\frac{\sum z_j+C}{\sum(-1)^j z_j}
\]
uses the full charge \(C\) specified by each reference file. For a new witness, sum \(a_i^2/d_i\) over all components, including the additional matrix component in dimension 51. The density expression is \(B=T(s_0/8)^{n/2}/\Gamma(1+n/2)\). The two input sets have separate scales and coefficients.

[The endpoint checker](../scripts/endpoints.py) uses the recurrence for the gamma function down to either \(1\) or \(1/2\). Let \(A\) be \(10^{65}T\) multiplied by \(2/j\) for \(j=n,n-2,\ldots\) while \(j>0\). Then \(A^2(s_0/8)^n\) equals \( (10^{65}B)^2\) times 1 in even dimension and times \(\pi\) in odd dimension. For the latter case use
\[
 \pi=4\left(\arctan(1/2)+\arctan(1/3)\right).
\]
The sum of angles lies between 0 and \(\pi/2\) and has tangent 1. Each arctangent lies strictly between its 128-term and 129-term alternating sums. The program checks the strict interval by squaring both nonnegative endpoints and using the appropriate sides of the enclosure. It also checks that the two displayed values round upwards and that the rounded proposal remains strictly better. The main verifier uses a different arctangent identity.

## Relative comparison

Divide the two expressions for the same dimension and square. All transcendental factors cancel and the value
\[
 R=(B_{\rm new}/B_{\rm ref})^2
   =(T_{\rm new}/T_{\rm ref})^2(s_{\rm new}/s_{\rm ref})^n
\]
is rational. [The ratio checker](../scripts/rational.py) tests this without the absolute calculation. Put \(D=10^{14}\), \(R=a/b\) in lowest terms and \(u=1+\lfloor\sqrt{\lfloor(D^2a-1)/b\rfloor}\rfloor\). A direct integer check in every row yields
\[
 (u-1)^2b < D^2a < u^2b .
\]
Consequently the decrease in percent is strictly between \((D-u)/10^{12}\) and \((D-u+1)/10^{12}\). The lower value equals the percentage printed in the table, in all 80 cases. Compatibility with the absolute brackets is checked separately using \(((E-1)/(L+1))^2<R<(E/L)^2\).

## Semidefinite matrices

For the six entries in the order \(00,01,11,02,12,22\) form the symmetric matrix with rows \((a,b,d),(b,c,e),(d,e,f)\). Check the three entries on the diagonal, all three principal minors of order two and the determinant \(acf+2bde-ae^2-cd^2-fb^2\). Every minor must be nonnegative. For a second check, take successive diagonal entries \(p\) of the residual matrix. At a positive pivot subtract \(vv^\top/p\) with \(v\) the current pivot column. At a zero pivot require that the entire column vanish. A zero final residual gives an exact positive rank-one decomposition with one linearly independent vector per positive pivot. No approximately zero pivot is discarded. Count the positive pivots and compare with the largest order of a strictly positive principal minor.

The 2,597 shell blocks include 2,585 of rank three, one of rank two and eleven of rank one. All 30 extra blocks in dimension 51 are of rank three. Those extra blocks are stored in row order, with positive denominators removed for the rank test. The [audit table](../evidence/rational.csv) specifies the singular harmonic degrees, counted from zero. These ranks describe the supplied representations only.

## Negative tests

[The small rejection test](../scripts/negative.py) first runs both checks on untouched copies. It then lowers the dimension-72 upper endpoint by one unit of \(10^{-65}\), raises the dimension-97 reference lower endpoint by one unit of \(10^{-65}\), or raises the dimension-51 reported reduction by one unit of \(10^{-12}\) percent. Each mutation is applied separately to the original table. An invalid matrix is also tested against both a sign check and a file identity check. All alterations must be rejected at the specified checks. [The geometric tests](../scripts/adversarial.py) separately exercise a discarded dimension-97 certificate, narrow negative intervals, singular matrices and rectangle counts.

None of the numerical comparisons proves the analytic hypotheses of the packing bound. Use the full sign verifiers in the package guide, or the end-to-end Lean proof in dimension 72, for those hypotheses.
