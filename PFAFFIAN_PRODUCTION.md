# From 860 to 865 with baryons

**Both channels now have 2 × 2 results.** See the [moving nucleons and off-diagonal measurements](#moving-nucleons-and-off-diagonal-correlators-on-860). On 860, the all-rest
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

## Streaming measurements on 860

Both **complete output databases** matched their memory-bounded references
byte for byte, including the keys and both complex samples. This holds for
the archived and fresh 384-mode results and for the archived 16-mode
bounded tests. NN and Nππ each used one all-rest diagonal on 1000a,
source 32, origin 176 and separations 0 and 1. Nππ has two pions at each
endpoint. No new solves, elemental preparation or map generation were
needed.

| Channel | 384-mode run | Wall (min) | Peak RSS (GiB) | Dense workspace (MiB) |
| --- | --- | ---: | ---: | ---: |
| NN | Archived bounded | 7.63 | 8.13 | 974.25 |
| NN | Fresh bounded | 11.34 | 7.87 | 974.25 |
| NN | **Streaming** | **11.76** | **4.09** | **974.25** |
| Nππ | Archived bounded | 42.35 | 9.29 | 1,622.25 |
| Nππ | Fresh bounded | 70.69 | 6.67 | 1,622.25 |
| Nππ | **Streaming** | **66.48** | **3.57** | **596.25** |

Relative to the fresh bounded runs, peak RSS fell by **3.78 GiB (48.0%)**
for NN and **3.10 GiB (46.4%)** for Nππ. Wall time changed by +3.7%
and −5.9%, respectively. Relative to the archive, peak RSS fell by 49.7%
and 61.6% while wall time increased by 54.1% and 57.0%. The same bounded
executable took 49% and 67% longer on the rerun. With one process per
measurement and varying machine load, the data support a memory saving.
They do not establish a speedup.

The new driver flag is `--stream-baryons`. The reference used
`--bounded-baryons` with a saved copy of the previous executable. Both
used identical XML, 64-mode panels, one OpenMP thread, an Accelerate thread
limit of four and no elemental prefetch. The runs were sequential. Wall
time includes initialization, I/O, planning, both samples and output.
Peak RSS comes from wait4 for the Redstar child. Export is separate.

NN has no meson paths. Its recurrence budget and 140 spin products per
separation are unchanged. The reader streams each D0 cube directly into
the provider and decodes propagators one spin record at a time. For Nππ
the traversal also closes five loops and saves only 72 dense mode blocks
across 18 terminal paths. This removes 1,026 MiB of planned temporaries
without repeating products. The 838 spin products per separation remain.
The actual process peak includes input tensors and allocations outside
the workspace, so these savings need not add linearly.

The 16-mode tests consumed the complete 384-mode records for checksum
validation. Streaming peaked at 62.7 MiB for NN and 64.2 MiB for Nππ,
down from 5.80 and 5.86 GiB. The corresponding wall times increased from
12.49 to 14.87 s and from 12.82 to 16.03 s. Maximum relative differences
from the archived conventional Wick samples were 4.31 × 10⁻¹⁵ and
2.35 × 10⁻¹⁵. There was no 384-mode Wick evaluation. With a separate
1 MiB workspace limit Nππ used 800 KiB at width 16, where the previous
planner rejected the request. Its largest relative difference from the
width-five result was 3.92 × 10⁻¹⁶. NN selected width five and used 1 MiB.

### Implication for the same diagonals at 640 modes

For the same Nππ spin plan each dense mode block would occupy 6.25 MiB.
The 72 blocks and eight full matrices during construction would use
1,250 MiB. The direct reductions at width 64 would use 1,656.25 MiB,
within the 2,048 MiB default. Previously, the 33 full paths and four heads
alone required 3,700 MiB. With the same four reduction matrices and eleven
pending exchanges, NN would fit at width 28 with 2,031.25 MiB of dense
temporaries. These are workspace estimates. Two endpoint cubes alone add
7.81 GiB and the propagators, endpoint mesons and other allocations also
contribute. A larger basis may require many more live exchanges. The
640-mode record size and the process peak still need a real 865 test.

## Moving nucleons and off-diagonal correlators on 860

We computed two separate 2 × 2 matrices on 1000a, using source 32,
origin 176 and separations 0 and 1. Both have total momentum zero.
R denotes the original rest operator. M includes a moving nucleon with
one unit of lattice momentum. Rows are sinks and columns are sources.
We evaluated RR, RM, MR and MM independently. No conjugation or averaging
between the two mixed entries was imposed.

| Channel | Rest operator R | Moving operator M |
| --- | --- | --- |
| NN, I = 0, T1p row 1 | N(0) N(0), embedding 1 | N(p) N(−p), embedding 2 |
| Nππ, I = 1/2, G1g row 1 | π(0) π(0) N(0) | π(p) π(0) N(−p), Iππ = 0 |

The CG projection selects ±x and ±y for this NN embedding and all six
signed unit axes for Nππ. Both use the complete projected operator.
We chose the smaller of the two tested moving NN couplings and kept
the pion pair in the same isospin channel as the original rest operator.
All operators use D0 spatial elementals and zero quark phasing.

### Full 384-mode costs

| Channel | Basis | Time for both separations | Peak RSS | Planned scratch | Fourth-order products per separation |
| --- | --- | ---: | ---: | ---: | ---: |
| NN | R only | 29.59 s | 3.90 GiB | 443.25 MiB | 12 |
| NN | R and M | 10 min 53 s | 14.19 GiB | 3,809.25 MiB | 286 |
| Nππ | R only | 2 min 50 s | 4.08 GiB | 452.25 MiB | 132 |
| Nππ | R and M | 3 h 51 min 41 s | 30.49 GiB | 16,434 MiB | 12,203 |

All four measurements used the new shared D0 calculation, 64-mode
panels, one OpenMP thread, a four-thread Accelerate limit and no
elemental prefetch. Each is a single fresh process on the same Mac.
Wall time includes planning, input, both samples and writing the SDB.
Peak RSS is the child high-water mark from wait4. Graph compilation,
elemental preparation and export are separate. One observation per run
cannot quantify timing variation.

The RR entries agreed exactly with the fresh single-operator controls.
The largest fractional changes from the previous ordered streaming
diagonals were 3.51 × 10⁻¹⁶ for NN and 2.39 × 10⁻¹⁵ for Nππ. The moving
and mixed entries at 384 modes have no separate Wick reference.

### Wick checks at 16 modes

All three calculations used exact 16-mode prefixes of the same spatial
records and the first 16 modes of the original light perambulators.
Materializing the small input databases once keeps the comparison from
being dominated by decoding the 384-mode D0 cubes. The earlier prefix
tests timed that decoding in each job. The NN Wick run used metanodes.
The Nππ run used ordinary Wick, as for the original rest test.

| Channel | Four-entry calculation | Wall (s) | Peak RSS (GiB) | Largest relative difference from Wick |
| --- | --- | ---: | ---: | ---: |
| NN | Wick | 3.690 | 0.664 | reference |
| NN | Ordered streaming | 0.846 | 0.064 | 4.15 × 10⁻¹⁵ |
| NN | Shared D0 | 0.580 | 0.061 | 3.82 × 10⁻¹⁵ |
| Nππ | Wick | 175.758 | 7.149 | reference |
| Nππ | Ordered streaming | 20.261 | 0.130 | 1.95 × 10⁻¹⁴ |
| Nππ | Shared D0 | 1.881 | 0.158 | 1.29 × 10⁻¹⁴ |

The test matches the complete SUNClass key to the requested NPoint,
then compares each finite, nonzero complex value using |C − W| / |W|.
The maxima cover eight samples per channel. The shared and ordered
calculations differed by at most 7.78 × 10⁻¹⁶ for NN and 1.59 × 10⁻¹⁴
for Nππ. The additional Nππ bookkeeping raised peak memory slightly
relative to the ordered version at this small mode count.

### Where the memory goes

NN kept 221 distinct two-line mode blocks and at most 91 open exchanges.
Nππ retained 6,792 dense spin blocks across 2,457 active paths and
closed 317 loops. Those blocks alone occupy 15,282 MiB at 384 modes.
A common next step is to process groups of source and sink momenta,
release expired blocks and measure the price of regenerating shared
paths. The 16,434 MiB figure includes the temporary path heads and
traversal buffers. The provider's spatial cubes are separate.

At 640 modes this same Nππ schedule would need about 44.6 GiB of
temporary storage and another 54.7 GiB for fourteen full spatial
cubes. That is already about 99 GiB before propagators and other
allocations. The earlier 2 GiB projections apply to the rest diagonals
only. There has been no 865 run.

### Preparing the moving records

Chroma generated the six nonzero momenta at storage times 208 and 209
from the first 384 saved eigenvectors. The existing zero-momentum SDBs
were reused. The two SUPERB measurements together took 42.23 minutes
and peaked at 38.33 GiB. These are one-time input costs. Both sets
of keys used sorted momentum lists because the legacy baryon writer
iterates over a sorted set and labels the output from the supplied list.
Independent sums with exp(+2πi p·x/32) from the raw MOD data checked
eight entries per momentum and time for each type, 112 per type in
total. Maximum absolute differences were 1.81 × 10⁻¹⁷ for baryons and
7.40 × 10⁻¹⁴ for mesons, rounded up.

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

Scaling the original untiled 384-mode process times by (640/384)⁴ gives about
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
   forward window and diagonal records. Extend the two measured 2 × 2 matrices
   to later times and more configurations.
   Compare both mode prefixes over several configurations. Validate a small
   mode prefix against Wick and a full-size subset against an independent
   schedule. Check phases, normalization, conjugate time orientation and
   wrap signs. Mode counts alone do not fix the physical smearing radius.
2. **Bound peak memory as the basis grows.** Measure the exchange
   lifetimes and spin demand on the larger map. Schedule key blocks against
   a byte budget and track the provider's cubes separately from the dense
   workspace. Check a larger time window for cache growth.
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
