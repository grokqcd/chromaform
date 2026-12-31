# Sampling the complete tritium contractions

The rest G1g diagonal has 77 [slot representatives](PFAFFIAN_TRITIUM.md).
Only five send one quark from every sink baryon to every source baryon.
They form the complete bipartite graph K₃,₃. The other 72 are summed
exactly from the original input, with all their exchange signs.
The experimental CPU option `--lang-tritium` replaces just the K₃,₃
calculation in `--alternating-tritium`. It retains the same D0
projection and rejection check. It does not change the v3 map.

[Lang, Edwards and Peardon](https://arxiv.org/abs/2411.10395v1)
localize the basis, then sample mode tuples with replacement and sum
spin exactly. For this three-nucleon test I compared direct triplet
sampling with a conditional version that integrates more indices
analytically. These geometries and draw counts are specific to this
test. The estimates target the deterministic **projected** contraction.
Its D0 input defect is a separate systematic effect.

For sampling without replacement, see the [stratified estimator](#stratified-sampling-without-replacement)
and [its 128-mode results](#comparison-with-48-propagated-draws).
The [variance pilot](#estimating-the-within-group-variance) estimates
where to spend the 37 full contractions and supplies a control variate.
The [multilevel estimator](#multilevel-control-variates) adds a paired
intermediate calculation. See the [comparison](#multilevel-results-at-128-modes)
for measured cost and precision.

## Localizing the measured tensors

With eigenvectors V as columns and gauge-covariant point sources Q,
form A₀ = V†Q. For full-rank A₀ = X Σ Y†, take U = X Y†.
This gives the paper's flow limit because each positive singular
value obeys dσ/ds = (1 − σ²) σ and approaches one. The smeared
subspace is unchanged. In W = V U the sink baryon has U on each
leg, the prepared source has its complex conjugate, and the propagator
is U_sink† P U_source. In the full sum the unitary factors cancel.

The 20³ test uses the first 128 archived modes of configuration 1000
at storage times 208 and 209. The first 42 anchors contribute three
columns each, the 43rd contributes two. Anchor s has coordinates
floor(20 ((s, 6s, 20s) mod 43) / 43), for s = 0,…,42. At each
anchor take the values of modes 0, 1 and 2 as the color directions
and zero every other site. Both U matrices passed unitarity tests
to 2.34 × 10⁻¹⁵. The mean fraction of squared norm within three
sites of an anchor increased from about 1.5% to 32–33%.

## What is random

For the direct control I drew one ordered triple for the last sink
and one for the last source using their respective |B| distributions.
For each pair the remaining four vertices form a trace of four
matrices with fixed outer indices. The 171 spin words use the same
draws. The direct estimator divides by the product of the two tuple
probabilities. The test uses 16 independent groups of 32 draws per
end, crossing all 32 × 32 pairs within a group. Only the group means
are independent. The two distributions come from the measured tensors
on this configuration. The paper also discusses averaging them over
an ensemble.

The installed conditional version samples a single source leg. In
the [square cut](PFAFFIAN_TRITIUM.md#an-optional-d0-projection),
the right panel has the form

    R[ℓj,zt] = Σ_u B_source[u,z,ℓ] V_dc[u,t,j].

For each of the seven squares, keep ℓ fixed in the right panel **and**
in the final closure. Sum u, z and every other mode index exactly.
Let X_ℓ contain the signed sum over all seven squares at that ℓ.
The complete part is K = Σ_ℓ X_ℓ. The chosen orientation may differ
across spin words. It must agree between the panel and its closure.

The marginal of the source triple proposal sums the other two legs.
Add 1% uniform mass to retain support. With D draws and counts m_ℓ,

    p_ℓ = 0.99 Σ_uz |B_source[u,z,ℓ]| / Σ_uzr |B_source[u,z,r]| + 0.01/N
    K̂ = Σ_ℓ m_ℓ X_ℓ / (D p_ℓ)
    Ĉ = C_72 + K̂.

This is a Hansen–Hurwitz estimator. Since E[m_ℓ] = D p_ℓ, its
expectation is the deterministic D0 result. A sampled mode is
computed once even if drawn repeatedly. Sharing the same mode across
a linear sum preserves the mean and any cancellations among the
words. The samples are never multiplied together.

The XML standard error is the square root of the estimated variance
of the complex mean, combining real and imaginary variances.

    SE² = Σ_ℓ m_ℓ |X_ℓ / p_ℓ − K̂|² / [D (D − 1)].

An independent full enumeration allows the exact sampling RMS to be
computed from Σ_ℓ p_ℓ |X_ℓ/p_ℓ − K|² / D. The reported RMS takes the
square root. These errors describe random sampling on one gauge
configuration. They do not estimate gauge noise. With few draws the
sample SE can itself be noisy.

## An experimental proposal using the propagator

With `<propagated>true</propagated>`, take A = (P₀₀ + P₁₁)/2 in
the localized basis, and transport the sink on all three legs.

    F[i,j,ℓ] = Σ_xyz Bs[x,y,z] A[x,i] A[y,j] A[z,ℓ]
    r_ℓ = Σ_ij |F[i,j,ℓ]|²
    p_ℓ = 0.99 r_ℓ³ / Σ_k r_k³ + 0.01/N

Cubing the column weight is a heuristic for a product of three
propagated baryons. I chose this proposal after comparing weights
on these two separations. Its precision on other configurations is
unknown. The proposal costs O(N⁴). It changes only the sampling
probability, and requires neither the exact answer nor any of the
full-mode variance diagnostics at run time. The estimate still includes
off-diagonal spins, all 171 words and all the original signs.

## Running the conditional version

On the Mac, set MOD to the archived 20³ × 256 file with 130 stored
modes per time. Build the example in the Redstar source tree from the
Redstar root and create U208.bin and U209.bin in a fresh directory.
The reader in this example is specific to this MOD layout.

```sh
mkdir lang-basis
c++ -O3 -std=c++17 docs/roper/lang_basis_20.cc -framework Accelerate -lz -o lang-basis/lang_basis_20
(cd lang-basis && ./lang_basis_20 "$MOD")
```

Use a prepared [tritium numerical XML](PFAFFIAN_TRITIUM.md#replay-and-interpretation)
and a fresh output database. Add a sibling of Param under RedstarNPt.

```xml
<Lang>
  <basis_dir>/path/to/basis</basis_dir>
  <draws>24</draws>
  <propagated>false</propagated>
  <seed>24110395</seed>
</Lang>
```

The basis directory must contain U208.bin and U209.bin for this
example. Each holds N × N native complex doubles in row-major order,
indexed [old mode, new mode], with no header. The file names use the
storage time after adding the origin. Use the same mode order and
eigenvector phases as the baryon SDB. The driver checks dimensions
and unitarity. The seed must be nonnegative and the draw count at
least two. Each separation uses seed + Δt, with Δt the sample ordinal.

```sh
export OMP_NUM_THREADS=1 OMP_DYNAMIC=false VECLIB_MAXIMUM_THREADS=8
export NPT_PREFETCH_ELEMENTALS=false
redstar_pfaffian_npt --lang-tritium input.xml report.xml
```

The SDB contains the sampled total with the usual boundary convention.
The XML Lang/estimates elements give the separate 72-network sum, K₃,₃
estimate and standard error before applying any common boundary sign.
Each selected mode records its probability, multiplicity and unweighted
complex contribution. The sampling controls and basis path are in the
input. Preserve the basis matrices and XML beside the SDB for a replay.

## Results on the two measured separations

For one 20³ × 256 configuration and the supplied rest G1g diagonal
(2I_z = +1), the 72 exact contributions are unchanged at both times.
The five complete networks account for 1.77 and 8.55 parts per million
of the total magnitude at Δt = 0 and 1. All pairs of numbers below
follow that order. Relative errors use complex magnitudes.

| Method | Wall / peak RSS | Observed relative error in K₃,₃ | Observed relative error in total |
| --- | ---: | ---: | ---: |
| Previous deterministic D0 | 2,229.98 s / 4.22 GiB | reference | reference |
| Deterministic D0 repeat | 2,645.14 s / 4.03 GiB | — | identical |
| 72 only, cost control | 90.84 s / 2.09 GiB | 100.0% / 100.0% | 1.77e-06 / 8.55e-06 |
| Direct, 16 × (32 × 32) | 179.65 s / 2.45 GiB | 702.4% / 257.4% | 1.25e-05 / 2.2e-05 |
| Source, 8 draws | 207.89 s / 3.60 GiB | 10.5% / 24.9% | 1.86e-07 / 2.13e-06 |
| Source, 24 draws | 405.57 s / 3.56 GiB | 23.1% / 9.6% | 4.1e-07 / 8.22e-07 |
| Source, 48 draws | 669.48 s / 3.62 GiB | 34.4% / 18.0% | 6.1e-07 / 1.54e-06 |
| Propagated, 8 draws | 302.10 s / 3.51 GiB | 23.0% / 12.6% | 4.07e-07 / 1.08e-06 |
| Propagated, 24 draws | 553.80 s / 3.68 GiB | 15.0% / 20.0% | 2.65e-07 / 1.71e-06 |
| Propagated, 48 draws | 913.71 s / 3.51 GiB | 13.9% / 7.2% | 2.46e-07 / 6.15e-07 |

The cost control omits K₃,₃ solely to time the exact complement.
The direct calculation used 16 independent pairs of sample lists,
with 32 draws per endpoint in each list. Using all Cartesian pairs
resulted in large sampling noise. Source and propagated denote the
two conditional proposals. Both retain all 128 modes in the support.

### Expected sampling error

The values below use full enumeration of all 128 conditional sums,
independent of which modes were drawn. Each row reports the expected
root mean square relative error over repeated draws on this configuration.
The exact sums and these diagnostics are excluded from sampled timings.

| Method | Distinct modes this run | RMS on K₃,₃ | RMS on total | Speed vs earlier D0 | Speed vs repeat |
| --- | ---: | ---: | ---: | ---: | ---: |
| Source, 8 draws | 8 / 8 | 58.9% / 54.9% | 1.05e-06 / 4.69e-06 | 10.73× | 12.72× |
| Source, 24 draws | 20 / 22 | 34.0% / 31.7% | 6.03e-07 / 2.71e-06 | 5.50× | 6.52× |
| Source, 48 draws | 37 / 41 | 24.1% / 22.4% | 4.27e-07 / 1.92e-06 | 3.33× | 3.95× |
| Propagated, 8 draws | 8 / 7 | 31.4% / 25.0% | 5.56e-07 / 2.14e-06 | 7.38× | 8.76× |
| Propagated, 24 draws | 20 / 17 | 18.1% / 14.4% | 3.21e-07 / 1.23e-06 | 4.03× | 4.78× |
| Propagated, 48 draws | 37 / 37 | 12.8% / 10.2% | 2.27e-07 / 8.72e-07 | 2.44× | 2.89× |

The observed error need not decrease monotonically in one run. Draws
at 8 and 24 are prefixes of the 48-draw stream for each proposal.
For example at Δt = 0 the source sample with 48 draws reported a
standard error of 7.8% of the exact K₃,₃ magnitude. Its population RMS
error was 24.1%. A small SE from one short run can miss a large mode.

### Does localization help this cut?

The comparison holds the marginal rule, draw count and input tensors
fixed and evaluates the population variance in each basis. The cost
of evaluating these diagnostics is independent of the production runs.

| Basis and weights | K₃,₃ RMS at 48 draws, Δt = 0 | Δt = 1 |
| --- | ---: | ---: |
| Original eigenmodes, source | 12.62% | 13.72% |
| Original eigenmodes, propagated | 7.05% | 14.39% |
| Localized, source | 24.05% | 22.40% |
| Localized, propagated | 12.81% | 10.20% |

Source-only sampling had lower variance in the original basis at both
separations. With propagated weights the original basis was better at
Δt = 0 and the localized basis was better at Δt = 1. In the localized
basis, including propagation information substantially reduced variance
compared with using the source alone. The improved weights were chosen
on this same configuration. Testing them on other configurations
is necessary before interpreting this as a general gain.

The deterministic reference uses the same alternating D0 projection.
The conventional Wick program was measured only through 24 modes in
the earlier work. The 128-mode reversed Wick graph reader shared the
projected square kernel. No speed ratio here uses the conventional
128-mode Wick program as a denominator.

## Stratified sampling without replacement

Use the same localized modes, propagated weights and signed conditional
sums X_ℓ. Sort by decreasing p_ℓ, breaking ties by lower mode number.
Sum the leading H modes exactly. Split the remaining ranks into B
contiguous groups as evenly as possible, giving the first groups any
extra modes. The results below use H = 8 and B = 8, so there are 15
modes per group. The highest weights can change with separation.

Let N_h be the size of group h and P_h its sum of proposal weights.
Reserve two draws per group to estimate the variance. Give each
remaining draw to the unsaturated group with the largest

    P_h² / [m_h (m_h + 1)],

where m_h is its current allocation. Break ties in rank order.
This greedily minimizes Σ_h P_h²/m_h. It uses P_h as a proxy for
N_h times the within-group standard deviation. No X_ℓ is needed
to decide which modes to contract.

Shuffle each group independently and take its first m_h modes.
The inclusion probability in a group is π_h = m_h/N_h. Each selected
mode enters all seven squares once. With x̄_h the complex sample mean,

    K̂ = Σ_{ℓ in exact prefix} X_ℓ + Σ_h N_h x̄_h
    Ĉ = C_72 + K̂
    SE² = Σ_h N_h (N_h − m_h) s_h² / m_h
    s_h² = Σ_{ℓ sampled in h} |X_ℓ − x̄_h|² / (m_h − 1).

The estimator is unbiased because E[1{ℓ selected}/π_h] = 1.
The finite population factor accounts for sampling without replacement.
A fully evaluated group has zero variance. For the exact sampling RMS,
replace each s_h² by the variance over all N_h values with denominator
N_h − 1, sum the variances and take the square root. This diagnostic
uses the previously enumerated 128 contributions. The numerical driver
only reads the usual inputs and the two basis matrices.

For the matched-work run, replace the Lang block above with

```xml
<Lang>
  <basis_dir>/path/to/basis</basis_dir>
  <draws>37</draws>
  <propagated>true</propagated>
  <seed>24110395</seed>
  <exact_modes>8</exact_modes>
  <strata>8</strata>
</Lang>
```

Here draws includes the exact prefix. The allowed range is
0 ≤ H, 1 ≤ B and H + 2B ≤ draws ≤ N. Omitting both new fields
retains the original with-replacement estimator. With stratification,
the report field `probability` gives the proposal weight used for
ranking and allocation. Use `inclusion` for the inverse weight in
the sum. Each selected mode records `stratum`, `population` and
`allocation`. Stratum zero holds the exact prefix. Selections are
nested across budgets for fixed inputs, H, B, seed and C++ library.

## Comparison with 48 propagated draws

On the 20³ × 256 lattice at 128 modes, the original 48 propagated
draws on configuration 1000 selected 37 distinct modes at each
separation. The 37-mode stratified run matches that number of
conditional contractions. The 48-mode stratified run evaluates 11
more modes per separation. All 72 remaining networks were summed
exactly. Their combined complex value matched the deterministic
reference bit for bit at both times in every run.

Pairs are Δt = 0 / 1. Each wall time and peak resident set size
covers **both** separations in one process. Errors are relative
complex magnitudes. The observed error compares one fixed seed with
the deterministic projected D0 result. RMS is the exact sampling
error averaged in quadrature over the design on this configuration.
The repeated runs use the same seeds and reproduce the same values.

| Method | Distinct | Wall (s) | Peak RSS (GiB) | Observed K₃,₃ error | K₃,₃ RMS |
| --- | ---: | ---: | ---: | ---: | ---: |
| Propagated 48 | 37 | 913.71 | 3.509 | 13.87% / 7.19% | 12.81% / 10.20% |
| Propagated 48 repeat | 37 | 925.26 | 3.477 | 13.87% / 7.19% | 12.81% / 10.20% |
| Stratified 24 | 24 | 643.02 | 3.510 | 19.41% / 12.86% | 16.43% / 14.17% |
| Stratified 32 | 32 | 790.68 | 3.507 | 13.78% / 10.40% | 11.41% / 9.48% |
| Stratified 37 | 37 | 1257.79 | 3.422 | 10.07% / 6.18% | 9.81% / 8.51% |
| Stratified 37 repeat | 37 | 926.17 | 3.547 | 10.07% / 6.18% | 9.81% / 8.51% |
| Stratified 48 | 48 | 1145.02 | 3.480 | 10.27% / 3.77% | 7.72% / 6.34% |

| Method | Observed total error | Total RMS | Estimated SE on K₃,₃ |
| --- | ---: | ---: | ---: |
| Propagated 48 | 2.46e-07 / 6.15e-07 | 2.27e-07 / 8.72e-07 | 11.42% / 11.53% |
| Stratified 24 | 3.44e-07 / 1.1e-06 | 2.91e-07 / 1.21e-06 | 9.03% / 6.53% |
| Stratified 32 | 2.45e-07 / 8.9e-07 | 2.02e-07 / 8.11e-07 | 8.90% / 6.54% |
| Stratified 37 | 1.79e-07 / 5.28e-07 | 1.74e-07 / 7.28e-07 | 9.06% / 6.66% |
| Stratified 48 | 1.82e-07 / 3.22e-07 | 1.37e-07 / 5.42e-07 | 6.39% / 4.45% |

The whole-correlator error is small because the five networks together
contribute only 1.77 and 8.55 parts per million of the total magnitude.
The SE column uses only the sample. At small allocations this estimate
can fluctuate appreciably. With 32 modes the observed error at Δt = 1
went up despite the decrease in RMS. With 48 modes the observed error
at Δt = 0 slightly exceeded the result at 37 modes.

* **Same number of contracted modes.** At 37 modes the exact prefix
  and group allocations are 8 + (7, 5, 4, 3, 3, 3, 2, 2) at both times.
  The RMS decrease is 23.4% / 16.6% relative to propagated 48.
  Keeping eight modes exact and sampling the remaining 29 uniformly
  from one group of 120 gives 14.35% / 12.17% RMS. Splitting that group
  and allocating by mass accounts for a 31.7% / 30.1% reduction
  relative to this uniform control.
* **Cost.** The first 37-mode run started under higher load and
  took 20.96 min. The repeat took 15.44 min, compared with
  15.42 min for the propagated repeat. The timings are individual
  measurements. All the peak RSS values are close to 3.5 GiB.
* **Budget.** Of the budgets tested, 32 is the smallest that reduces
  the RMS on both slices relative to propagated 48. It saved
  13.5% of the original wall time. For higher precision, 48 distinct
  modes reduced RMS by 39.7% / 37.8% at 25.3% extra wall time.

The grouping was explored on the same two separations used to measure
its performance. A check at other source times or on held-out
configurations is needed to assess how well the ranking transfers.
These numbers describe sampling uncertainty at fixed gauge field.

## Estimating the within-group variance

For fixed groups, the exact sampling variance of the sum of five
complete networks is

    Var(K̂) = Σ_h N_h² S_h² / m_h − Σ_h N_h S_h².

Here S_h² is the finite-population variance of the complex conditional
sums X_ℓ in group h, with divisor N_h − 1. An additional draw reduces
the variance by N_h² S_h² / [m_h (m_h + 1)]. Greedy allocation is
optimal for equal draw costs because successive reductions decrease.
The challenge is estimating S_h² before selecting the full contractions.

The original 37-mode run sampled just two to seven modes per group.
Transferring its estimated variances to the opposite separation gave
10.71% / 9.53% RMS on the five networks. Both exceed the original
9.81% / 8.51%. We therefore used a deterministic pilot on the target
slice. It uses the same baryons, light perambulators and localized
basis as the measurement.

### A smaller contraction for every mode

For each source mode ℓ compute a pilot value Y_ℓ with dimension k.

1. Keep ℓ and the k − 1 other source modes i with largest
   Σ_j |F[i,j,ℓ]|². F is already available from the propagated proposal.
2. For that source set J, keep the k sink modes a with largest
   Σ_{j in J, σ} |P_σ[a,j]|². The sum includes all four spin blocks.
3. Restrict the two baryon tensors on all three legs, restrict each
   perambulator to those sink rows and source columns, and evaluate
   the same seven squares for the one retained column ℓ. All 171
   spin words and their signs enter the pilot.

For each group, estimate its variance from all its Y values, then form

    A_h = N_h² S_h²(Y)
    w_h = ½ A_h / Σ_j A_j + ½ P_h² / Σ_j P_j².

P_h is the original proposal mass. The blend regularizes the pilot
against loss of information from the restriction. If the pilot is
constant within each group, revert to the mass rule. Reserve two draws
per group and assign each remaining draw by w_h / [m_h (m_h + 1)].
This is a model for allocation only. The eight exact modes and all
randomly selected X values use the full dimension of 128.

### Reusing the pilot as a control variate

The pilot is available for every mode. Its known sum can reduce the
variance further. Fit a complex coefficient using only the exact
prefix E, shrinking the through-origin least-squares slope by half.

    β = ½ Σ_{ℓ in E} X_ℓ conj(Y_ℓ) / Σ_{ℓ in E} |Y_ℓ|²
    R_ℓ = X_ℓ − β Y_ℓ
    K̂ = Σ_{ℓ in E} X_ℓ + Σ_h [β Σ_{ℓ in h} Y_ℓ + N_h mean_sample(R)_h].

If the denominator vanishes use β = 0. The fit and the allocations
are independent of the random tail selections. Conditional on the
input tensors, each expanded residual mean is unbiased for its group
sum. The pilot contribution cancels in expectation. The standard
error formula above now uses the sample variance of R in each group.
Sampling the 72 other networks is unnecessary. They remain exact.

### Running the variance pilot

Use the earlier tritium command with the following Lang block.
With the control disabled this isolates the effect of allocation.

```xml
<Lang>
  <basis_dir>/path/to/basis</basis_dir>
  <draws>37</draws>
  <propagated>true</propagated>
  <seed>24110395</seed>
  <exact_modes>8</exact_modes>
  <strata>8</strata>
  <pilot_modes>18</pilot_modes>
  <pilot_control>false</pilot_control>
</Lang>
```

Set `pilot_control` to true to reuse the same pilot and full selections
in the residual estimator. Omit both pilot fields for the original
mass allocation. A pilot requires propagated stratification and
3 ≤ k < N. The control requires a nonempty exact prefix. The report
contains the pilot values, their within-group variances, the fitted
coefficient, and combined proposal and pilot time. The unweighted
selected values remain full X_ℓ. A census sums X directly.

## Comparison with 37 stratified modes

On the 20³ × 256 configuration 1000 at 128 modes, the variance
allocation reduced sampling RMS by **0.30% / 4.49%**. Reusing the
same pilot as a control variate gave a combined reduction of
**36.26% / 32.01%**. Both comparisons use the original allocation
by group mass as the baseline. Only the five complete networks were
sampled. The combined value of the other 72 was bitwise unchanged.

Each pair is Δt = 0 / 1. Times and peak resident memory cover both
separations together. All runs use seed 24110395 + Δt. Observed errors
are relative complex magnitudes for those draws. RMS uses all 128
conditional values in the previously enumerated population. The SE
uses the sample alone. The common reference is the projected D0 result.

| Method | Time (min) | Peak RSS (GiB) | Proposal + pilot (s) | Observed K₃,₃ error | K₃,₃ RMS |
| --- | ---: | ---: | ---: | ---: | ---: |
| Earlier mass 37 | 20.96 | 3.422 | — | 10.07% / 6.18% | 9.81% / 8.51% |
| Earlier mass 37 repeat | 15.44 | 3.547 | — | 10.07% / 6.18% | 9.81% / 8.51% |
| Fresh mass 37 | 36.94 | 3.519 | — | 10.07% / 6.18% | 9.81% / 8.51% |
| Variance 37 | 41.58 | 3.520 | 5.20 | 12.69% / 2.93% | 9.78% / 8.12% |
| Variance 37 repeat | 37.58 | 3.423 | 4.40 | 12.69% / 2.93% | 9.78% / 8.12% |
| Variance + control 37 | 26.57 | 3.527 | 4.05 | 8.32% / 3.65% | 6.25% / 5.78% |
| Variance + control 32 | 22.12 | 3.483 | 3.88 | 8.83% / 5.72% | 7.12% / 6.60% |

| Method | Observed total error | Total RMS | Estimated SE relative to K₃,₃ |
| --- | ---: | ---: | ---: |
| Mass 37 | 1.79e-07 / 5.28e-07 | 1.74e-07 / 7.28e-07 | 9.06% / 6.66% |
| Variance 37 | 2.25e-07 / 2.5e-07 | 1.74e-07 / 6.95e-07 | 8.80% / 6.24% |
| Variance + control 37 | 1.48e-07 / 3.12e-07 | 1.11e-07 / 4.95e-07 | 5.68% / 4.53% |
| Variance + control 32 | 1.57e-07 / 4.9e-07 | 1.26e-07 / 5.65e-07 | 6.34% / 5.08% |

The exact prefix still has eight modes. The baseline took
(7, 5, 4, 3, 3, 3, 2, 2) from the eight groups at both separations.
At 37 full modes the pilot moved one draw at Δt = 0 and two at Δt = 1.

| Δt | Variance allocation after the prefix | Best possible allocation using every X | Best possible RMS |
| ---: | --- | --- | ---: |
| 0 | 7, 6, 4, 3, 3, 2, 2, 2 | 7, 6, 4, 2, 3, 3, 2, 2 | 9.68% |
| 1 | 8, 5, 4, 4, 2, 2, 2, 2 | 8, 4, 4, 5, 2, 2, 2, 2 | 8.02% |

The last two columns are bounds for the original estimator with these
groups and at least two per group. Only the diagnostic calculation
sees all X. The original allocation was already close to optimal.
Changing the allocation alone made the observed error larger at Δt = 0,
even as RMS fell slightly.

The control changes the variance of what is sampled. At 37 full
modes the fitted β was 2.304 − 0.084i / 6.188 − 1.449i. Applying
that same control to the original mass allocation would give
6.26% / 5.88% RMS, from the population calculation. With the pilot
allocation it gave 6.25% / 5.78%. Most of the improvement comes from
the control. With 32 full contractions the control still beat the
original 37-mode estimator on both observed and RMS error.

The 37-mode pilot runs used the same full columns with and without
the control. Both computed 128 additional 18-mode pilots per separation.
Their timing difference is too large to attribute to the scalar
control calculation. System load varied, and the first variance run
overlapped a rebuild. The original baseline exports were reproduced
byte for byte despite the wide spread in wall times. Combined proposal
and pilot time was 3.88–5.20 s per run. Peak RSS stayed near 3.5 GiB.
These timings do not establish a speedup at fixed work.

The pilot dimension, rankings and shrinkage were explored on these
two separations. The variance check enumerated 68,272 within-group
subsets across three designs and verified unbiasedness and the
variance formula to rounding precision for the fixed choices.
Hold these choices fixed when testing other configurations.

## Multilevel control variates

The 18-mode pilot is inexpensive enough to evaluate on every source
column. A larger local subspace can track the 128-mode conditional
values more closely. Here we use three levels on the same five
complete networks. All 72 other networks stay exact.

| Level | Local dimension | Columns per separation in the matched test |
| --- | ---: | ---: |
| Coarse control A | 18 | 128 |
| Intermediate control B | 32 or 40 | 88 |
| Full contribution X | 128 | 37 |

The counts include the same eight exact columns. For all three levels
the column label ℓ refers to the same localized source mode. Each
level keeps the original spin polynomial, exchange signs and square
orientation. The intermediate calculation repeats the local subspace
selection at its own dimension. Its set of sampled **columns** contains
the full sample. Its retained sink subspace may differ as the selected
source set changes.

Write Y and Z for the unscaled coarse and intermediate approximations.
Use the exact prefix E to set A = αY and B = βZ, with

    α = 0.50 Σ_E X_ℓ conj(Y_ℓ) / Σ_E |Y_ℓ|²
    β = 0.75 Σ_E X_ℓ conj(Z_ℓ) / Σ_E |Z_ℓ|².

A zero denominator sets the corresponding coefficient to zero.
The intermediate slope has less shrinkage because it uses a richer
approximation. Both coefficients are fixed before inspecting random
tail values. The 18-mode proposal and variance rule determine all
allocations. After allocating the full budget, continue that greedy
sequence to the intermediate budget. Shuffle each group once with
the original seed. In a group of N modes, let S contain the first
d indices for X, and T the first m for Z, with S contained in T.

### Paired differences and uncertainty

The group contribution is estimated by

    K̂_h = Σ_{ℓ in h} A_ℓ
          + (N/m) Σ_{ℓ in T} (B_ℓ − A_ℓ)
          + (N/d) Σ_{ℓ in S} (X_ℓ − B_ℓ).

The total is C₇₂ + Σ_E X_ℓ + Σ_h K̂_h. Every expanded sample sum
has expectation equal to its population sum. The two approximate
controls cancel in expectation, regardless of the quality of their
local truncations.

To account for the overlap, condition on T. The mean given T equals
the coarse sum plus N times the mean of X − A in T. The variance of
that conditional mean over T is F(m) S²(X − A), where

    F(j) = N(N − j)/j.

The expected conditional variance is N²(1/d − 1/m) S²(X − B).
Together they give

    Var(K̂_h) = F(m) S²(X − A) + [F(d) − F(m)] S²(X − B).

S² is finite-population variance of a complex quantity with squared
magnitudes and divisor N − 1. Estimate both variances using the same d
full observations, each with divisor d − 1. Sum across groups and take
the square root for the reported SE. Adding the separate variances
of the two differences would miss the covariance between them.

When m = d the formula reduces to the previous control. When m = N
the only sampled residual is X − B. The coarse pilot still sets the
allocations. When d = N the group is summed exactly. These cases are
also used as numerical checks.

### Running the nested estimator

Use the same v3 map, basis files and `--lang-tritium` command. The
following XML reproduces the 37-column test at intermediate dimension
32. The intermediate draw count is the total number at that level,
including the eight columns used in the fit and the 29 other full
columns. Thus 51 additional columns reach only the middle level.

```xml
<Lang>
  <basis_dir>/path/to/basis</basis_dir>
  <seed>24110395</seed>
  <propagated>true</propagated>
  <exact_modes>8</exact_modes>
  <strata>8</strata>
  <pilot_modes>18</pilot_modes>
  <pilot_control>true</pilot_control>
  <intermediate_modes>32</intermediate_modes>
  <intermediate_draws>88</intermediate_draws>
  <draws>37</draws>
</Lang>
```

Omit both intermediate fields for the preceding control. With the
new fields enabled, pilot_control must be true, pilot_modes must be
smaller than intermediate_modes, and intermediate_modes must be
smaller than the full dimension. The intermediate draw count must
lie between draws and the number of modes, inclusive. The XML report
adds the fitted intermediate coefficient, time and unweighted Z
values in group and draw order. The full sample in each group is the
prefix of that order. The SDB retains the usual total correlator.

## Multilevel results at 128 modes

The 40-dimensional intermediate control on 88 columns reduced the
five-network RMS by **20.7% / 23.9%** compared with the previous
37-column control. All 37-column runs used exactly the same full
columns. The combined complex value of the remaining 72 networks was
bitwise unchanged throughout.

This is the 20³ × 256 rest G1g D0 diagonal, configuration 1000,
source 32. Pairs are Δt = 0 / 1. The measured error compares a single
seed with the deterministic projected result. The exact sampling RMS
uses the full finite population on this gauge field. The SE uses
only the selected samples. Times and high-water marks include both
separations. Intermediate time is part of the reported wall time.

| Run | Full columns | Intermediate k × columns | Wall (min) | Peak RSS (GiB) | Observed K₃,₃ error | K₃,₃ RMS |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| Prior control | 37 | — | 26.57 | 3.527 | 8.32% / 3.65% | 6.25% / 5.78% |
| Fresh control | 37 | — | 41.83 | 3.460 | 8.32% / 3.65% | 6.25% / 5.78% |
| Nested | 37 | 32 × 88 | 44.85 | 3.474 | 3.73% / 3.90% | 4.94% / 4.91% |
| Nested | 32 | 32 × 88 | 36.58 | 3.559 | 2.11% / 3.15% | 5.54% / 5.59% |
| All intermediate | 37 | 32 × 128 | 42.15 | 3.530 | 3.73% / 3.82% | 4.77% / 4.79% |
| Larger intermediate | 37 | 40 × 88 | 42.06 | 3.544 | 4.71% / 2.35% | 4.96% / 4.40% |

| Run | Full columns | Intermediate time (s) | Observed total error | Total RMS | Estimated SE relative to K₃,₃ |
| --- | ---: | ---: | ---: | ---: | ---: |
| Fresh control | 37 | — | 1.48e-07 / 3.12e-07 | 1.11e-07 / 4.95e-07 | 5.68% / 4.53% |
| Nested | 37 | 31.35 | 6.62e-08 / 3.33e-07 | 8.77e-08 / 4.2e-07 | 4.62% / 3.73% |
| Nested | 32 | 25.71 | 3.75e-08 / 2.69e-07 | 9.83e-08 / 4.78e-07 | 5.14% / 3.77% |
| All intermediate | 37 | 37.88 | 6.62e-08 / 3.27e-07 | 8.46e-08 / 4.09e-07 | 4.36% / 3.64% |
| Larger intermediate | 37 | 71.88 | 8.36e-08 / 2.01e-07 | 8.8e-08 / 3.76e-07 | 4.19% / 3.24% |

The 88-column runs used intermediate group counts
(15, 15, 12, 9, 10, 7, 7, 5) / (15, 15, 13, 13, 8, 7, 5, 4)
plus the eight exact modes. The full columns were nested inside those
groups. For the 37-column runs, the full tail allocations remained
(7, 6, 4, 3, 3, 2, 2, 2) / (8, 5, 4, 4, 2, 2, 2, 2).

* **Matched full work.** Dimension 32 with 88 intermediate columns
  reduced RMS by 20.9% / 15.1%. The observed error on the second
  slice increased slightly. At dimension 40 both observed errors
  decreased and the second slice had the lowest RMS of the timed runs.
* **Fewer full contractions.** At 32 full columns, RMS was
  11.4% / 3.4% below the earlier 37-column control. The measured
  wall time was 12.5% lower than the fresh 37-column control.
* **Cost of sampling the middle level.** At dimension 32, evaluating
  all 128 intermediate columns gave 4.77% / 4.79% RMS. The middle
  step cost 37.88 seconds compared with 31.35 seconds for 88 columns
  in the matched test. With every intermediate value available, this
  is a control using B alone in the tail estimate. The coarse pilot
  is still used to allocate the full columns.
* **Shrinkage.** Changing the intermediate slope also matters.
  With its factor held at 0.50, the population calculation at
  dimension 32 and 88 columns gives 6.00% / 5.37% RMS. Using 0.75
  gives 4.94% / 4.91%. Changing only the old 18-mode slope to 0.75
  would give 5.41% / 5.94%. These comparisons use the same 37-column
  design and require no additional random draws.

The fresh control reproduced the prior export byte for byte. Its
timing changed from 26.57 to 41.83 minutes. Load varied across the
serial runs, so the measured times alone cannot establish a speedup
at fixed work. Memory stayed between 3.46 and 3.56 GiB in this set.
Settings were explored on the same two separations. The next check
should freeze the budgets and slopes on other gauge configurations.
The errors quantify stochastic sampling at fixed gauge field.

## Optimizing the intermediate dimension and full columns

**52 × 128 with 32 full columns** was the lowest variable GEMM work
in the tested grid that met the strongest previous 37-column RMS at
each separation. Its wall time was effectively tied with **40 × 128
and 37 full columns**. The simpler 40-mode choice is a useful control
for tests on other gauge fields. The 56-mode choice gave lower RMS at
32 full columns, at higher intermediate cost.

The 20³ × 256 data, configuration 1000, source 32, 128 modes and
projected G1g rest diagonal are unchanged. Each pair is Δt = 0 / 1
at storage times 208 / 209. Each wall time and process peak covers
both separations. The intermediate time is included. RMS is the exact
sampling RMS relative to the five fully connected networks at fixed
gauge field. Observed error uses the one common random stream with
seed 24110395 + Δt. Both refer to the deterministic projected reference.
The 128-mode comparison uses the previously enumerated population.
Conventional Wick checks for tritium extend through 24 modes.

| Intermediate k × M | Full D | Wall (min) | Peak RSS (GiB) | Intermediate (s) | Five-network RMS (%) | Observed five-network error (%) |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| Previous 18-mode control only | 37 | 26.57 | 3.527 | — | 6.254 / 5.783 | 8.316 / 3.647 |
| Previous 32 × 88 | 37 | 44.85 | 3.474 | 31.35 | 4.944 / 4.909 | 3.732 / 3.896 |
| Previous 32 × 128 | 37 | 42.15 | 3.530 | 37.88 | 4.769 / 4.786 | 3.731 / 3.819 |
| Previous 40 × 88 | 37 | 42.06 | 3.544 | 71.88 | 4.959 / 4.398 | 4.712 / 2.352 |
| 40 × 88, repeat adjacent to 52 | 37 | 16.07 | 3.566 | 32.03 | 4.959 / 4.398 | 4.712 / 2.352 |
| 40 × 128 | 37 | 15.67 | 3.528 | 46.36 | 4.759 / 4.197 | 5.504 / 1.860 |
| 40 × 128 | 32 | 25.36 | 3.493 | 50.26 | 5.408 / 4.781 | 3.608 / 2.235 |
| 40 × 128 | 28 | 13.36 | 3.618 | 47.38 | 6.174 / 5.603 | 4.397 / 3.287 |
| 52 × 128 | 32 | 15.65 | 3.513 | 143.79 | 4.769 / 4.113 | 2.750 / 3.524 |
| 56 × 128 | 32 | 16.96 | 3.579 | 191.37 | 4.741 / 3.949 | 3.021 / 3.304 |

The other 72 networks were bitwise unchanged in every run. The table
below includes them in the denominator. Small totals reflect the weight
of the five networks at these early times.

| Intermediate, full | Observed relative error of full correlator | Relative sampling RMS of full correlator |
| --- | ---: | ---: |
| 40 × 88, 37 | 8.36e−8 / 2.01e−7 | 8.80e−8 / 3.76e−7 |
| 40 × 128, 37 | 9.76e−8 / 1.59e−7 | 8.44e−8 / 3.59e−7 |
| 40 × 128, 32 | 6.40e−8 / 1.91e−7 | 9.59e−8 / 4.09e−7 |
| 40 × 128, 28 | 7.80e−8 / 2.81e−7 | 1.10e−7 / 4.79e−7 |
| 52 × 128, 32 | 4.88e−8 / 3.01e−7 | 8.46e−8 / 3.52e−7 |
| 56 × 128, 32 | 5.36e−8 / 2.83e−7 | 8.41e−8 / 3.38e−7 |

### What the budget buys

* At D = 37, taking all 128 intermediate columns at k = 40 lowers
  RMS by 4.0% / 4.6% relative to 40 × 88. At D = 28 it still beats
  the earlier single 18-mode control at D = 37, with looser precision
  than the multilevel baseline.
* The target uses the smaller RMS at each separation from the three
  prior multilevel designs. The two limits are 4.769242% from 32 × 128
  and 4.397818% from 40 × 88. For 52 × 128 and D = 32 the first RMS is
  4.768840%, only 0.000402 percentage points below the limit. Relative
  to 40 × 88 its RMS drops by 3.8% / 6.5%. D = 31 fails the combined
  target at every dimension tested.
* D = 32 saves five full columns and one tile. Evaluating 128 larger
  intermediate contractions spends much of that saving. The 52-mode
  choice reduces the variable GEMM work by 7.9% versus 40 × 88, D = 37.
  Its measured time was 2.6% lower than the adjacent repeat. The same
  baseline also ran in 21.13 and 42.06 minutes and produced identical
  exported complex samples. Load rose during the 40 × 128, D = 32 run.
  The timings cannot resolve small speed differences. A single unusually
  favorable observed error is likewise a poor selection rule.

### Replaying the search

The offline grid covers k = 24 through 56 in steps of four, D = 24
through 40 and all integer M from D through 128. This gives 14,841
designs. All budgets include eight exact columns. The allocation, eight
strata, 18-mode pilot, slopes 0.50 and 0.75 times the respective
exact-prefix fits and nested ordering are held fixed. When M = 128,
the intermediate population is complete and the residual variance
depends only on the intermediate fit. The 18-mode control still
determines the allocation together with the propagated mass.

For each D, the optimizer minimizes the largest ratio of RMS to the
requested limit across the separations. With the D0 work option, it
also finds the least variable GEMM work satisfying all limits. For
the 171-word plan this work is C(128,D) + M C(k,1), with

    C(n,d) = 7 (d + ceil(d/8)) n⁵ + (41 d + 100) n⁴ + 171 d n³.

The invariant 18-mode pilot, 72 other networks, data movement and
setup are excluded. Each intermediate column has its own local
subspace, so each pays the one-column setup. These counts apply to
this spin plan only.

Use the archive's population.json and pilot files with the following
command from the extracted directory. RMS limits are fractions.

```sh
python3 -B optimize_tritium_budget.py . \
  --dimensions 24 28 32 36 40 44 48 52 56 --max-full 40 \
  --limits 0.04769242 0.04397818 --d0-work --csv trial.csv
```

The archive's sweep.py uses unrounded limits. A separate calculation
using pair covariances and dynamic programming for allocation agreed
on all designs to 6.7e−16 relative. Every sampled full and intermediate
contribution was checked against the stored population. The sampler
only sees the selected full columns. The offline search uses the
complete population for calibration. Freeze candidate settings before
testing independent configurations and longer separations.

To run the 52-mode candidate set draws to 32, intermediate_modes to 52
and intermediate_draws to 128 in the Lang XML above. All other entries
stay fixed. For the 40-mode census use 37, 40 and 128 respectively.
