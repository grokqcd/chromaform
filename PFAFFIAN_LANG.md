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
