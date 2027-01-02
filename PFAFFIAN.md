# Evaluate Wick Graph as Pfaffian

Start with the [map construction walkthrough](src/redstar-devel-pfaffian/docs/corr_pfaffian.md).
It follows a nucleon term and a ππN term through the compiler and explains how
to read the indices and signs. The [recovered archives and Git bundles](references/pfaffian/README.md)
are here alongside the three working source trees.

## What the method does

A correlator is a weighted sum over allowed quark pairings. The Pfaffian
encodes their exchange signs. For these quark–antiquark contractions it
reduces to a signed determinant at fixed indices. The expensive part is
summing over all the spin and distillation indices for many operators.

1. **Compile the operators once.** The v3 map records the weighted fields
   at each endpoint. Match original flavors before binding u and d to a
   common light propagator. The map can be reused across configurations.
2. **Collect terms before doing matrix arithmetic.** Contract local pairs,
   keep open chains and use a recurrence to group the remaining pairings
   into products of traces. Factor exact coefficient relations across keys.
3. **Share the expensive products.** Use each source projection across sink
   times and each common matrix path across correlators. Prefer fewer
   cubic products, use quadratic trace closures and reuse temporary
   storage after the final consumer.
4. **Ask which spin blocks can reach a trace.** Propagate demand backwards
   through the shared paths. Keep the union of all requests. Each surviving
   distillation block stays dense.

