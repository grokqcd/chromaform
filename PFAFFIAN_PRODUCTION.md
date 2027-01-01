# From 860 to 865 with baryons

**Start with the deuteron channel and Nππ together.** On 860, the all-rest
NN diagonal was the cheaper test at both mode counts. At 384 modes it used
140 fourth-order spin products per separation, compared with 838 for Nππ.
The three-nucleon problem has a different limiting cost.

## What ran on 860

The ensemble labels and pion masses here are those specified for this study.
The test used configuration 1000a of 32³ × 256 at 236 MeV, source 32,
origin 176, storage times 208 and 209. There is one rest diagonal per channel.
The deuteron input is row 1 of T1p with two D0 nucleons. The Roper input is
row 1 of G1g with one D0 nucleon and two D0 pions **at each endpoint**.
All individual momenta and phases vanish. Each row below includes both
Δt = 0 and 1, numerical planning and I/O. Peak RSS is the child process
high-water mark from wait4. The runs were serial on the 64 GiB Mac.

| Channel | Modes | Redstar wall | Peak RSS | Largest relative difference from Wick |
| --- | ---: | ---: | ---: | ---: |
| NN | 16 | 13.85 s | 7.48 GiB | 4.48 × 10⁻¹⁵ |
| Nππ | 16 | 14.18 s | 7.55 GiB | 1.76 × 10⁻¹⁵ |
| NN | 256 | 89.19 s | 10.78 GiB | untested |
| Nππ | 256 | 407.76 s | 11.20 GiB | untested |
| NN | 384 | 277.47 s | 15.51 GiB | untested |
| Nππ | 384 | 1,594.16 s | 15.25 GiB | untested |

The graph compiler and the Pfaffian compiler read identical operators.
Redstar used `--recur-baryons` with the supplied U-0.0860 light perambulators
including the diagonal P(t,t) records. The 256- and 16-mode runs took
leading subspaces of the same 384-mode files. Even the small tests read
large records. All exported keys matched and the complex samples were finite
and nonzero. The 16-mode NN reference used Wick metanodes. For Nππ the
metanode schedule rejected an operation key, so ordinary Wick supplied the
reference. No 256- or 384-mode Wick comparison has been made here.

Chroma built the shared 384-mode elementals from the first 384 of the
390 saved eigenvectors. The two SUPERB measurements together took
846.72 s and 22.62 GiB peak RSS, charged once outside the table. There
were no link displacements and no new solves. Rebuilding four complete
baryon planes per time from the raw MOD vectors gave zero difference
in 1,179,648 entries using BLAS, with a separate scalar spot check within
3.73 × 10⁻¹⁸ absolute. These are contraction and input checks. Extracting
energies or judging signal quality needs a fit window and an ensemble.

## Measured bounded contractions on 860

These are the same two all-rest D0 diagonals, configuration 1000a,
source 32, Δt = 0 and 1, with all 384 modes and identical inputs. The
bounded and ordinary evaluations used the same coefficients, key and
perambulator records. Measurements cover numerical planning, input and
output in one fresh Redstar child per channel. Chroma preparation,
map construction and text export are separate. The serial runs used
one OpenMP thread and an Accelerate thread limit of four.

| Channel | Run in time order | Wall (min) | Peak RSS (GiB) |
| --- | --- | ---: | ---: |
| NN | Original archive | 4.62 | 15.51 |
| NN | Ordinary, first rerun | 12.62 | 10.56 |
| NN | **Bounded** | **7.63** | **8.13** |
| NN | Ordinary, later repeat | 6.86 | 15.76 |
| Nππ | Original archive | 26.57 | 15.25 |
| Nππ | Ordinary, first rerun | 45.10 | 15.26 |
| Nππ | **Bounded** | **42.35** | **9.29** |
| Nππ | Ordinary, later repeat | 39.23 | 15.50 |

