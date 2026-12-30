# Three nucleons and the algebra of slot permutations

[Redstar source of this walkthrough](https://github.com/JeffersonLab/redstar/blob/997e5d4d52997066ae5c9d1e545e44ce72b71b61/docs/pfaffian_tritium.md) · [Exterior-product derivation](https://github.com/JeffersonLab/redstar/blob/997e5d4d52997066ae5c9d1e545e44ce72b71b61/docs/pfaffian_recurrence.md#nuclei-as-antisymmetric-endpoint-tensors)

Use `redstar_pfaffian_npt --slot-baryons` for the exact recurrence on
stored tensors. It works on a single baryon and up to four mesons in
total, two baryons at each end, or three baryons at each end. Only
the single-baryon case accepts mesons. The [two-leg contraction](https://github.com/JeffersonLab/redstar/blob/997e5d4d52997066ae5c9d1e545e44ce72b71b61/docs/pfaffian_baryons.md)
and [v3 map](https://github.com/JeffersonLab/redstar/blob/997e5d4d52997066ae5c9d1e545e44ce72b71b61/docs/corr_pfaffian.md) are shared with the earlier evaluation.
For three baryons `--recur-baryons` also selects slot projection.

A separate `--alternating-tritium` option exploits additional properties
of the rest D0 tritium operator. It changes nearly alternating mode
tensors in one part of the calculation. The XML report gives the size
of that change. Use the general recurrence when the stored entries must
be preserved exactly.

## Two distinct permutation operations

**Permute whole baryons.** The input has one rest G1g row-1 diagonal.
At each endpoint two D0 nucleons couple to T1p, followed by the third
nucleon to G1g. The supplied key has 2I = 1, 2I_z = +1 and 3Y = 9.
Here p and n denote the two isospin projections and the subscript
denotes the row. Keep the isospin projection in the label even when
both quarks ultimately use the same light perambulator.

Exchanging two complete baryons moves three Grassmann fields across
three others. Its sign is (−1)⁹. Sorting by vertex and original slot
flavors lets the compiler combine equal endpoint products with this sign.
A repeated identical odd operator at the same endpoint vanishes. The
permutation from the original field word into tensor order includes
this sign once, even when the word interleaves source and sink fields.

In this key the six factors at each end include two with p₁, p₁, n₂.
That removes 20 of the 36 joined factor pairs. The remaining 16 are
equivalent after ordering p₁, p₂, n₁ at each end. Their signed weights
give one determinant layout with five u and four d lines. Instead of
visiting 36 × 5! × 4! = 103,680 assignments separately, the compiler
visits 2,880. It binds allowed u and d lines to l only after matching
the original flavors.

**Permute equal-flavor slots inside a baryon.** For a vertex v, let Gᵥ
permute just its identical-flavor slots. Form the unnormalized tensor

    B′ᵥ(x) = Σ_(σ in Gᵥ) sign(σ) Bᵥ(σ x).

Each coordinate x includes both spin and mode. For duu this uses the
identity and the swap of slots 2 and 3. For uuu it uses all six
permutations. The subtraction is performed on the actual entries,
so this step makes no assumption about the symmetry of Bᵥ.

A wiring and all its independent local relabelings now give one
contraction of the projected tensors. To select a representative,
require increasing destinations within each equal-flavor sink group
and increasing inverse images within each equal-flavor source group.
The two conditions fix a unique matching for each table of link
multiplicities. If r identical lines join the same two vertices,
permuting them simultaneously at the two ends leaves the wiring fixed.
The product of the local sums has consequently counted it r! times.
Divide by the product of these factorials. This stabilizer correction
is necessary even for an ordinary direct nucleon.

The tritium group has 2⁶ = 64 elements. Its orbit sizes give an
independent count of all allowed assignments.

| Stabilizer | Assignments per orbit | Representatives | Assignments |
| ---: | ---: | ---: | ---: |
| 8 | 8 | 4 | 32 |
| 4 | 16 | 18 | 288 |
| 2 | 32 | 30 | 960 |
| 1 | 64 | 25 | 1,600 |
| **Total** | | **77** | **2,880** |

The same projection applies to a baryon with meson insertions. The
meson labels remain fixed. The earlier all-rest Kanoni NN diagonal
goes from 36 weighted products to 4 and from 20 two-leg reductions to 6.
Nππ goes from 364 products to 115 and from 134 reductions to 50.
An individual projected product can contain several original diagrams.
The [176-diagram identity](https://github.com/JeffersonLab/redstar/blob/997e5d4d52997066ae5c9d1e545e44ce72b71b61/docs/pfaffian_baryons.md#a-further-symmetry-of-the-d0-operator)
uses an additional mode symmetry and counts unprojected diagrams.

## Contracting the 77 networks

At a fixed sample, absorb each perambulator into its sink tensor for
each requested source spin triple. Cache the result by sink, line
labels and source spins. A column of the table below refers to a source
baryon. The numbers 300, 210 and 111 indicate how one sink distributes
its three quarks among those columns, in any order.

| Sink rows | Assignments | Representatives | Numerical closure |
| --- | ---: | ---: | --- |
| 300, 300, 300 | 16 | 2 | Three direct scalar products |
| 300, 210, 210 | 336 | 16 | A scalar and an exchange trace |
| 210, 210, 210 | 576 | 16 | Trace of three two-leg reductions |
| 210, 210, 111 | 1,632 | 38 | Two effective lines between the remaining baryons |
| 111, 111, 111 | 320 | 5 | Complete bipartite network K₃,₃ |

A double edge leaves a matrix after summing its two common indices.
In the fourth row two such matrices connect the remaining pair of
baryons, with one bare line. This gives another two-leg contraction.
All four of the first rows have leading mode cost O(N⁴) per spin
combination. They use the same original tensors in both evaluators.

### The complete network

Here every sink sends exactly one quark to each source. Pick a perfect
matching, for example the diagonal. Sum the matched index in each
pair. Each of the three rank-four results has two links to each of
the other results. Group the two links into one index of size N²
and evaluate tr(A B C) using a matrix product and a bilinear dot.
Prepared source phases are already included. No Hermitian transpose
is taken. The leading product costs N⁶ complex multiply-adds.

The DataLib triangle kernel in `pfaffian_baryon_triangle.h`
holds a middle matrix and forms panels of the other two. At 128 modes
the algorithm needs 4 GiB for that matrix, two 512 MiB panels and a
32 MiB packing buffer, excluding the input tensors and BLAS workspace.
The tritium key requires five such networks and 27 assignments of
source spin triples per network, or **135** leading products per sample.

### An optional D0 projection

For the unshifted nucleon the ideal color determinant is alternating
under any permutation of the three mode indices. For the complete
networks only, the second evaluator takes the alternating part of a
reference projected spin block at each endpoint. It checks each entry
of every spin block against its signed integral multiple of that
reference. It rejects a maximum residual at or above 10⁻¹¹ relative
to the largest reference entry at that end. This threshold is an
implementation choice for this experiment. The residual measures
tensor agreement and gives no relative error bound for a correlator
with cancellations.

Label each edge by 2s+t, with sink spin s and source spin t in {0,1}.
A 3 × 3 array of these labels determines the nine propagator blocks.
Sort under whole row and column permutations, keeping the product
of their parities. Each row swap permutes the slots of three source
tensors and similarly for columns. An odd symmetry of a word kills it.
The projected tritium sum leaves 171 signed words.

    a b f
    c d g
    h m e

Only the four labels a,b,c,d enter the expensive contraction of the
top-left square. The other five lines touch the final sink or source
and can be included when closing the square. Choose equivalent orders
of the words to share as many four-label products as possible.
This case needs **seven** N⁶ products and 34 grouped N⁵ closures.
At 128 modes a full matrix of size N² × N² requires 4 GiB in complex
double precision. Keep the right panel for 16 external modes and
sweep the left in groups of eight. Close each tile into the remaining
three-index tensors immediately. This uses 1,728 MiB of dense scratch
arrays at the largest step of this plan, excluding the inputs, allocator
and BLAS workspace. A high-water measurement of the process includes
those other allocations.

For each square the tiled form executes 128 multiplies of shape
1024 × 2048 × 16384 (rows, columns, inner dimension). Rebuilding
the left panel for eight right panels increases the N⁵ work. At
N = 128 the leading complex multiply-add count is 7N⁶ + 97N⁵,
versus 7N⁶ + 48N⁵ for three full matrices. At other sizes the
number of right panels is ⌈N/16⌉. Every retained mode block is dense.

## Replay and interpretation

For Kanoni set KANONI_DATA_DIR, REDSTAR_BIN, DATALIB_BIN and EXPORTER
as in the [baryon replay](https://github.com/JeffersonLab/redstar/blob/997e5d4d52997066ae5c9d1e545e44ce72b71b61/docs/pfaffian_baryons.md#replay-on-kanoni). Set
TRITIUM to the nonempty v14 tritium.000_G1g.xml. Its three all-rest D0
operators omit phasings. The driver inserts the zero phasing at each
missing occurrence and preserves the original coupling tree.

```sh
export OMP_NUM_THREADS=1 OMP_DYNAMIC=false VECLIB_MAXIMUM_THREADS=4
export NPT_PREFETCH_ELEMENTALS=false NPT_USE_METANODES=true
export NPT_BATCH_SIZE=1 NPT_BATCH_PREFETCH_SIZE=0
python3 -B docs/roper/run_pfaffian.py --redstar-bin "$REDSTAR_BIN" \
  --dbutil "$DATALIB_BIN/dbutil" --exporter "$EXPORTER" \
  --tritium "$TRITIUM" --factor-endpoints --output tritium-kanoni
```

For a prepared v14 numerical input choose one command and fresh output
paths. The second command requires the nearly alternating D0 inputs.

```sh
redstar_pfaffian_npt --slot-baryons pfaff.ini.xml exact.out.xml
redstar_pfaffian_npt --alternating-tritium projected.ini.xml projected.out.xml
```

Use the same graph key, mode prefix, light propagator and baryon SDBs
for each comparison. The 20³ runs use source 32 with origin 176, so
storage times 208 and 209 cover separations 0 and 1. The projected
method rejects the Kanoni tensor defect. Use the general recurrence
for that data. All results concern a single configuration. No Chroma
contraction task, map format or inversion changed.

## Measured rest diagonal

The 20³ × 256 test covers configuration 1000, one key and two complex
samples at a fixed source. The supplied name is tritium. The positive
2I_z in the XML corresponds to ppn in the convention used here.
All entries below give process wall time and peak resident memory
including numerical planning and I/O. Map generation is separate.

| Modes | Exact slot recurrence | Conventional Wick | Largest relative difference |
| ---: | ---: | ---: | ---: |
| 4 | 0.575 s / 308.5 MiB | 12.362 s / 1,052.9 MiB | 1.76e-15 |
| 8 | 0.600 s / 309.3 MiB | 13.875 s / 1,121.9 MiB | 1.84e-15 |
| 12 | 0.791 s / 311.7 MiB | 17.448 s / 1,452.9 MiB | 5.31e-15 |
| 16 | 1.031 s / 315.1 MiB | 33.658 s / 2,004.3 MiB | 1.03e-15 |
| 24 | 3.363 s / 354.4 MiB | 205.638 s / 5,789.4 MiB | 8.22e-15 |

The 24-mode metanode queue had 18 live rank-four temporaries at its
peak. With the same queue and even one dense complex-double spin
block per tensor, these alone would require 72 GiB at 128 modes.
This exceeds the 64 GiB host. The conventional Wick run stopped at
24 modes. On that prefix the D0 projection changed the result of the
exact recurrence by at most 7.98e-18 relative and took 1.00 s / 342 MiB.

At 128 modes a separate graph reader took the signed sums of the 6,488
stored v4 weights, reversed all nine lines and swapped the endpoints.
Both readers used the same D0 projection and tiled square kernel.
The largest input defect was 2.31e-14. The two results agreed to
2.71e-14 relative difference and the five complete networks alone
agreed to 4.74e-15. The complete networks contribute only 1.77e-6
and 8.55e-6 of the total magnitude, respectively.

| 128-mode D0 run | Wall time | Peak RSS |
| --- | ---: | ---: |
| Instrumented v3 Pfaffian | 1,659.55 s | 3.23 GiB |
| Instrumented v4 Wick graph, reversed | 1,662.99 s | 3.25 GiB |
| Installed Redstar v3 | 2,229.98 s | 4.22 GiB |

These are single measurements under comparable system load. Earlier
full-mode timings varied greatly under memory pressure. The instrumented
pair links the same square object. The installed Redstar build uses
the SuperBBLAS CBLAS interface with a different Accelerate entry point
and reproduced the instrumented v3 values exactly. The 128-mode test
compares the map algebra under the D0 projection. The conventional
128-mode Wick time and peak RSS remain unmeasured.