The practical tradeoff is between sharing and specialization. In the
[backward spin test](src/redstar-devel-pfaffian/docs/pfaffian_antisymmetric.md#backward-spin-demand),
the 8 × 8 h₁ submatrix needed only 448 of 896 supported cubic spin terms.
The full 47 × 47 h₁ matrix needed every term. Both three-pion a₁ matrices
also retained all supported blocks and reproduced the previous spin
databases byte for byte on 20³. Use `--backward-spin-mesons` to check a
new fixed-source two-point basis.

[Run notes](build/pfaffian/backward-spin/README.md) ·
[Numerical checks](build/pfaffian/backward-spin/results.json) ·
[Source patches and results](build/pfaffian/backward-spin-results.tar.gz)

## Moving to spectroscopy volumes

The [860 moving-basis study](PFAFFIAN_PRODUCTION.md#moving-nucleons-and-off-diagonal-correlators-on-860)
covers both orientations and both diagonals of NN and Nππ at zero total
momentum. The [D0 option and portable inputs](src/redstar-devel-pfaffian/docs/pfaffian_baryons.md#sharing-d0-contractions-across-moving-operators)
gave a 10 min 53 s NN run at 14.19 GiB and a 3 h 51 min 41 s Nππ run
at 30.49 GiB. The 16-mode comparisons to Wick agreed within 1.29 × 10⁻¹⁴
over all sixteen complex samples.

[Run notes](build/pfaffian/moving-860/README.md) ·
[Matrices](build/pfaffian/moving-860/matrices.csv) ·
[Comparisons](build/pfaffian/moving-860/comparisons.csv) ·
[Replay archive](build/pfaffian/moving-860-results.tar.gz)

The [streaming driver](src/redstar-devel-pfaffian/docs/pfaffian_baryons.md#streaming-records-and-meson-paths)
reproduced both 384-mode bounded databases byte for byte. Peak RSS
fell from 7.87 to 4.09 GiB for NN and from 6.67 to 3.57 GiB for Nππ
in the fresh runs. See the [measurements and 640-mode workspace estimates](PFAFFIAN_PRODUCTION.md#streaming-measurements-on-860)
for the timing spread and the limits of this test.

[Run notes](build/pfaffian/stream-860/README.md) ·
[Comparisons](build/pfaffian/stream-860/validation/comparisons.csv) ·
[Replay archive](build/pfaffian/stream-860-results.tar.gz)

The earlier [bounded recurrence](src/redstar-devel-pfaffian/docs/pfaffian_baryons.md#memory-bounded-baryon-contractions)
reduced peak RSS to 8.13 GiB for NN and 9.29 GiB for Nππ at 384 modes.
The [complete comparison](PFAFFIAN_PRODUCTION.md#measured-bounded-contractions-on-860)
includes time and memory for three ordinary runs, the numerical checks
and the scope of the workspace limit.

[Run notes](build/pfaffian/bounded-860/README.md) ·
[Comparisons](build/pfaffian/bounded-860/validation/comparisons.csv) ·
[Replay archive](build/pfaffian/bounded-860-results.tar.gz)

The [860 measurements and 865 estimates](PFAFFIAN_PRODUCTION.md)
cover one deuteron-channel NN and one Nππ rest diagonal on configuration
1000a. In the original 384-mode runs the two samples took 4.62 and 26.57 minutes with
peaks of 15.51 and 15.25 GiB. The note separates measured contractions
from the 640-mode work and memory projections for 865.

[860 run notes](build/pfaffian/production-860/README.md) ·
[Timings and correlators](build/pfaffian/production-860/measurements.csv) ·
[860 replay archive](build/pfaffian/production-860-results.tar.gz) ·
[Tritium work counts](build/pfaffian/tritium-budget/tri-review/README.md)

## Sampling the five complete tritium networks

The [budget study](PFAFFIAN_LANG.md#optimizing-the-intermediate-dimension-and-full-columns)
found a 52 × 128 intermediate with 32 full columns that met the strongest
earlier 37-column RMS at both times on 20³. The new run and the 40 × 128
control at 37 full columns both took about 15.7 minutes. The
[offline optimizer](src/redstar-devel-pfaffian/docs/optimize_tritium_budget.py)
replays the grid without running contractions.

[Budget run notes](build/pfaffian/tritium-budget/README.md) ·
[Measurements](build/pfaffian/tritium-budget/measurements.csv) ·
[Grid](build/pfaffian/tritium-budget/sweep.csv) ·
[Replay archive](build/pfaffian/tritium-budget-results.tar.gz)

The [multilevel estimator](PFAFFIAN_LANG.md#multilevel-control-variates)
adds an intermediate approximation on 88 columns between the
18-mode pilot and the 37 full 128-mode contractions. At intermediate
dimension 40, the RMS on the five networks fell from 6.25% / 5.78%
to 4.96% / 4.40% at Δt = 0 / 1. Wall time was 42.06 min at 3.54 GiB
versus 41.83 min at 3.46 GiB for the fresh control. The
[128-mode results](PFAFFIAN_LANG.md#multilevel-results-at-128-modes)
also compare a smaller 32-column full sample and a complete
intermediate sum. The remaining 72 networks are unchanged.

[Multilevel run notes](build/pfaffian/multilevel-tritium/README.md) ·
[Measurements](build/pfaffian/multilevel-tritium/measurements.csv) ·
[Independent audit](build/pfaffian/multilevel-tritium/verify/README.md) ·
[Replay archive](build/pfaffian/multilevel-tritium-results.tar.gz)

The [within-group variance pilot](PFAFFIAN_LANG.md#estimating-the-within-group-variance)
uses a small 18-mode calculation at each source column. At 37 full
columns, reallocating draws reduced the five-network RMS from
9.81% / 8.51% to 9.78% / 8.12% at Δt = 0 / 1. Reusing the pilot
as a control variate reduced it to **6.25% / 5.78%**. The other 72
networks stayed exact. [Timings and errors](PFAFFIAN_LANG.md#comparison-with-37-stratified-modes)
include the earlier 37-mode results and the new same-build baseline.

[Variance run notes](build/pfaffian/variance-tritium/README.md) ·
[Measurements](build/pfaffian/variance-tritium/measurements.csv) ·
[Independent audit](build/pfaffian/variance-tritium/verify/README.md) ·
[Replay archive](build/pfaffian/variance-tritium-results.tar.gz)

The [stratified run](PFAFFIAN_LANG.md#stratified-sampling-without-replacement)
evaluates the eight largest propagated weights exactly and samples
eight groups of 15 remaining modes without replacement. On the
20³ configuration at 128 modes, the previous 48 propagated draws
visited 37 distinct modes. At that same work, stratification reduced
the RMS error on the five networks from 12.81% / 10.20% to
9.81% / 8.51% at Δt = 0 / 1. Repeat times were 925.26 s / 3.48 GiB
for propagated 48 and 926.17 s / 3.55 GiB for stratified 37.
The [comparison](PFAFFIAN_LANG.md#comparison-with-48-propagated-draws)
includes the first timings, observed errors and three other budgets.

[Stratified run notes](build/pfaffian/stratified-tritium/README.md) ·
[Measurements](build/pfaffian/stratified-tritium/measurements.csv) ·
[Variance checks](build/pfaffian/stratified-tritium/review/README.md) ·
[Replay archive](build/pfaffian/stratified-tritium-results.tar.gz)

The [Lang study](PFAFFIAN_LANG.md)
keeps 72 contractions exact and samples one localized source mode
in the five complete networks. Direct sampling of two baryon triples
had large noise. The conditional version sums the remaining modes
and all spins. The propagated proposal used 48 draws in 913.71 s / 3.51 GiB,
compared with 2,645.14 s / 4.03 GiB for a repeat of the full D0 calculation.
On configuration 1000 the population RMS errors at Δt = 0 and 1 were
12.8% / 10.2% on the complete contribution and 2.27e-07 / 8.72e-07
on the total. The propagated proposal was explored on these data.

[Run notes](build/pfaffian/lang-tritium/README.md) ·
[Timings](build/pfaffian/lang-tritium/measurements.csv) ·
[Numerical checks](build/pfaffian/lang-tritium/results.json) ·
[Verified bundle](build/pfaffian/lang-tritium-results.tar.gz)

## Three nucleons and slot permutations

[Three nucleons and the algebra of slot permutations](PFAFFIAN_TRITIUM.md)
derives the permutation signs and the 77 representative contractions.
The supplied rest G1g diagonal has 2I_z = +1. At 24 modes on 20³,
`--slot-baryons` took 3.36 s / 354.4 MiB against 205.64 s / 5.65 GiB for
ordinary Wick, a 61.1× wall-time ratio. The maximum
relative difference over Δt = 0, 1 was 8.22e-15.

At 128 modes the same ordinary Wick schedule would need at least 72 GiB
of rank-four temporaries. A separate D0 experiment uses alternating
mode tensors only in the five fully connected networks. This reduced
135 leading products to seven. The input defect was 2.31e-14. With the
same square kernel the v3 map took 1,659.55 s / 3.23 GiB and the reversed
v4 graph map took 1,662.99 s / 3.25 GiB. They agreed to
2.71e-14 relative difference overall and
4.74e-15 on the complete networks. The installed Redstar build
took 2,229.98 s / 4.22 GiB using a different Accelerate entry point.
Both use the same projected numerical kernels, so the 128-mode comparison
tests the map algebra. Ordinary Wick measurements extend through 24 modes.

[Run notes](build/pfaffian/tritium/README.md) ·
[Timings](build/pfaffian/tritium/measurements.csv) ·
[Values and checks](build/pfaffian/tritium/results.json) ·
[Source patches and results](build/pfaffian/tritium-results.tar.gz)

## Two nucleons and Nππ

Use [`--recur-baryons`](src/redstar-devel-pfaffian/docs/pfaffian_baryons.md)
to reuse two quark lines and leave one leg open for meson paths or
exchange. The complete Kanoni deuteron and Roper matrices passed Wick
at 72 and 1,008 complex values respectively. The [exchange split](build/pfaffian/baryons/nn-exchange/README.md)
shows that omitting the 32 exchange diagrams changes the D0 NN diagonal
by 5.15% and 8.34% at the two separations.

At 20³ and 128 modes each test covers one D0 rest diagonal at Δt = 0, 1.
The numbers are single-run process times and peak resident memory.

| Input | Baryon recurrence | Wick | Max relative difference |
| --- | ---: | ---: | ---: |
| NN | 6.26 s / 680.4 MiB | 28.98 s / 7.05 GiB | 4.36e-14 |
| Nππ | 31.48 s / 903.4 MiB | 906.29 s / 19.36 GiB | 1.86e-14 |

NN uses the lower-memory Wick metanode schedule. The Nππ reference
sums seven sequential numerical runs, including repeated input and
output. Its peak is the largest individual RSS. This split preserved
every weighted diagram. The common light label reduced the Nππ
polynomial from 1,836 to 364 products. The [slot symmetry check](build/pfaffian/baryons/cases/README.md)
uses stricter assumptions and remains a diagnostic.

[Run notes](build/pfaffian/baryons/README.md) ·
[Timings](build/pfaffian/baryons/measurements.csv) ·
[Values and checks](build/pfaffian/baryons/results.json) ·
[Source patches and results](build/pfaffian/baryon-results.tar.gz)

## Four pions at each end

The [four-pion walkthrough](src/redstar-devel-pfaffian/docs/pfaffian_four_pion.md)
covers the 576 charged wirings, five all-rest trace products and the
shared paths for eight-cycles. The v3 map format and Chroma task are
unchanged. The Redstar CPU extension handles eight pure meson vertices
in total and up to four per point.

At 128 modes on 20³ × 256 the optimized recurrence matched Wick on
all 176 complex values in each of three rounds. For the charged 3 × 3
matrix the median times were 260.80 s for Wick, 432.36 s for plain
recurrence and 284.10 s for the optimized version. Their largest RSS
peaks were 5,015.6, 4,541.4 and 1,389.8 MiB respectively. For the
all-rest I = 2 and I = 0 controls the optimized version also improved
on Wick's time. Backward spin propagation retained every supported
spin product in these cases.

[Run notes](build/pfaffian/four-pion/README.md) ·
[Measurements](build/pfaffian/four-pion/measurements.csv) ·
[Validation](build/pfaffian/four-pion/results.json) ·
[Patches and results](build/pfaffian/four-pion-results.tar.gz)

## Exact four-cycles and spin blocks for three pions

The [worked example and timing study](src/redstar-devel-pfaffian/docs/pfaffian_antisymmetric.md#exact-projected-four-cycles)
uses the 20³ × 256 source-32 maps and all 128 eigenvectors. For
`redstar_pfaffian_npt`, select `--exact-four-mesons` to factor projected
coefficients across correlators, or `--exact-four-spin-mesons` to add
dense panel products for the active pion spin blocks.

Each entry gives median seconds / largest peak RSS in MiB over three
trials on 16 separations. Cross-time was remeasured in this series.

| Channel | Cross-time | Exact four-cycles | Exact plus spin |
| --- | ---: | ---: | ---: |
| 000_T1pM | 542.67 / 2,448.3 | 500.37 / 2,444.8 | 463.48 / 2,448.1 |
| 001_A2M | 252.71 / 1,365.1 | 250.53 / 1,365.4 | 218.13 / 1,368.5 |

All 656 complex values passed the relative-only Wick check at 10⁻⁹.
At rest, 208 blocks lose 376 projected products and two fewer pairs are
rebuilt per slice. No moving block loses rank. The combined mode reduced
median time by 14.6% and 13.7%, respectively, at unchanged matrix bounds.

See the [study notes](build/pfaffian/exact-four/README.md),
[rank certificate](build/pfaffian/exact-four/ranks/certificate.json),
[measurement table](build/pfaffian/exact-four/measurements.csv),
[numerical checks](build/pfaffian/exact-four/results.json)
and [source patches and results](build/pfaffian/exact-four-results.tar.gz).

## Sharing cross-time products for three pions

The [cross-time evaluator](src/redstar-devel-pfaffian/docs/pfaffian_antisymmetric.md#sharing-cross-time-products)
uses `redstar_pfaffian_npt --cross-time-mesons` with the original v3
maps. It chooses where to cut projected four-cycles, shares ordinary
pairs with six-cycles, and rebuilds selected pairs when keeping them
would exceed the streaming slot budget.

The baseline is [Redstar 1c329bb](https://github.com/JeffersonLab/redstar/commit/1c329bb07d3c6c30c646b1c60dacc52be626a94e)
and [DataLib 3b0445c](https://github.com/JeffersonLab/datalib/commit/3b0445c9bf2d87db1cc6e897b7bc361761bb804c).
The fresh comparison covers configuration 1000 on the archived
20³ × 256 lattice at 128 modes, source 32 and separations 0–15.
Each cell gives wall seconds and peak resident MiB. Wick ran once
and the Pfaffian entries are medians of three processes each.

| Channel | Wick | Streaming | Cross-time | Path products per slice |
| --- | ---: | ---: | ---: | ---: |
| 000_T1pM | 1,024.97 / 9,901.3 | 769.36 / 2,438.0 | 517.46 / 2,441.0 | 10,010 → 5,571 |
| 001_A2M | 301.32 / 4,705.1 | 355.86 / 1,363.8 | 242.82 / 1,365.0 | 5,107 → 3,133 |

The new schedule saved 32.7% and 31.8% in median time relative to
streaming. The largest RSS observed in three trials rose from 2,438.8
to 2,449.2 MiB at rest and from 1,363.8 to 1,366.0 MiB moving. All
656 values agreed with Wick to a maximum relative error of 6.61 × 10⁻¹³.
The three outputs within each method and channel were byte-identical.

See the [run notes](build/pfaffian/cross-time/README.md),
[process measurements](build/pfaffian/cross-time/measurements.csv),
[checks by separation](build/pfaffian/cross-time/results.json)
and [results and source patches](build/pfaffian/cross-time-results.tar.gz).

## Fixed-source streaming for three pions

The [streaming evaluator](src/redstar-devel-pfaffian/docs/pfaffian_antisymmetric.md#streaming-a-fixed-source)
uses `redstar_pfaffian_npt --stream-mesons` on the source-32 v3 maps.
Configuration 1000 uses the supplied 20³ × 256 data, 128 modes and
separations 0–15. Each entry gives elapsed seconds and peak RSS in MiB
for the full matrix. Wick was run again. The two earlier Pfaffian
measurements and the streaming results are medians of three processes.

| Channel | Wick | Recurrence | Antisymmetric | Streaming |
| --- | ---: | ---: | ---: | ---: |
| 000_T1pM | 994.29 / 9,575.5 | 1,337.13 / 4,539.7 | 1,284.11 / 4,520.8 | 756.63 / 2,437.8 |
| 001_A2M | 295.82 / 4,704.8 | 515.54 / 3,749.3 | 494.76 / 3,235.7 | 351.83 / 1,363.8 |

The source projections are built once and reused across the window.
The new code shares local pair and triple products, closes traces in
short strips, reuses path buffers for sink projections and releases
stale inputs. It rebinds every source-to-sink line on each sample.
All 656 values passed against fresh Wick outputs, with maximum
relative error 6.66 × 10⁻¹³. The streaming databases were identical
across the three trials in each channel. Streaming was faster at
rest and Wick was faster moving. Streaming had the lowest peak RSS
in both cases.

The [trace-only control](build/pfaffian/source-reuse/trace-control/summary.json)
used the earlier antisymmetric schedule and the new final trace loop.
It took 805.24 s and 4,520.5 MiB at rest and 364.79 s and 3,235.8 MiB
moving. Most of the speedup came from the trace loop. The remaining
changes saved another 48.61 s and 12.95 s and accounted for nearly
all of the drop in peak memory.

The [run notes](build/pfaffian/source-reuse/README.md) link to the
[per-process measurements](build/pfaffian/source-reuse/measurements.csv),
[keyed checks by separation](build/pfaffian/source-reuse/results.json)
and [Kanoni control](build/pfaffian/source-reuse/kanoni-final/summary.json).
The [compact archive](build/pfaffian/source-reuse-results.tar.gz) contains
the numerical summaries, input checksums, reports and two source patches.

## Antisymmetric three-pair test

The [derivation and benchmark commands](src/redstar-devel-pfaffian/docs/pfaffian_antisymmetric.md)
cover `redstar_pfaffian_npt --antisymmetric-mesons` on the same v3 map
as `--recur-mesons`. Only the three-open-pair sector uses the new source
tensor. The [Kanoni control](build/pfaffian/antisym/kanoni/summary.json)
passed all 656 samples. A [control with the original trace cuts](build/pfaffian/antisym/unscheduled/kanoni/summary.json)
showed that source antisymmetrization alone left the matrix path counts unchanged.

### Source 32 with the supplied 20³ data

The measured revisions are [Redstar 52da151](https://github.com/JeffersonLab/redstar/tree/52da15133ecb263cbce1e2bd5df37aa78c2340a2)
and [DataLib 468a65c](https://github.com/JeffersonLab/datalib/tree/468a65c13c387fa881a3b2ca35cd4dcc8a7bfd63).
The [source-32 guide](https://github.com/JeffersonLab/redstar/blob/52da15133ecb263cbce1e2bd5df37aa78c2340a2/docs/pfaffian_antisymmetric.md)
includes all three sample windows.

Use these results for the 128-vector comparison on configuration 1000.
The [archived eigensystem and light perambulators](build/pfaffian/antisym/L20-t32/input.sha256)
in `download/prop_tests` supply the numerical basis. The map stores
source 32 and the numerical XML stores origin 176. The 16 separations
therefore use physical slices 208–223. The three-pion submatrices use
only the light mass `U-0.0840`. No new inversion was needed.

All 656 values passed against Wick. Each cell gives elapsed seconds
and peak RSS in MiB. Wick ran once. The Pfaffian columns are medians
of three separate processes. The changes are relative to the recurrence.

| Three-pion block | Wick | Recurrence | Antisymmetric | Time change | RSS change |
| --- | ---: | ---: | ---: | ---: | ---: |
| 000_T1pM | 1,000.86 / 9,573.8 | 1,337.13 / 4,539.7 | 1,284.11 / 4,520.8 | −4.0% | −0.4% |
| 001_A2M | 296.82 / 4,706.0 | 515.54 / 3,749.3 | 494.76 / 3,235.7 | −4.0% | −13.7% |

Wick was fastest in this earlier comparison. The antisymmetric method used
52.8% less peak RSS than Wick at rest and 31.2% less moving.
See the [16-sample measurements](build/pfaffian/antisym/L20-t32/combined-16.json),
[two-sample comparison](build/pfaffian/antisym/L20-t32/combined-2.json),
[equal-time control](build/pfaffian/antisym/L20-t32/combined-1.json) and
[per-separation checks](build/pfaffian/antisym/L20-t32/cross-check.json).
The [raw timings](build/pfaffian/antisym/L20-t32/measurements.csv) cover
all 42 numerical processes. The [compact run archive](build/pfaffian/antisym/L20-t32-results.tar.gz)
contains the summaries, benchmark inputs, checks and numerical outputs.
The [Redstar](build/pfaffian/antisym/redstar-source32.tar.gz) and
[DataLib](build/pfaffian/antisym/datalib-antisym.tar.gz) source archives
have [checksums](build/pfaffian/antisym/source32.sha256).
The [run notes](build/pfaffian/antisym/L20-t32/README.md) describe the
data checks, including the [source Fourier test](build/pfaffian/antisym/L20-t32/basis-check/README.md)
and the [overlap of the two perambulator files](build/pfaffian/antisym/L20-t32/overlap/result.log).
The archived diagonal blocks exceeded the old 10⁻⁹ γ₅-hermiticity threshold.
They were used unchanged for all three methods.

### Earlier source-zero test with MetalClover

For the earlier test I used the **20³ × 256** SciDAC gauge field at
configuration 1000, with 128 spatial eigenvectors on each of t = 0…15.
Chroma converged all 2,048 eigenpairs, then built 372 meson records.
The [run folder](build/pfaffian/antisym/L20) holds the
[eigenvector](build/pfaffian/antisym/L20/eigs.ini.xml),
[meson](build/pfaffian/antisym/L20/mesons.ini.xml) and
[light source-zero](build/pfaffian/antisym/L20/props/prop.n128.light.t00.ini.xml)
inputs, the generated data and the [measurement driver](build/pfaffian/antisym/L20/bench.sh).
The [source-zero solve](build/pfaffian/antisym/L20/props/prop.n128.light.t00.timing.json)
took 11,380 seconds for 512 right-hand sides. The largest FP64
relative residual was 2.70 × 10⁻¹⁴. The equal-time γ₅-hermiticity
check gave 1.18 × 10⁻¹⁴.

The [two-time comparison](build/pfaffian/antisym/L20/results-2/summary.json)
and [two repeats](build/pfaffian/antisym/L20/two-repeats/summary.json)
cover t = 0 and 1. The [combined measurements](build/pfaffian/antisym/L20/two.json)
give median wall seconds and median peak RSS in MiB for each Pfaffian
method. Wick ran once. Both methods passed all 82 values.

| Three-pion block | Wick | Recurrence | Antisymmetric | Time change | RSS change |
| --- | ---: | ---: | ---: | ---: | ---: |
| 000_T1pM | 212.80 / 10,148.6 | 170.75 / 2,749.7 | 165.78 / 2,730.5 | −2.9% | −0.7% |
| 001_A2M | 60.65 / 6,160.2 | 65.03 / 2,068.7 | 62.73 / 1,442.7 | −3.5% | −30.3% |

The [first comparison](build/pfaffian/antisym/L20/results-1b/summary.json)
and [two repeats](build/pfaffian/antisym/L20/equal-repeats/summary.json)
use the same source and sink time zero. See [combined statistics](build/pfaffian/antisym/L20/equal.json)
for individual wall times, peak RSS in MiB and errors by channel.
Those earlier trials ran under memory pressure. Only compare methods
within the same window.
The data preparation and graph compilation times are excluded.

#### Local solver checkpoint

The [interruption checkpoint](build/pfaffian/antisym/L20/checkpoint-t06.json)
records checksums and residuals for the seven completed perambulator
sources at t = 0…6. All 3,584 right-hand sides passed, with maximum
relative residual 2.88 × 10⁻¹⁴. All seven diagonal blocks passed the
γ₅-hermiticity check. This separate run covered t = 0 and 1 for
the correlator comparisons. It stopped after 88 right-hand sides
at t = 7, before writing the first spin block. The supplied source-32
data supersede this local solve for the full measurement. The two
eigenvector bases are kept separate.

## Three-pion cycle recurrence

The measured source pair is [Redstar 7bb0c12](https://github.com/JeffersonLab/redstar/tree/7bb0c122213acc64a0d4f6f4cce676ee18a2d92e)
and [DataLib 3eff4a4](https://github.com/JeffersonLab/datalib/tree/3eff4a488f2da0d1e4ed047d3840c4adda06e507).
The [guide on GitHub](https://github.com/JeffersonLab/redstar/blob/7bb0c122213acc64a0d4f6f4cce676ee18a2d92e/docs/pfaffian_cycle_covers.md)
includes commands to recreate the comparison. The build archives and
numerical databases linked below are local to this workspace.

Run `redstar_pfaffian_npt --recur-mesons input.xml report.xml` on the same
v3 maps used below. The [derivation and reproduction guide](src/redstar-devel-pfaffian/docs/pfaffian_cycle_covers.md)
explains how the cycle through one chosen slot leaves a reusable set of
residual contractions. A signed matrix sum can absorb a two-step chain
when the spectator and the entire table of original flavor weights agree
up to an overall sign.

These are the complete 3π × 3π blocks from Redstar's a1 examples on one
Kanoni 4³ × 16 configuration, ten vectors and 16 time samples. Each cell
gives seconds / peak process RSS in MiB.

| Channel | Wick | Factored endpoints | Recurrence | Largest difference from Wick |
| --- | ---: | ---: | ---: | ---: |
| [000_T1pM](build/pfaffian/recurrence/cycle-results/000_T1pM/recur-vs-wick.json) | 329.005 / 2,840.2 | 8.408 / 119.5 | 6.939 / 90.6 | 1.85 × 10⁻¹³ |
| [001_A2M](build/pfaffian/recurrence/cycle-results/001_A2M/recur-vs-wick.json) | 40.733 / 891.3 | 3.221 / 78.5 | 2.516 / 60.4 | 5.68 × 10⁻¹³ |

The two Pfaffian columns use alternating single-thread runs, one warmup
and three measured runs per mode. Times are medians, RSS values are
maxima. Each Wick reference was generated once during development, with
some compilation running concurrently. All 656 values passed, as did
the [h₁ and ρ controls](build/pfaffian/recurrence/control.log).

The [local archive](build/pfaffian/recurrence/cycle-results.tar.gz) contains
maps, numerical databases, comparison reports, schedules and
[raw measurements](build/pfaffian/recurrence/cycle-results/measurements.csv).
Use the matching [Redstar](build/pfaffian/recurrence/redstar-cycle-covers.tar.gz)
and [DataLib](build/pfaffian/recurrence/datalib-cycle-covers.tar.gz) source
distributions with the [archive checksums](build/pfaffian/recurrence/SHA256SUMS).
The [Redstar checks](build/pfaffian/recurrence/redstar-check.log),
[DataLib probe](build/pfaffian/recurrence/datalib-check.log) and
[exact cycle tests](build/pfaffian/recurrence/cycle-test.log) passed.

## Numerical endpoint contractions

Use `redstar_pfaffian_npt --factor-endpoints input.xml report.xml` with
a v3 pure meson map. Redstar forms the weighted local loops and open
matrices once per endpoint time. For ρ–current–ρ it also reuses the
fixed part of a connected trace across insertion times. The
[walkthrough and benchmark](src/redstar-devel-pfaffian/docs/pfaffian_numerical_endpoints.md)
describes the signs, the terms with several open pairs and the memory
occupied by live matrices.

These runs retained the ensemble projections on one 4³ × 16 Kanoni
configuration with ten vectors and seven samples. Each cell gives the
median wall time in seconds and the largest process RSS in MiB over
three measured runs. The timings exclude map construction and validation.

| Case | Threads | Wick | Shared traces | Factored endpoints |
| --- | ---: | ---: | ---: | ---: |
| h₁ | 1 | 2.067 / 164.8 | 0.740 / 122.5 | 0.434 / 120.7 |
| ρ–current–ρ | 1 | 5.572 / 267.3 | 0.957 / 57.3 | 0.182 / 50.2 |
| h₁ | 4 | 5.996 / 166.3 | 0.918 / 122.4 | 0.529 / 120.6 |
| ρ–current–ρ | 4 | 14.977 / 275.5 | 1.353 / 57.5 | 0.254 / 50.2 |

The maximum absolute difference from Wick was
[3.18 × 10⁻¹² for h₁](build/pfaffian/factored/endpoint-results/threads-1/h1/factor-comparison.json)
and [3.06 × 10⁻¹⁶ for ρ–current–ρ](build/pfaffian/factored/endpoint-results/threads-1/rho/factor-comparison.json).
For each channel the factored output was byte-identical across all eight
processes, including warmups and both thread counts. The h₁ Wick runs
at one and four threads [differed by at most 1.14 × 10⁻¹³](build/pfaffian/factored/h1-cross-threads/comparison.json).

Both Pfaffian modes skip factory registration when the map contains the
operator coefficients. The shared-to-factored comparison isolates the
new contraction plan.

- [One-thread runs](build/pfaffian/factored/final-1/summary.json),
  [four-thread runs](build/pfaffian/factored/final-4/summary.json)
  and [raw measurements](build/pfaffian/factored/endpoint-results/measurements.csv)
- [Results archive](build/pfaffian/factored/endpoint-results.tar.gz)
  with maps, SDBs, schedules, comparison reports and checksums
- Matching [Redstar](build/pfaffian/factored/redstar-numerical-endpoints.tar.gz)
  and [DataLib](build/pfaffian/factored/datalib-numerical-endpoints.tar.gz) sources
  with [archive checksums](build/pfaffian/factored/SHA256SUMS)
- [Redstar checks](build/pfaffian/factored/redstar-check.log),
  [DataLib Pfaffian probe](build/pfaffian/factored/datalib-check.log)
  and [three-pion regressions](build/pfaffian/factored/endpoint-regressions.log)

## Projected mesons

The [h₁ and ρ–current–ρ walkthrough](src/redstar-devel-pfaffian/docs/pfaffian_projected_mesons.md)
includes the map sizes, algebra checks, current conventions and commands.
The [checked archive](build/pfaffian/h1-rho/projected-mesons.tar.gz)
contains six configuration-independent maps with the ensemble projection
tables and four recompiled Kanoni maps with Wick and Pfaffian SDBs.
The two geometries have separate directories.

| One Kanoni configuration, 10 vectors | Keys | Samples | Maximum absolute difference from Wick |
| --- | ---: | ---: | ---: |
| [h₁, 47 × 47](build/pfaffian/h1-rho/checked/h1/comparison/comparison.json) | 2,209 | 15,463 | 3.18 × 10⁻¹² |
| [ρ with ensemble projections](build/pfaffian/h1-rho/checked/rho-production/comparison/comparison.json) | 27 | 189 | 3.05 × 10⁻¹⁶ |
| [ρ with Kanoni projections](build/pfaffian/h1-rho/checked/projected/comparison/comparison.json) | 27 | 189 | 1.39 × 10⁻¹⁵ |
| [Bare ρ with spatial and temporal currents](build/pfaffian/h1-rho/checked/verified/comparison/comparison.json) | 83 | 581 | 2.00 × 10⁻¹⁵ |

All comparisons passed with and without cross-key sharing. The
[h₁ polynomial check](build/pfaffian/h1-rho/trace-diff/traces.log) matched
all 10,628 Wick products. Two πρ diagonal keys kept 64 additional
coefficients with magnitude at most 1.11 × 10⁻¹⁶. The
[ρ check](build/pfaffian/h1-rho/trace-diff/rho-production.log) matched
all 28,722 products. The new length-two scheduling pass reduced the
Kanoni-weighted ρ peak from 3,372 to 248 temporary matrices.

Use the [Redstar](build/pfaffian/h1-rho/redstar-projected-mesons.tar.gz)
and [DataLib](build/pfaffian/h1-rho/datalib-projected-mesons.tar.gz)
source distributions together. The installed Redstar build passed
[3/3 checks](build/pfaffian/h1-rho/redstar-final-check.log) and DataLib's
[Pfaffian probe](build/pfaffian/h1-rho/datalib-check.log) passed.
The generalized propagator and time-averaging changes apply to Redstar.
Chroma retains its smeared two-point scope.

## Factored endpoint maps

[Version 3](src/redstar-devel-pfaffian/docs/pfaffian_endpoints.md) stores
each NPoint expansion once. Choose it with
`<corr_pfaffian_version>3</corr_pfaffian_version>` in `DBFiles` along with
`corr_pfaffian_bin`. Version 2 is still the default. The compiler derives
all factors from operators, momenta and projection weights. The reader
forms the joint flavor masks and permutation signs one word at a time.
Both Redstar and Chroma use this DataLib visitor.

The [five-map archive](build/pfaffian/endpoints/pfaffian-v3-maps.tar.gz)
contains the four supplied working examples and the full projected a1
matrix, their viewer reports and checksums. The nuclear XMLs come from
`contractions_kpi.working1`. They replace the empty templates for testing.

| v3 binary | Keys | Endpoint factors | Logical terms | Bytes | Check |
| --- | ---: | ---: | ---: | ---: | --- |
| [Deuteron](build/pfaffian/endpoints/final/deuteron/corr_pfaffian_map.bin) | 36 | 292 | 21,316 | 125,317 | [All terms](build/pfaffian/endpoints/final/deuteron/vs-v2.log) |
| [Tritium](build/pfaffian/endpoints/final/tritium/corr_pfaffian_map.bin) | 1 | 12 | 36 | 7,515 | [All terms](build/pfaffian/endpoints/final/tritium/vs-v2.log) |
| [Helium-4](build/pfaffian/endpoints/final/helium4/corr_pfaffian_map.bin) | 1 | 48 | 576 | 29,073 | [All terms](build/pfaffian/endpoints/final/helium4/vs-v2.log) |
| [F27 S2 tetraquark](build/pfaffian/endpoints/final/tetra/corr_pfaffian_map.bin) | 3 | 8 | 6 | 3,675 | [All terms](build/pfaffian/endpoints/final/tetra/vs-v2.log) |
| [Projected a1](build/pfaffian/endpoints/final/projected-a1/corr_pfaffian_map.bin) | 484 | 9,152 | 20,939,776 | 4,705,613 | [Complete stream](build/pfaffian/endpoints/final/projected-a1/stream.log) |

For projected a1 the expanded file size remains a forecast. The
[43-key cross](build/pfaffian/endpoints/final/projected-a1/vs-v2.log)
and [26,896-term key](build/pfaffian/endpoints/final/projected-a1/projected-key.log)
matched v2 directly. The stream checker traversed every logical term
and used synthetic matrices to verify the signs of all 205 distinct
flavor words. The other four maps also passed fixed-index checks.
The later Redstar recurrence evaluates the two- and three-nucleon cases.
Four baryons and rank-four tetraquarks still need numerical kernels.

The v3 numerical regressions against Kanoni Wick data cover the
[full 144-key rest Roper matrix](build/pfaffian/endpoints/mixed/vs-wick/comparison.json)
(1,008 samples, maximum absolute error 5.45 × 10⁻¹³),
[Redstar nucleons](build/pfaffian/endpoints/recompile/nucleons/vs-wick/comparison.json),
[rest](build/pfaffian/endpoints/recompile/000_T1pM/vs-wick/comparison.json)
and [moving](build/pfaffian/endpoints/recompile/001_A2M/vs-wick/comparison.json)
three-pion blocks, plus [Chroma nucleons](build/pfaffian/endpoints/chroma/nucleons-v3/comparison/comparison.json)
and [one Chroma diagonal](build/pfaffian/endpoints/chroma/diagonal-v3/comparison/comparison.json).
The [projected meson tests](#projected-mesons) supersede the earlier
[three-point map check](build/pfaffian/endpoints/final/three-point/vs-v2.log)
that borrowed projection inputs.

Local source distributions are available for
[Redstar](build/pfaffian/endpoints/redstar-pfaffian-endpoints.tar.gz)
and [DataLib](build/pfaffian/endpoints/datalib-pfaffian-endpoints.tar.gz).
The [Chroma instructions](src/chroma-devel-datalib-reorg/docs/pfaffian-superb.md)
describe its updated reader. Redstar passed [3/3 tests](build/pfaffian/endpoints/redstar-check.log).
DataLib passed [11/12](build/pfaffian/endpoints/datalib-check.log), including
the expanded endpoint probe. The legacy graph byte comparison still fails.

## Sharing work across correlators

The [scheduling walkthrough](src/redstar-devel-pfaffian/docs/pfaffian_scheduling.md)
traces the graph algorithm through the active Redstar sources and the
[new DataLib schedule](src/datalib-devel-datalib-reorg/include/datalib/superb/pfaffian_meson_batch.h).
Use `redstar_pfaffian_npt --shared-mesons pfaff.ini.xml pfaff.out.xml` for
pure meson maps with one common time window. The option requires a fresh
output database and report. The ordinary command and Chroma retain
per-key evaluation. The map format stays at version 2.

Both modes passed all 656 complex comparisons against the saved Kanoni
Wick databases. Each time below covers the **whole matrix** in one CPU
run, including map loading, planning, tensor I/O and SDB output. The
timings exclude generation of the input maps and the Wick reference.

| Three-pion block | Per-key mode | Shared mode | Traces per slice, before → after | Shared peak path payload | Max absolute error vs Wick |
| --- | ---: | ---: | ---: | ---: | ---: |
| 000_T1pM | [101.83 s](build/pfaffian/study/per-key/000_T1pM/pfaff.log) | [19.35 s](build/pfaffian/study/grouped/000_T1pM/pfaff.log) | 188,004 → 72,481 | 33.42 MiB | [1.286 × 10⁻¹³](build/pfaffian/study/grouped/000_T1pM/comparison/comparison.json) |
| 001_A2M | [10.37 s](build/pfaffian/study/per-key/001_A2M/pfaff.log) | [6.84 s](build/pfaffian/study/grouped/001_A2M/pfaff.log) | 23,349 → 21,465 | 23.24 MiB | [1.137 × 10⁻¹²](build/pfaffian/study/grouped/001_A2M/comparison/comparison.json) |

The two schedules for exactly the same shared rest-frame paths require
7,514 live matrix slots in first-seen order and 1,369 when grouped.
Both release each slot at last use. Peak process RSS for the whole
shared run was 1,537 MiB. The 64 MiB path budget covers only matrices.
The [nucleon control](build/pfaffian/study/nucleons/comparison/comparison.json)
again passed 448 samples. These timings are single observations.

### Recurrence and sampling experiments

The [study](src/redstar-devel-pfaffian/docs/pfaffian_recurrence.md)
derives the anchored cycle sum, the exterior product for nuclei and
the conditions for unbiased sampling with shared temporaries. It
includes scripts for 108 exact meson checks and nine synthetic baryon
exchange checks. The [projected a1 estimate](build/pfaffian/study/forecast.log)
predicts 18.413 GiB on disk for the supplied 484-key v2 map. The
43-key probe avoided writing the complete file. Its a0 control matched
the full 1,521-key map's term histograms and byte count. Version 3 now
avoids storing the Cartesian product. The next step is to reuse partial
contractions across the choices in that product. Lang sampling and
production nuclear contractions remain open.

### Local Git checkpoints, 23 December 2026

| Repository | Branch | Initial checkpoint | Shared schedule and tests |
| --- | --- | --- | --- |
| chromaform | main | `b357e43` | This guide |
| Redstar | rge/devel-pfaffian | `39e8320` | `05589c4` |
| DataLib | rge/devel-datalib-reorg | `cd310e5` | `e0605a8` |
| Chroma | rge/devel-datalib-reorg | `d9b4552c2` | Unchanged |

These are separate local repositories. The [source archives](references/pfaffian/README.md)
and numerical logs are local workspace artifacts. The [Redstar checks](build/pfaffian/study/redstar-check.log)
passed 3/3. [DataLib](build/pfaffian/study/datalib-check.log) passed
11/12 including the Pfaffian probe, with the same legacy byte-comparison
failure described below.

## Nucleon reuse and the a1 three-pion example

The [derivation and commands](src/redstar-devel-pfaffian/docs/pfaffian_reductions.md)
cover both the [transformed sink cache](src/datalib-devel-datalib-reorg/include/datalib/superb/pfaffian_baryon_cache.h)
and the [meson trace polynomial](src/datalib-devel-datalib-reorg/include/datalib/superb/pfaffian_sum.h).
For the first diagonal of 000_G1g, the [one-key walkthrough](build/pfaffian/nucleon/README.md)
shows both signed terms. The current kernel shares the three matrix
multiplications across allowed source permutations.

Across the 8 × 8 nucleon block, [Redstar](build/pfaffian/reuse/verified-nucleons/pfaff.log)
and [Chroma](build/chroma-pfaffian-runs/new-nucleons/pfaffian.log) each built
56 transformed sinks and recorded 392 hits. Each build applies three
perambulators. The [before and after comparison](build/pfaffian/reuse/single-nucleons/vs-baseline/comparison.json)
found zero numerical change across all 448 samples.

The first three-pion diagonal at rest has 77,568 allowed determinant
permutations. With [separate u,d labels](build/pfaffian/reuse/a1-ud/pfaff.log),
19,392 products of traces remain. With [light labels](build/pfaffian/reuse/verified-light/pfaff.log),
2,580 products collect and 1,788 cancel. The remaining 792 products
use 761 distinct traces. Both cases use U0.05 for u and d.

### Comparison with Redstar Wick

All 1,104 samples per engine passed on one 4³ × 16 Kanoni configuration.
Each number below is the maximum absolute difference from Wick.
The [verification summary](build/pfaffian/reuse/verification.json)
also records the operation counts.

| Basis | Keys | Samples | Redstar | Chroma |
| --- | ---: | ---: | ---: | ---: |
| 000_G1g, N × N | 64 | 448 | [4.45 × 10⁻¹⁶](build/pfaffian/reuse/verified-nucleons/comparison/comparison.json) | [4.46 × 10⁻¹⁶](build/chroma-pfaffian-runs/new-nucleons/comparison/comparison.json) |
| 000_T1pM, 3π × 3π | 16 | 256 | [1.29 × 10⁻¹³](build/pfaffian/reuse/000_T1pM/reduced/comparison/comparison.json) | [1.29 × 10⁻¹³](build/chroma-pfaffian-runs/new-000_T1pM/comparison/comparison.json) |
| 001_A2M, 3π × 3π | 25 | 400 | [1.25 × 10⁻¹²](build/pfaffian/reuse/001_A2M/reduced/comparison/comparison.json) | [1.25 × 10⁻¹²](build/chroma-pfaffian-runs/new-001_A2M/comparison/comparison.json) |

The [independent map reader](src/redstar-devel-pfaffian/docs/a1/verify_pfaffian.py)
checked the coefficients for [all 16 rest keys](build/pfaffian/reuse/000_T1pM/coefficients.log)
and [all 25 moving keys](build/pfaffian/reuse/001_A2M/coefficients.log).
The [full Roper regression](build/pfaffian/reuse/mixed-rest/comparison/comparison.json)
and [moving Roper subset](build/pfaffian/reuse/mixed-moving/comparison/comparison.json)
also passed after the change.

## Inspect the existing rest map

Run from this workspace in Bash or zsh. No numerical databases are needed.

```sh
export REDSTAR_BIN=$(echo "$PWD"/install/redstar-devel-pfaffian-*/bin)
export DATALIB_BIN=$(echo "$PWD"/install/datalib-devel-datalib-reorg-*/bin)
map=build/pfaffian/000_G1g/corr_pfaffian_map.bin
"$DATALIB_BIN/view_corr_pfaffian" "$map" duuDUU
"$DATALIB_BIN/view_corr_pfaffian" "$map" duuUdDuUdDuDUU
```

Each link below points to a fresh map built from the complete saved
`NPointList`. The helper checked that `npoint.xml` and the embedded list in
`graph.ini.xml` match. The two version-2 Pfaffian maps at **32³ × 16**
contain operator coefficients and pairing instructions. The gauge field,
elementals and propagators enter at evaluation time. Recompiling reproduced
both maps byte for byte.

| Channel | XML input | Map | Readback | Keys | Terms | Vertex records |
| --- | --- | --- | --- | ---: | ---: | ---: |
| 000_G1g | [Input](build/pfaffian/000_G1g/map.ini.xml) | [Binary](build/pfaffian/000_G1g/corr_pfaffian_map.bin) | [Summary](build/pfaffian/000_G1g/map.summary.md) | 144 | 3,136 | 84 |
| 001_E1 | [Input](build/pfaffian/001_E1/map.ini.xml) | [Binary](build/pfaffian/001_E1/corr_pfaffian_map.bin) | [Summary](build/pfaffian/001_E1/map.summary.md) | 1,296 | 15,376 | 142 |

## Reproduce the map

```sh
run=$(mktemp -d "$PWD/build/map.XXXXXX")
python3 src/redstar-devel-pfaffian/docs/roper/build_pfaffian_map.py \
  --redstar-bin "$REDSTAR_BIN" --datalib-bin "$DATALIB_BIN" \
  --channel 000_G1g --output "$run/000_G1g"
```

The XML change is one tag. Use
`<corr_pfaffian_bin>corr_pfaffian_map.bin</corr_pfaffian_bin>` in place of
`corr_graph_bin`. Run `redstar_corr_graph map.ini.xml map.out.xml`.
If both paths are supplied, `redstar_corr_graph` writes the Wick plan and
`redstar_corr_pfaff` writes the Pfaffian plan. These entry points wrote
identical Pfaffian bytes when given the same Pfaffian-only input.

## Trace the code

| Step | Source |
| --- | --- |
| Read v14 XML and choose output | [redstar_corr_graph.cc](src/redstar-devel-pfaffian/src/redstar_corr_graph.cc) |
| Initialize SUNClass keys and compile ordered expressions | [buildCorrOpsMap, buildCorrQuarkExpression and buildCorrPfaffianMap](src/redstar-devel-pfaffian/lib/corr_graph_build.cc) |
| Select flavor masks, compute signs, define records | [DataLib types and pairing rules](src/datalib-devel-datalib-reorg/include/datalib/graph/corr_pfaffian.h) |
| Validate and serialize words and operator coefficients | [DataLib codec](src/datalib-devel-datalib-reorg/lib/corr_pfaffian.cc) and [viewer](src/datalib-devel-datalib-reorg/main/view_corr_pfaffian.cc) |
| Read stored tensors with ColorVec | [redstar_pfaffian_npt.cc](src/redstar-devel-pfaffian/src/redstar_pfaffian_npt.cc) and [adapter](src/redstar-devel-pfaffian/src/pfaffian_colorvec.cc) |
| Build tensors inside Chroma | [PFAFFIAN_SUPERB registration](src/chroma-devel-datalib-reorg/lib/meas/inline/hadron/inline_corr_superb_w.cc) and [adapter](src/chroma-devel-datalib-reorg/lib/meas/inline/hadron/pfaffian_superb.h) |
| Contract both sets of tensors | [DataLib correlator sum](src/datalib-devel-datalib-reorg/include/datalib/superb/pfaffian_sum.h) and [SUPERBBLAS kernel](src/datalib-devel-datalib-reorg/include/datalib/superb/pfaffian_dense.h) |

## Repeat a compact numerical experiment

The prepared Kanoni data here use **4³ × 16**. The runner regenerates maps
at that geometry and compares every complex sample with Redstar Wick.
It retains the operator selection from L=32. The moving example takes nine
keys and crosses the temporal boundary at `t_origin=14`. The rest example
uses all 144. These are single-configuration software checks.

```sh
export KANONI_DATA_DIR="$PWD/../redstar_kanoni.devel/data"
export OMP_NUM_THREADS=4 OMP_DYNAMIC=false VECLIB_MAXIMUM_THREADS=1
red="$PWD/src/redstar-devel-pfaffian"
exporter="$PWD/build/pfaffian/export_correlators"
run=$(mktemp -d "$PWD/build/comparison.XXXXXX")
python3 "$red/docs/roper/run_pfaffian.py" --moving --output "$run/moving" \
  --redstar-bin "$REDSTAR_BIN" --dbutil "$DATALIB_BIN/dbutil" --exporter "$exporter"
python3 src/chroma-devel-datalib-reorg/docs/run_pfaffian_superb.py \
  --chroma "$PWD"/install/chroma-devel-datalib-reorg-*/bin/chroma \
  --redstar "$red" --map "$run/moving/corr_pfaffian_map.bin" \
  --database-dir "$KANONI_DATA_DIR" --t-origin 14 --output "$run/chroma" \
  --reference "$run/moving/wick.sdb1" --input "$run/moving/roper.ini.xml" \
  --dbutil "$DATALIB_BIN/dbutil" --exporter "$exporter"
```

The [Redstar guide](src/redstar-devel-pfaffian/docs/corr_pfaffian.md#repeat-the-roper-comparison)
includes the exporter build command. For the rest test, drop `--moving`,
change `--t-origin` to 0 and use fresh paths. Keep the map, Wick reference
and compiler XML from the same run.

## Build locations

The [local Redstar build](do_redstar.sh) selects `--devel-pfaffian` in
[chromaform](chromaform). This uses `src/redstar-devel-pfaffian` and the
DataLib reorganization dependencies. The original Redstar installation
has its own prefix. The moved Redstar checkout's nested `build/` contains
historical runs and old paths. Current executables live under the outer
`install/`. The three projects have separate Git repositories under `src/`.
For v3 use the matching updated headers, library and consumers in this
workspace. The checkpoints above describe the earlier v2 implementation.

For incremental builds after editing the sources, use the existing
configured build trees from the workspace root.

```sh
make -C build/datalib-devel-datalib-reorg-serial-accelerate -j4 install
make -C build/redstar-devel-pfaffian-* -j4 check
make -C build/redstar-devel-pfaffian-* -j4 install
make -C build/chroma-devel-datalib-reorg-* -j4 install
```

Rebuild the consumers after changing shared headers. Changes solely to a
static library can require a forced relink. The CPU kernel currently
handles smeared fields with explicit zero phasing. The Redstar pure-meson recurrence
allows eight mesons, up to four per point. Mixed terms allow one baryon
pair and four mesons total. Redstar's `--slot-baryons` also accepts two
or three baryons per point without mesons.
Use a single Chroma rank. GPU and multi-rank scaling
have not been tested.

## Checks and data conventions

- The [rest readback](build/pfaffian/rest/comparison/comparison.json) matched
  Redstar Wick on 1,008 samples, maximum absolute error 5.72 × 10⁻¹³.
  The [moving readback](build/pfaffian/moving/comparison/comparison.json)
  matched all 63, maximum 1.28 × 10⁻¹³. The independent binary comparison
  found all 908 rest and 32 moving vertex weights identical to Wick. The
  [version-1 moving check](build/pfaffian/validation/comparison/comparison.json)
  also passed. The 32³ map was [rejected](build/pfaffian/validation/wrong-volume.log)
  against 4³ data.
- [Redstar tests](build/pfaffian/check-nucleon.log) passed 3/3, including
  192 fixed-index Wick comparisons, the nucleon example and explicit
  small-tensor sums. OpenMP created the requested teams of 1, 4 and 6.
  A clean build from the [Redstar distribution](references/pfaffian/current/redstar-10.2.tar.gz)
  passed all three tests and reproduced the rest map byte for byte.
- DataLib's new Pfaffian probe passed. The [full suite](build/datalib-devel-datalib-reorg-serial-accelerate/test-suite.log)
  passed 11/12. The frozen legacy Wick graph test fails its byte comparison
  on this Mac. The unmodified graph writer reproduced the same failure.
  Two four-entry spin tables serialize in a different order from the
  fixture, with unchanged canonical contents. The frozen test remains intact.

### Chroma comparisons

[Chroma's input guide](src/chroma-devel-datalib-reorg/docs/pfaffian-superb.md)
shows the measurement XML. The two lookup modes choose which stored
perambulator to read first. They share exactly the same field mask, signs and
contraction code. When both estimates are present, finite solver precision
can make the two sets of numbers differ. In the moving test the two Wick
references differed by up to 1.01 × 10⁻⁵. The original and rebuilt
`CORR_SUPERB` results were identical.

| Chroma measurement | Wick reference | Samples | Maximum absolute difference |
| --- | --- | ---: | ---: |
| [Rest, default `redstar` lookup](build/chroma-pfaffian-runs/rest2/comparison/comparison.json) | Redstar, reversed record with γ₅ hermiticity | 1,008 | 5.72 × 10⁻¹³ |
| [Moving, default `redstar` lookup](build/chroma-pfaffian-runs/moving2/comparison/comparison.json) | Redstar, reversed record with γ₅ hermiticity | 63 | 1.28 × 10⁻¹³ |
| [Moving, `direct` lookup](build/chroma-pfaffian-runs/moving-direct/comparison/comparison.json) | Chroma `CORR_SUPERB`, forward record | 63 | 1.14 × 10⁻¹³ |

The rest run read cached baryons in all required slot orders, including
the sign from the color permutation. The largest difference between
[the two Pfaffian engines](build/chroma-pfaffian-runs/rest2/vs-redstar-pfaffian/comparison.json)
was 8.95 × 10⁻¹⁶.

A [pion case](build/pfaffian/pion/pion.ini.xml) checks a term with two
mesons and no baryon pair. Both [Redstar](build/pfaffian/pion/comparison/comparison.json)
and [Chroma](build/pfaffian/pion/chroma/comparison/comparison.json) agreed
with Wick on all seven samples, maximum absolute error 1.11 × 10⁻¹⁵.

The [on-demand test](build/chroma-pfaffian-runs/moving-solver2/readback/readback.json)
used a freshly generated weak field, ten color vectors, 760 CG solves and empty
input tensor database lists. It wrote nine keys with 63 finite complex values.
This checks the solver path and readback. The matched numerical checks above
used stored Kanoni tensors. No matched solver-only Wick comparison was made.