The ordinary reruns used a saved copy of the original executable.
Each reproduced the corresponding archived numerical export byte for
byte. The first reruns experienced changing machine load. The later
repeat was closest in load to the bounded jobs and used the same
input and thread settings. Compared with that repeat, bounded NN saved
**48.4%** in peak RSS and took **11.3%** longer. Nππ saved **40.0%** and
took **7.9%** longer. Compared with the archive, peak RSS fell by 47.6%
and 39.1%. The run-to-run variation makes precise timing ratios uncertain.

| Channel | Maximum relative error vs ordinary, 384 | Maximum relative error vs Wick, 16 | Dense temporary bound, 384 |
| --- | ---: | ---: | ---: |
| NN | 3.68 × 10⁻¹⁵ | 4.31 × 10⁻¹⁵ | 974.25 MiB |
| Nππ | 1.13 × 10⁻¹⁴ | 2.35 × 10⁻¹⁵ | 1,622.25 MiB |

The default 2,048 MiB workspace and width 64 were used at 384 modes.
The small check used width 5 to exercise the final partial panel. At 384
the references are the prior exact ordered recurrence. Conventional Wick
was checked at 16 modes only. All keys agreed, with 140 and 838 logical
spin products per separation as before. Numerical differences arise at
roundoff scale with the changed summation order.

The budget covers contraction temporaries only. Even the 16-mode tests
reached 5.80 and 5.86 GiB while reading 384-mode records. Future work
should reduce record buffering and stream the retained meson paths.
For the same Nππ plan at 640 modes the 33 path sums and four heads alone
would need 3,700 MiB at their peak. That exceeds the default budget.
The earlier 865 estimates describe the original implementation. The
bounded path has only been timed on the 860 inputs here.

## A first 865 budget

For 48³ × 512 at 172 MeV with 640 modes, the following numbers are
**projections**. No 865 perambulators or eigenvectors were available in the
test directory. With elementals and perambulators already built, the leading
two-baryon and Nππ contractions depend on the mode count and spin plan.
Do not multiply the contraction estimates by a further spatial volume ratio.
Volume still matters for building the elementals and for I/O. The total
time extent only multiplies work when more slices or sources are requested.

| Modes | One complex-double cube | One (4N)² matrix | NN leading work | Nππ leading work | 1,324 NN matrices |
| ---: | ---: | ---: | ---: | ---: | ---: |
| 256 | 0.250 GiB | 16 MiB | 4.81 TFLOP | 28.79 TFLOP | 20.69 GiB |
| 384 | 0.844 GiB | 36 MiB | 24.35 TFLOP | 145.77 TFLOP | 46.55 GiB |
| 640 | 3.906 GiB | 100 MiB | 187.90 TFLOP | 1,124.74 TFLOP | 129.30 GiB |

Work is **per separation** for the diagonals above, counting eight real
operations per complex multiply-add and only the N⁴ products. The last
column is a separate warning about a larger basis. In the previous Kanoni
6 × 6 deuteron slot calculation, 1,324 exchange matrices were live together
and the plan needed 279,522 spin products per separation. The 860 NN
diagonal retained just 11 matrices. The last column scales the Kanoni
schedule at fixed concurrency. It excludes all other allocations. Operator
selection and the order of contractions matter as much as the mode count.

Scaling the measured 384-mode process times by (640/384)⁴ gives about
**36 min for NN and 3.42 h for Nππ** for the same two samples on this CPU
at unchanged effective throughput. Scaling their peaks by (640/384)³ gives
72 and 71 GiB. These are planning scales with substantial uncertainty.
For example, measured 256 → 384 wall ratios were 3.11 and 3.91 versus
5.06 from pure fourth-power scaling. The observed peaks include storage
and copying. An untiled run on this Mac has little margin.

A single 640³ complex-double record holds 4,194,304,000 payload bytes.
That exceeds a signed 32-bit byte count. Audit serialized lengths, checksums,
strides and BLAS arguments and round-trip actual large records before a
campaign. A dense all-time store of one such object across 512 slices would
occupy 1.95 TiB per configuration per momentum and displacement. For D0,
the three equal spatial legs allow an alternating representation of
N(N−1)(N−2)/6 independent entries. Check antisymmetry and the effect of
projection on the correlator before exploiting it. General displaced legs
need their own permutation rules.

## Tritium is a separate scaling problem

For the projected rest diagonal, 72 networks use a total of 2,394 fourth-order
products per separation. The other five reduce to seven spin squares, 34
source-pair groups and 171 closing words. If D distinct source columns are
evaluated in tiles of eight, their main GEMMs cost the following number of
complex multiply-adds per separation.

    7 (D + ceil(D/8)) N⁵ + (41 D + 100) N⁴ + 171 D N³

At fixed D the leading power is five. Keeping a fixed sampled fraction
makes it six. This table holds D at 37 for comparability. It omits the
controls, localization, preparation, data movement and communication.

| Modes | Five networks | Other 72 | Selected-column arrays, at least | 24 transformed cubes in the other phase |
| ---: | ---: | ---: | ---: | ---: |
| 128 | 0.084 PFLOP | 0.005 PFLOP | 1.30 GiB | 0.75 GiB |
| 256 | 2.64 PFLOP | 0.082 PFLOP | 10.32 GiB | 6.00 GiB |
| 384 | 19.92 PFLOP | 0.416 PFLOP | 34.75 GiB | 20.25 GiB |
| 640 | 254.73 PFLOP | 3.213 PFLOP | 160.58 GiB | 93.75 GiB |

The phases run sequentially. The selected-column array count covers 41
cubes plus 69 matrices of size N² for this plan. Both memory columns
exclude other live data. Neither is process RSS. A 640-mode separation
in one minute would require about 4.3 sustained PFLOP/s just for the
listed contractions. Reducing D from 37 to 32 alone cannot solve that.

The 20³ error study uses a known population, one gauge field and two
early separations. At 640, 37 columns cover 5.8% of modes versus 28.9%
at 128. An intermediate budget of 128 covers only one fifth. The small
fractional weight of the five networks at Δt = 0, 1 may change as the
signal falls. Carrying over the measured RMS would be unjustified.

## Order of experiments

1. **Test spectroscopy separations on 860.** Use the available source-32
   forward window and diagonal records. Add a moving NN pair, a second
   Nππ operator and their allowed off-diagonals within each channel.
   Compare both mode prefixes over several configurations. Validate a small
   mode prefix against Wick and a full-size subset against an independent
   schedule. Check phases, normalization, conjugate time orientation and
   wrap signs. Mode counts alone do not fix the physical smearing radius.
2. **Bound peak memory before expanding the basis.** Keep the exact flavor
   and spin reductions. Schedule key blocks against a byte budget, close
   traces directly and evict exchange products on last use. Stream the free
   tensor leg in panels and avoid duplicating a spatial cube for every spin
   copy. At N = 640 two width-32 panels need 400 MiB together, compared
   with 7.81 GiB for two full cubes. This saves only those buffers.
   For Chroma and SUPERBBLAS, prototype the tiled GEMMs first and compare
   with the CPU reference including transfer costs. Distribute independent
   time slices and key blocks before splitting one GEMM across devices.
3. **Start 865 with exact NN and Nππ diagonals.** Use a memory-rich node
   with headroom for measurement and I/O. Require a round trip of the
   tiled elementals and validate nested mode prefixes before a larger
   matrix. Include representative late times and multiple sources. More
   pions require new spin-plan measurements.
4. **Advance tritium on 860 at 256 first.** Replace the 20³-specific
   localized basis with geometry-aware anchors and verify conditioning,
   orthogonality and phase conventions. Distribute spin squares and
   column tiles and bound the transformed-tensor caches in both phases.
   Tune the control and allocation on separate training data. Check
   independent seeds and held-out configurations against enumerated
   subsets at useful times. Estimate sampling covariance across matrix
   elements, compare it with gauge covariance and propagate it through
   the generalized eigenvalue analysis. Move to 384 and then 640 once
   that error and memory budget is demonstrated.
