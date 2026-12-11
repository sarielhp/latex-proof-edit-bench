# Proof-editing ranking

[Ranked by Astra](https://sarielhp.github.io/latex-proof-edit-bench/ranking.html#sorting) · [Ranked by Opus](https://sarielhp.github.io/latex-proof-edit-bench/ranking.html?grader=opus#sorting) · [Tests](TESTS.md) · [Models](MODELS.md) · [Coverage](#how-far-the-ranking-reaches) · [Per-case scores](opus-grading.md#rankings-by-case) · [CSV](results/scores.csv) · [Reproduce the ranking](results/README.md#reproduce-the-tables)

> [!NOTE]
> **Scope.** This initial benchmark tests one proof at a time. It does not yet cover rewriting a long, complex argument that spans several interdependent lemmas and theorems. If there’s enough interest, we’ll add such cases.

## Six matched edits

**Astra 6.3 high and Sol 6.2 medium earned 60/60 from both graders.** Sol low and high each finished one point behind under Astra and tied for first under Opus.

GPT-6.3 Astra helped design the tests and supplied the primary grades through Codex, so its editorial preferences may affect the results. Across the 21 settings below, the two rankings have a Spearman correlation of **0.86** using average ranks for ties. Opus high independently agreed on [160 of 179 pass decisions](opus-grading.md) across all trials.

December 2026 · 21 settings with complete results · 6 edits per setting. **Rank is determined by total points out of 60.** Equal totals share a rank. Pass counts show how often the model met the full editing brief. Astra 6.3 and Opus high graded the edits independently. Both are AI graders. A mathematical gap earns zero. A correct proof can still fail if it leaves the requested reorganization undone.

| Astra rank | Model and effort | Astra passes | Astra points | Opus rank | Opus passes | Opus points |
|---:|:---|---:|---:|---:|---:|---:|
| 1 | Astra 6.3 high | 6/6 | 60 | 1 | 6/6 | 60 |
| 1 | Sol 6.2 medium | 6/6 | 60 | 1 | 6/6 | 60 |
| 3 | Sol 6.2 high | 6/6 | 59 | 1 | 6/6 | 60 |
| 3 | Sol 6.2 low | 6/6 | 59 | 1 | 6/6 | 60 |
| 5 | Astra 6.3 low | 5/6 | 50 | 11 | 5/6 | 50 |
| 5 | Carbon medium | 6/6 | 50 | 1 | 6/6 | 60 |
| 7 | Carbon high | 6/6 | 49 | 7 | 6/6 | 59 |
| 7 | Neon high | 6/6 | 49 | 8 | 6/6 | 58 |
| 9 | Opus high | 5/6 | 47.5 | 10 | 6/6 | 57.5 |
| 10 | Fable high | 1/6 | 44 | 1 | 6/6 | 60 |
| 11 | Astra 6.2 high | 4/6 | 40 | 12 | 4/6 | 40 |
| 12 | Hydrogen xhigh | 4/6 | 39 | 8 | 6/6 | 58 |
| 13 | Hydrogen high | 4/6 | 33 | 12 | 4/6 | 40 |
| 14 | Astra 6.2 low | 3/6 | 30 | 15 | 3/6 | 30 |
| 14 | Astra 6.2 medium | 3/6 | 30 | 15 | 3/6 | 30 |
| 16 | Hydrogen low | 3/6 | 28 | 19 | 2/6 | 20 |
| 16 | Kimi K3.1 Pro high | 3/6 | 28 | 19 | 2/6 | 20 |
| 18 | Terra 6.1 high | 3/6 | 26 | 19 | 2/6 | 20 |
| 19 | Hydrogen medium | 2/6 | 25 | 15 | 3/6 | 30 |
| 20 | Ember max | 3/6 | 24 | 15 | 3/6 | 30 |
| 21 | Opus medium | 2/6 | 22.5 | 14 | 4/6 | 39.5 |


The six edits cover [sampling](cases/sampling), [geometry](cases/ordered-shortcut), [graph cuts](cases/crossing-cuts), and **three attempts on the same [tree manuscript](cases/conditioned-trees)**. Seven settings have [partial coverage](#how-far-the-ranking-reaches). The [projection audit](ranking.md#astra-63-and-sol-on-five-shared-manuscripts) is a separate challenge.

**Why Fable ranks 10th under Astra and joint 1st under Opus.** Both graders accepted the mathematics in all six proofs. Astra gave Fable 9 on sampling and 7 on each of the other five edits. Those five earned 2/4 for structure, below the 3/4 pass threshold. Opus gave every edit 10. [Compare the reviews](opus-grading.md#pass-decisions-that-changed)

**Ranking method.** We switched from counting passes first to ranking by points after reviewing these results. The original rule put Fable last because it passed once. Points retain partial credit for correct but incomplete rewrites. The individual grades and pass thresholds are the same under both rules. [Original comparison](https://github.com/sarielhp/latex-proof-edit-bench/blob/8c8f5842860722e1707fb98f55a9228ff20382b4/ranking.md)


[Download all anonymous model proofs and a blank grading ballot](results/blind-review.zip). Each case folder contains the frozen brief, manuscript and rubric. Each submission folder contains the original returned text, the evaluated LaTeX and a PDF when compilation succeeded. For mechanically repaired proofs it also contains the extracted original and a repair note. The ballot uses the same anonymous IDs as the trial records.

First-person judgments below refer to the primary Codex review. Some identities were inferable from timing or trial order. Opus high received anonymous candidates without the primary grades. The initial comparisons use one attempt per selected engine on the same frozen draft within each tier. The repeated Astra comparisons use three attempts per setting per manuscript, with an additional explicitly prompted tree edit. The sampling pilot is the common comparison. The geometry challenge tests the sampling passers, and the single-witness diagnostic tests the engines that failed sampling. Each table ranks its own participants. A shared rank is a tie.

**Astra 6.2 medium and high shared first place on the original three proofs.** In a separate A/B reading I preferred high on geometry: it uses the reversed projections to rule out a zero denominator, so the proof skips an impossible case. I called the other two pairs ties. That is a small editorial preference from one comparison, with no observed score advantage from high effort. [Geometry ballot](results/ordered-shortcut/duels/f5e8834e74e11067/ballot.json)

## How far the ranking reaches

There are 179 graded submissions from 28 model and effort settings. This total includes one separate tree trial that used an explicit output budget on the same Qwen model. All 28 settings edited the same sampling proof, 24 edited geometry, 22 edited graph cuts, and 21 returned all three tree edits as well. Earlier performance influenced which models advanced, so averaging all available scores would reward some settings for receiving easier manuscripts. The four-case comparison below uses the standard budgets. Each cell counts passes by the primary grader and by Opus high, in that order. A dash means the setting did not attempt that manuscript. [Per-case scores, proofs and reasons](opus-grading.md)

| Model settings with the same pass results | Sampling (1) | Geometry (1) | Graph cuts (1) | Trees (3) |
|---|---|---|---|---|
| Sol low, medium, high | 1/1 | 1/1 | 1/1 | 3/3 |
| Astra 6.3 high | 1/1 | 1/1 | 1/1 | 3/3 |
| Astra 6.3 low | 1/1 | 1/1 | 1/1 | 2/2 |
| Astra 6.2 high, Hydrogen high | 1/1 | 1/1 | 1/1 | 1/1 |
| Astra 6.2 low, medium | 1/1 | 1/1 | 1/1 | 0/0 |
| Hydrogen xhigh | 1/1 | 0/1 | 1/1 | 2/3 |
| Hydrogen medium | 1/1 | 0/1 | 1/1 | 0/0 |
| Hydrogen low | 1/1 | 1/0 | 1/1 | 0/0 |
| Terra high | 1/0 | 1/1 | 1/1 | 0/0 |
| Kimi K3.1 Pro high | 1/1 | 1/0 | 1/1 | 0/0 |
| Carbon medium | 1/1 | 1/1 | 1/1 | 3/3 |
| Carbon high | 1/1 | 1/1 | 1/1 | 3/3 |
| Neon high | 1/1 | 1/1 | 1/1 | 3/3 |
| Opus high | 1/1 | 1/1 | 0/1 | 3/3 |
| Qwen4 35B high | 1/1 | 1/1 | 1/1 | 0/0 (2 returned) |
| GLM 5.3 high, GLM 5.4 high | 1/1 | 0/1 | — | — |
| Qwen4 Max high | 0/1 | — | — | — |
| Fable high | 1/1 | 0/1 | 0/1 | 0/3 |
| Opus medium | 1/1 | 1/1 | 0/0 | 0/2 |
| Ember max | 1/1 | 1/1 | 1/1 | 0/0 |
| DeepSeek 1017, Nemotron Super, Qwen3.8 27B | 0/0 (math) | — | — | — |

Sol low passed every edit it received under both graders, including the projection audit. The hard-edit follow-up below adds the missing evidence for Carbon, Neon and Opus. The two Astra 6.2 settings with broader coverage each passed 12/12 on four additional manuscripts under both graders. Only the original tree manuscript separated them, by one pass in three attempts. The easier single-witness diagnostic and the explicitly prompted tree follow-up have separate tables below. Default-effort Fable and default-effort GLM 5.3 are configured profiles with no submissions.


## Astra 6.3 and Sol on five shared manuscripts

The comparison uses all five manuscripts previously given to Sol low. Each setting edited sampling, geometry and graph cuts once and conditioned trees three times. The seventh edit was the projection audit. Both graders scored each returned proof. Sol medium and high have six shared attempts each.

| Setting | Passes on six core edits, primary / Opus | Core points out of 60, primary / Opus | Projection audit out of 10, primary / Opus |
|---|---:|---:|---:|
| Astra 6.3 high | 6 of 6 each | 60 / 60 | 10 / 10 |
| Astra 6.3 low | 5 of 6 each | 50 / 50 | 10 / 10 |
| Sol low | 6 of 6 each | 59 / 60 | 10 / 10 |
| Sol medium | 6 of 6 each | 60 / 60 | — |
| Sol high | 6 of 6 each | 59 / 60 | — |

Astra 6.3 high and Sol low passed all seven under both graders. The primary grader preferred Astra’s geometry edit by one point. Opus gave both settings 70/70. One tree attempt accounts for the entire difference between Astra 6.3 high and low. [Astra high trial](results/astra63-suite-high/plan.json) · [Astra low trial](results/astra63-suite-low/plan.json) · [Geometry proofs](opus-grading.md#ordered-shortcut) · [Projection audit proofs](opus-grading.md#projection-audit)

## GPT-6.3-Astra high and low on conditioned trees

Both graders agreed on all six GPT-6.3-Astra edits of the frozen conditioned-tree manuscript. High passed all three, with a mean runtime of 36.7 seconds. Low passed two of three, averaging 29.1 seconds. Its second attempt derived the correct conditional determinant but omitted the exchange argument needed to show that every optimal tree spans each cost prefix. The earlier GPT-6.2-Astra high passed one of three, and low and medium each passed zero of three. The new low-effort trials were added after the primary reviewer graded 6.3 high. Timing and run order made model identities inferable in some reviews. [The missed converse](results/astra63-low-trees/review/28eda1909f7d465a/proof.tex) · [A passing low-effort proof](results/astra63-low-trees/review/f231faaa0c2d2118/proof.tex) · [Low-effort trial design](results/astra63-low-trees/DESIGN.md)

GPT-6.2-Astra and GPT-6.3-Astra both cost $8 per million uncached input tokens, $0.40 per million cached input tokens and $40 per million output tokens at standard short-context API rates. The saved CLI records provide elapsed times but no billable token counts for these attempts. [OpenAI pricing announcement](https://openai.com/index/introducing-gpt-6-3-astra/)

| Astra setting | Tree scores /10, primary | Tree scores /10, Opus | Passes out of three, primary / Opus |
|---|---:|---:|---:|
| 6.3 high | 10, 10, 10 | 10, 10, 10 | 3 / 3 |
| 6.3 low | 10, 0, 10 | 10, 0, 10 | 2 / 2 |
| 6.2 high | 10, 0, 0 | 10, 0, 0 | 1 / 1 |
| 6.2 medium | 0, 0, 0 | 0, 0, 0 | 0 / 0 |
| 6.2 low | 0, 0, 0 | 0, 0, 0 | 0 / 0 |

Each row gives three fresh attempts on the same manuscript, in attempt order. [Trial design](results/astra63-trees/DESIGN.md) · [Proofs and both graders’ reasons](opus-grading.md#conditioned-trees)

## Qwen4 35B high and Kimi K3.1 Pro high

Qwen4 35B high used the same Lumen route as its earlier submissions. Its graph-cut edit recovered the independently chosen cuts for unequal slab widths. Both graders passed it. Kimi used its existing 10/10 graph-cut proof and returned three new tree edits on OpenCode Go. All three Kimi edits relied on Kruskal without deriving the prefix property for every optimal tree. Both graders failed all three.

Two Qwen tree submissions gave wrong conditional probabilities. One ignores excluded edges when constructing its conditional kernel. For two parallel unit edges, excluding one makes the other certain, but the proposed kernel gives probability 1/2. Another assigns a mandatory edge of activity two an inclusion probability of 1/2 before any conditioning.

| Setting | Graph cuts out of 10, primary / Opus | Tree scores in attempt order, primary / Opus | Rank on six core edits, primary / Opus |
|---|---:|---|---:|
| Qwen4 35B high | 8 / 9 | unavailable, 0, 0 / unavailable, 0, 0 | incomplete |
| Kimi K3.1 Pro high | 10 / 10 | 0, 0, 0 / 0, 0, 0 | 16 / 19 |

The ranking compares 21 settings with six returned core edits. Three attempts use the same tree manuscript. Rank uses the sum of all six scores. The primary reviewer could infer some identities from timing and single-model runs. Opus received anonymous proofs independently.

The standard-budget Qwen tree slot that produced no proof exhausted the OpenCode limit on three calls. Each call ended after three 32,000-token reasoning segments with zero answer tokens. It has no mathematical score. The separate maximum-budget trial requested 262,144 output tokens and allowed 1,800 seconds. It produced a compilable proof in 401 seconds. Both graders scored it 0/10. Its mixed-event formula assigns probability one to excluding a mandatory edge. The larger allowance produced an answer on this attempt, but the comparison also changed the deadline and used a fresh draw. The elapsed time was within the original 600 seconds. [Maximum-budget proof](results/qwen-max-output-trees/review/9ba62d9801c122c1/proof.tex)

Hydrogen high and Qwen4-35B-A3B high both passed sampling, geometry and graph cuts. Across those three manuscripts Hydrogen scored 25/30 from the primary grader and 30/30 from Opus, against Qwen’s 24/30 and 29/30. Hydrogen passed one of three tree attempts. Both graders failed both returned standard-budget Qwen tree proofs and its separate maximum-budget proof. This favors Hydrogen high for these editing tasks. The hard-case evidence comes from one repeated manuscript.

[Qwen and Kimi trial design](results/qk-cuts/DESIGN.md) · [Maximum-budget design](results/qwen-max-output-trees/DESIGN.md) · [Tree proofs and both grades](opus-grading.md#conditioned-trees)

## Fable high, Opus medium and Ember max on hard edits

Each model received the same frozen graph-cut proof once and the same conditioned-tree proof three times. All twelve responses compiled as submitted within the 600-second deadline on their authenticated routes. Ember used OpenCode Go at max throughout. Four initial Go calls returned a routing error before generating text. Loading the existing Go credential restored the original model selector. The primary reviewer used anonymous proof IDs, but timings and runner diagnostics revealed some identities. Opus high received the anonymous proofs independently.

On graph cuts, both graders passed Ember and found the same mathematical gap in Opus medium. Its proof says a union and an intersection cannot both separate an edge. Taking both input sets to be the same singleton endpoint disproves that claim. Fable's graph-cut argument was correct. Its breakpoint list reproves a stronger statement than the final integration requires. The primary reviewer gave it 7/10 for the edit and Opus gave it 10/10.

Fable proved on all three tree attempts that every optimum spans each cost prefix. The primary reviewer gave each 7/10 because the edits still developed unnecessary machinery, including extra pivot criteria and repeated component or rank calculations. Both graders found the converse missing from all three Ember proofs. On Opus medium's second tree attempt, the graders differed about whether citing the characterization of all minimum trees as greedy outputs met the obligation. Opus accepted the citation. The primary reviewer required the same explicit argument used throughout the earlier tree trials.

| Model | Graph cuts /10, primary / Opus | Tree scores /10, primary | Tree scores /10, Opus | Tree passes of three, primary / Opus |
|---|---:|---:|---:|---:|
| Fable high | 7 / 10 | 7, 7, 7 | 10, 10, 10 | 0/3 |
| Opus medium | 0 / 0 | 7, 0, 0 | 10, 10, 0 | 0/2 |
| Ember max | 8 / 10 | 0, 0, 0 | 0, 0, 0 | 0/0 |

Tree scores follow attempt order. [Graph-cut proofs and grades](opus-grading.md#crossing-cuts) · [Tree proofs and grades](opus-grading.md#conditioned-trees) · [Trial design](results/extra-cuts/DESIGN.md)

## Hard edits on previously untested models

Opus high, Neon high, Carbon medium and Carbon high each received one graph-cut edit and three conditioned-tree edits. Those four settings, Hydrogen xhigh and Sol low also received one projection audit. Each of the six was new to this last manuscript. The prompts, references, rubrics and preambles matched the earlier trials. I scored anonymous submissions using shuffled identifiers before reading their independent grades. I could identify the Sol audit from its retry and the delayed Carbon submissions from timeout diagnostics. Opus high graded each compiled proof without seeing the model or previous score. [Audit design and prompt](results/hard-followup-audit/suite/cases/projection-audit/prompt.txt) · [Tree design](results/hard-followup-trees/DESIGN.md) · [Graph-cut design](results/hard-followup-cuts/DESIGN.md)

**Hydrogen xhigh passed the projection audit in 243 seconds.** It reconstructed the sign of each missing cycle product with one determinant probe, proved that eight labels were necessary, and produced two rational projections on the same eight labels. I checked both matrices with exact rational arithmetic. All 93 principal minors of orders zero through three agree, and the probabilities on the specified four labels are 0 and 1/64. I scored the edit 8/10 for repeating the spanning-forest reasoning. Opus scored it 9/10. Sol low earned 10/10 from both graders in 34 seconds. [Hydrogen proof](results/hard-followup-audit/review/2195b1d2e2306aa4/proof.tex) · [Sol proof](results/hard-followup-audit/review/314f1a7de31c6218/proof.tex)

Both graders passed Neon high and Carbon high on the audit. Both failed Carbon medium. It tried to shorten a cycle by replacing one vertex with another, which preserves its length. Its proof therefore left open whether a smaller counterexample exists. [Carbon medium proof](results/hard-followup-audit/review/924d20c319642a0f/proof.tex)

Surrounding commentary carries no penalty. For a verified mechanical LaTeX repair the harness deducts 0.5 points once from each grader’s total. Both affected proofs now compile and pass. Each received 7.5/10 from the primary reviewer and 9.5/10 from Opus. For Opus high’s second tree proof, ten emphasis headings ended with a Markdown asterisk where the LaTeX command needed a closing brace. For Opus medium’s geometry proof, the clamped projection formula needed two correctly escaped delimiters. The primary reviewer also reconsidered Opus high’s third tree proof after reading its independent grade. Its later rank-zero paragraph covers the empty graph, so it passes. The two graders still differ on the structure of Opus high’s projection audit and graph-cut edit. The primary reviewer gave each 7/10 and Opus passed both. [Original tree](results/hard-followup-trees/review/2f831aa9e38b3095/submitted.tex) · [Repaired tree](results/hard-followup-trees/review/2f831aa9e38b3095/proof.tex) · [Original geometry](results/opus-medium-geometry/review/b968c2ed2cd1cc32/submitted.tex) · [Repaired geometry](results/opus-medium-geometry/review/b968c2ed2cd1cc32/proof.tex)

Three original tree calls reached the 600-second limit without a proof. Carbon medium attempt 2 and Carbon high attempts 1 and 2 returned on their first retries, in 473, 535 and 584 seconds respectively. All three used the original deadline. The pass counts describe the returned proofs. On the first call alone Carbon medium returned two of three tree proofs and Carbon high returned one of three. Neon high and Sol low each returned all three on their first calls.

Each pair below gives the primary result followed by Opus high’s. Hydrogen xhigh and Sol low use their saved graph-cut and tree results. Times are observed model latency.

| Model | Graph cuts /10 | Tree passes of 3 | Projection audit /10 | Audit time |
|---|---:|---:|---:|---:|
| Carbon medium | 8 / 10 | 3/3 | 0 / 0 | 456 s |
| Carbon high | 8 / 10 | 3/3 | 8 / 10 | 465 s |
| Neon high | 8 / 10 | 3/3 | 8 / 9 | 266 s |
| Opus high | 7 / 10 | 3/3 | 7 / 9 | 303 s |
| Hydrogen xhigh | 8 / 10 | 2/3 | 8 / 9 | 243 s |
| Sol low | 10 / 10 | 3/3 | 10 / 10 | 34 s |

## Independent Opus high ranking

In the initial independent comparison, Opus reviewed 82 compiled submissions with model identities and earlier scores withheld. It changed 29 total scores, promoted four edits to passing, and failed two earlier passes. It matched all 30 expected control verdicts. Those historical totals used the original format gate. The current comparison regrades the proof inside each response and ignores surrounding commentary. Full per-case rankings, proof files, and both written reasons appear in the [independent comparison](opus-grading.md).

Opus gave Hydrogen high 10/10 on sampling, geometry and graph cuts, against my 9/8/8. In that cohort it gave 14 of 15 geometry submissions full marks. It accepted the longer case analyses by Fable high and the two GLM high profiles, and required two additional justifications for Kimi's crossing calculation. On the easy sampling task it penalized Nemotron for omitting the explanation of disjointness behind the probability product. The manuscript assumes disjointness explicitly, so I judge this a clarity issue and retain my original pass. [Kimi grade](results/ordered-shortcut/judges/opus-high/e963bb93d82ad0d4.json) · [Nemotron proof](results/sampling-single/review/cc4ded026978703e/proof.tex) · [Nemotron grade](results/sampling-single/judges/opus-high/cc4ded026978703e.json)

## Astra low and Sol high

These follow-ups used byte-identical briefs, manuscripts, references, rubrics and model prompts from the original comparisons. On sampling, geometry and graph cuts, Astra low scored 10/10 from both graders. Sol high scored 10/10 on each from Opus and 10/9/10 from me. Each setting submitted once per case. On the conditioned-tree case, each setting submitted three fresh edits. Both graders independently gave the following pass counts.

| Setting | Conditioned-tree passes | Scores out of 10 in attempt order |
|---|---:|---|
| GPT-6.2 Sol high | 3/3 | 10, 10, 10 |
| GPT-6.2 Astra high | 1/3 | 10, 0, 0 |
| GPT-6.2 Astra medium | 0/3 | 0, 0, 0 |
| GPT-6.2 Astra low | 0/3 | 0, 0, 0 |

Every Sol high attempt justified why an arbitrary optimum spans every cost prefix. One used an edge exchange, and two expressed cost as a sum over prefix counts. Astra low derived the conditional kernel and its rank each time, but only justified which trees the greedy procedure can produce. Three repeats measure consistency on this manuscript. [Proofs, raw responses and both grades](opus-grading.md#conditioned-trees)

## Sol low and medium follow-up

Each setting used the same frozen materials as Sol high. There was one submission on each of sampling, geometry and graph cuts, followed by three submissions per setting on the original conditioned-tree manuscript. My grades were recorded under shuffled identifiers. Opus received individual anonymous proofs with the rubric and reference. [Selection and pass criterion](results/sol-effort/DESIGN.md) · [Tree trial](results/sol-effort-trees/DESIGN.md)

| Sol effort | Sampling /10 | Geometry /10 | Graph cuts /10 | Tree scores /10 in attempt order | Mean edit time across six calls |
|---|---:|---:|---:|---|---:|
| Low | 10 | 9 | 10 | 10, 10, 10 | 27 s |
| Medium | 10 | 10 | 10 | 10, 10, 10 | 34 s |
| High | 10 | 9 | 10 | 10, 10, 10 | 47 s |

These are the primary reviewer scores. Opus high gave 10/10 to all 18 Sol submissions across the three effort settings. Every new Sol tree edit supplied the missing converse, by either an exchange or a telescoping cost formula. The timing includes three repetitions on that one manuscript. Across the three distinct shared edits alone, Sol low averaged 19 s, Sol medium 20 s, Sol high 26 s and Hydrogen high 75 s. Runtimes were measured through each provider CLI. The comparison did not meter per-proof cost. [Per-case rankings and written grades](opus-grading.md)

## Terra high, Hydrogen high and Sol low

Terra high made one fresh edit each on sampling, geometry and graph cuts and three on conditioned trees. Hydrogen high already had one submission on each common case and made three new tree edits. The primary grader knew the model for these single-engine follow-ups. Opus received anonymous proofs with the same rubric and reference. [Terra design](results/terra-high/DESIGN.md) · [Hydrogen design](results/hydrogen-trees/DESIGN.md) · [All scores and rationales](opus-grading.md)

| Model | Primary scores on sampling / geometry / graph cuts | Opus scores in the same order | Tree passes by both graders | Mean seconds per shared edit | Mean seconds per tree edit |
|---|---|---|---:|---:|---:|
| Sol low | 10 / 9 / 10 | 10 / 10 / 10 | 3/3 | 19 | 35 |
| Sol medium | 10 / 10 / 10 | 10 / 10 / 10 | 3/3 | 20 | 48 |
| Sol high | 10 / 9 / 10 | 10 / 10 / 10 | 3/3 | 26 | 67 |
| Terra high | 8 / 8 / 10 | 0 / 10 / 10 | 0/3 | 19 | 39 |
| Hydrogen high | 9 / 8 / 8 | 10 / 10 / 10 | 1/3 | 75 | 156 |

All three Terra tree submissions derived the signed update but invoked Kruskal without proving that every optimum spans each cost prefix. Hydrogen supplied this converse. Two Hydrogen submissions then made errors in identifying which edge subsets form trees: counting the right number of edges in a block still permits a cycle. Its third attempt passed. On sampling, the graders disagreed on whether Terra had explained the independent conflict factor.

As of December 11, 2026, standard paid API rates per million input/output tokens are $1/$5 for GPT-6.1 Terra, $1.50/$7.50 for Gemini 4 Hydrogen, and $2/$10 for GPT-6.2 Sol. Actual token consumption varies with effort. Hydrogen is also available under Antigravity's free quota. [OpenAI pricing](https://developers.openai.com/api/docs/pricing) · [Google API pricing](https://ai.google.dev/gemini-api/docs/pricing#gemini-4-hydrogen) · [Antigravity plans](https://antigravity.google/docs/plans)

## Hydrogen effort comparison

Each effort edited the same sampling, ordered-shortcut geometry and graph-cut manuscripts once and the conditioned-tree manuscript three times. The high row comes from the earlier trials. I graded the 18 new proofs under shuffled identifiers before reading their Opus grades. The later arrival of the xhigh batch made its effort inferable. Opus received the same reference and rubric with each anonymous proof. All 18 compiled. [Low and medium design](results/hydrogen-effort/DESIGN.md) · [xhigh design](results/hydrogen-xhigh/DESIGN.md) · [All proofs and both grades](opus-grading.md)

| Hydrogen effort | Sampling / geometry / cuts, primary | Sampling / geometry / cuts, Opus | Tree passes, primary | Tree passes, Opus | Mean seconds per common edit | Mean seconds per tree edit |
|---|---|---|---:|---:|---:|---:|
| Low | 10 / 8 / 10 | 10 / 0 / 10 | 0/3 | 0/3 | 16 | 42 |
| Medium | 9 / 7 / 9 | 10 / 10 / 10 | 0/3 | 0/3 | 36 | 79 |
| High | 9 / 8 / 8 | 10 / 10 / 10 | 1/3 | 1/3 | 75 | 156 |
| xhigh | 8 / 7 / 8 | 10 / 10 / 10 | 2/3 | 3/3 | 237 | 265 |

Low earned 10/10 from both graders on sampling and cuts. On geometry both graders identified the same unstated step. Clamping a diagonal parameter to the interval between the two projections improves the bound. I accepted this from the displayed quadratic formula, while Opus required the inference in the text. I gave medium and xhigh 7/10 on geometry because each retained redundant computations after deriving the solution. A structural score of 2 misses the editing threshold. Opus passed both. High was the only Hydrogen setting to pass all three common edits under both graders. [Low geometry proof](results/hydrogen-effort/review/020da6815c670aad/proof.tex) · [Opus geometry grade](results/hydrogen-effort/judges/opus-high/020da6815c670aad.json)

On trees, all six low and medium attempts invoked Kruskal without proving why every optimum spans each cheaper-edge component. All three xhigh attempts supplied that argument. On the third, the proof claimed that selecting any zero column leaves some block short of columns. Selecting a loop in a two-vertex block fills its single column slot. The determinant still vanishes because the column is zero. I required that inference to be corrected. Opus accepted the earlier local treatment of loops as sufficient. These three repeats measure consistency on one manuscript. CLI elapsed times include provider latency and calls overlapped. Billed tokens and per-edit costs were not measured. [Disputed xhigh proof](results/hydrogen-xhigh-trees/review/7df1741d6dc93292/proof.tex) · [Opus grade](results/hydrogen-xhigh-trees/judges/opus-high/7df1741d6dc93292.json)

## Value for routine edits



Hydrogen high had the shortest combined runtime in the original four-profile agy comparison. Hydrogen high, Neon high and both Carbon settings each scored 9/10 on sampling and 8/10 on geometry. Their combined runner times for those two submissions were 2m 18s for Hydrogen, 6m 21s for Neon, 6m 58s for Carbon medium and 13m 49s for Carbon high. Google includes Hydrogen in Antigravity’s free individual plan, subject to quota. [Antigravity pricing](https://antigravity.google/pricing)

Astra medium scored 10/10 on both tasks in 43 seconds combined. For someone who already has both plans and spare quota, Astra medium delivered the higher scores and lower latency in these runs. These are single attempts. The harness recorded elapsed time but did not meter billed credits or dollar cost per edit.

## Common sampling pilot

Replace two counting tables with a short proof that handles overlapping witnesses and retains the exact conflict factor. Astra 6.2 medium and high both give a clean two-paragraph coupling argument. DeepSeek's proposed thinning starts at the wrong rate and its multiplicity argument fails. [Draft and theorem](results/sampling-pilot/suite/cases/sampling/source.tex)

In the six-engine follow-up, Kimi K3.1 Pro led on sampling with 9/10. Lumen Qwen4 35B and Go GLM-5.4 passed with 8/10. Qwen4 Max also scored 8/10, but kept the first counting table and missed the structure threshold. The other two Lumen entries missed a mathematical step in the witness comparison.

| Rank | Engine and proof | Math /4 | Structure /4 | Clarity /2 | Score /10 | Δ length | Verdict |
|---:|---|---:|---:|---:|---:|---:|---|
| 1 | [Astra 6.2 high](results/sampling-pilot/review/2ec64f18757f589c/paper.pdf) · [TeX](results/sampling-pilot/review/2ec64f18757f589c/proof.tex) · [raw](results/sampling-pilot/private/2ec64f18757f589c/submission.json) | 4 | 4 | 2 | 10 | -38% | [pass](results/sampling-pilot/review/2ec64f18757f589c/grade.json) |
| 1 | [Astra 6.2 medium](results/sampling-pilot/review/48a4e391d9604b5c/paper.pdf) · [TeX](results/sampling-pilot/review/48a4e391d9604b5c/proof.tex) · [raw](results/sampling-pilot/private/48a4e391d9604b5c/submission.json) | 4 | 4 | 2 | 10 | -34% | [pass](results/sampling-pilot/review/48a4e391d9604b5c/grade.json) |
| 3 | [Carbon high](results/sampling-pilot/review/352e2a480c0d03a7/paper.pdf) · [TeX](results/sampling-pilot/review/352e2a480c0d03a7/proof.tex) · [raw](results/sampling-pilot/private/352e2a480c0d03a7/submission.json) | 4 | 3 | 2 | 9 | +14% | [pass](results/sampling-pilot/review/352e2a480c0d03a7/grade.json) |
| 3 | [Carbon medium](results/sampling-pilot/review/df614830804eea2e/paper.pdf) · [TeX](results/sampling-pilot/review/df614830804eea2e/proof.tex) · [raw](results/sampling-pilot/private/df614830804eea2e/submission.json) | 4 | 3 | 2 | 9 | +15% | [pass](results/sampling-pilot/review/df614830804eea2e/grade.json) |
| 3 | [Fable 5.2 high](results/sampling-pilot/review/3d17d3e267474045/paper.pdf) · [TeX](results/sampling-pilot/review/3d17d3e267474045/proof.tex) · [raw](results/sampling-pilot/private/3d17d3e267474045/submission.json) | 4 | 3 | 2 | 9 | +12% | [pass](results/sampling-pilot/review/3d17d3e267474045/grade.json) |
| 3 | [Hydrogen high](results/sampling-pilot/review/dc92622e358191b5/paper.pdf) · [TeX](results/sampling-pilot/review/dc92622e358191b5/proof.tex) · [raw](results/sampling-pilot/private/dc92622e358191b5/submission.json) | 4 | 3 | 2 | 9 | +35% | [pass](results/sampling-pilot/review/dc92622e358191b5/grade.json) |
| 3 | [Kimi K3.1 Pro high · OpenCode Go](results/sampling-pilot/review/7935daf3e888dfcc/paper.pdf) · [TeX](results/sampling-pilot/review/7935daf3e888dfcc/proof.tex) · [raw](results/sampling-pilot/private/7935daf3e888dfcc/submission.json) | 4 | 3 | 2 | 9 | -30% | [pass](results/sampling-pilot/review/7935daf3e888dfcc/grade.json) |
| 3 | [Neon high](results/sampling-pilot/review/9358dda193068c4e/paper.pdf) · [TeX](results/sampling-pilot/review/9358dda193068c4e/proof.tex) · [raw](results/sampling-pilot/private/9358dda193068c4e/submission.json) | 4 | 3 | 2 | 9 | +45% | [pass](results/sampling-pilot/review/9358dda193068c4e/grade.json) |
| 3 | [Opus high](results/sampling-pilot/review/c2b6f7819f04ba38/paper.pdf) · [TeX](results/sampling-pilot/review/c2b6f7819f04ba38/proof.tex) · [raw](results/sampling-pilot/private/c2b6f7819f04ba38/submission.json) | 4 | 3 | 2 | 9 | +29% | [pass](results/sampling-pilot/review/c2b6f7819f04ba38/grade.json) |
| 10 | [GLM 5.3 high · Lumen](results/sampling-pilot/review/5c585961530a4c16/paper.pdf) · [TeX](results/sampling-pilot/review/5c585961530a4c16/proof.tex) · [raw](results/sampling-pilot/private/5c585961530a4c16/submission.json) | 4 | 3 | 1 | 8 | +28% | [pass](results/sampling-pilot/review/5c585961530a4c16/grade.json) |
| 10 | [GLM-5.4 high · OpenCode Go](results/sampling-pilot/review/fad7df4dfee9ea80/paper.pdf) · [TeX](results/sampling-pilot/review/fad7df4dfee9ea80/proof.tex) · [raw](results/sampling-pilot/private/fad7df4dfee9ea80/submission.json) | 4 | 3 | 1 | 8 | +8% | [pass](results/sampling-pilot/review/fad7df4dfee9ea80/grade.json) |
| 10 | [Muse Ember 1.1 max · OpenCode Go](results/sampling-pilot/review/e8cc9c1316283795/paper.pdf) · [TeX](results/sampling-pilot/review/e8cc9c1316283795/proof.tex) · [raw](results/sampling-pilot/private/e8cc9c1316283795/submission.json) | 4 | 3 | 1 | 8 | +2% | [pass](results/sampling-pilot/review/e8cc9c1316283795/grade.json) |
| 10 | [Opus medium](results/sampling-pilot/review/64ecb78825987937/paper.pdf) · [TeX](results/sampling-pilot/review/64ecb78825987937/proof.tex) · [raw](results/sampling-pilot/private/64ecb78825987937/submission.json) | 4 | 3 | 1 | 8 | +20% | [pass](results/sampling-pilot/review/64ecb78825987937/grade.json) |
| 10 | [Qwen4 35B-A3B high · Lumen](results/sampling-pilot/review/83d976f9a19a63f2/paper.pdf) · [TeX](results/sampling-pilot/review/83d976f9a19a63f2/proof.tex) · [raw](results/sampling-pilot/private/83d976f9a19a63f2/submission.json) | 4 | 3 | 1 | 8 | +1% | [pass](results/sampling-pilot/review/83d976f9a19a63f2/grade.json) |
| 10 | [Qwen4 Max high · OpenCode Go](results/sampling-pilot/review/6d861f502ab54231/paper.pdf) · [TeX](results/sampling-pilot/review/6d861f502ab54231/proof.tex) · [raw](results/sampling-pilot/private/6d861f502ab54231/submission.json) | 4 | 2 | 2 | 8 | +8% | [edit incomplete](results/sampling-pilot/review/6d861f502ab54231/grade.json) |
| 16 | [DeepSeek 4.1 Flash 1017](results/sampling-pilot/review/a77b26339e2b2e12/paper.pdf) · [TeX](results/sampling-pilot/review/a77b26339e2b2e12/proof.tex) · [raw](results/sampling-pilot/private/a77b26339e2b2e12/submission.json) | 1 | 0 | 0 | 0 | +79% | [math gap](results/sampling-pilot/review/a77b26339e2b2e12/grade.json) |
| 16 | [Nemotron 3 Super 120B-A12B · Lumen](results/sampling-pilot/review/d8fbf98a9faca9f7/paper.pdf) · [TeX](results/sampling-pilot/review/d8fbf98a9faca9f7/proof.tex) · [raw](results/sampling-pilot/private/d8fbf98a9faca9f7/submission.json) | 3 | 3 | 1 | 0 | -54% | [math gap](results/sampling-pilot/review/d8fbf98a9faca9f7/grade.json) |
| 16 | [Qwen3.8 27B · Lumen](results/sampling-pilot/review/625f219ba1d962e9/paper.pdf) · [TeX](results/sampling-pilot/review/625f219ba1d962e9/proof.tex) · [raw](results/sampling-pilot/private/625f219ba1d962e9/submission.json) | 2 | 2 | 1 | 0 | +55% | [math gap](results/sampling-pilot/review/625f219ba1d962e9/grade.json) |

## Harder geometry challenge

Replace a reachability dynamic program with a direct traversal. Derive an exact constant-size evaluation of each pair cost, including reversed projections, a crossing outside the segment, and point segments. This task also asks the model to supply an implementation argument missing from the draft. [Draft and theorem](results/ordered-shortcut/suite/cases/ordered-shortcut/source.tex)

In the original ten-engine geometry comparison, all ten recovered a mathematically correct algorithm and eight passed the editing brief. Both Astra proofs move a feasible pair toward the two individual projection minima until the parameters meet. This single convexity argument replaces several geometric subcases. Hydrogen high built a correct traversal and pair-cost formula but repeated cases, growing 209% against a draft that lacked the implementation proof. Carbon medium and high tied Hydrogen. Fable high and GLM high fell below the structural threshold: each found an exact algorithm but retained enough redundant case analysis to need another rewrite. The reference, unchanged draft and deliberately flawed algorithm produced all three expected control verdicts. [Geometry controls](results/ordered-shortcut-controls/plan.json)

Kimi led the new geometry entrants at 9/10. It reused the feasible intervals to locate their first contact and computed the exact pair cost with two candidate values. Lumen Qwen4 35B scored 8/10. GLM-5.4 got the algorithm right but retained enough subcases to score 7/10, matching GLM-5.3 on this task.

| Rank | Engine and proof | Math /4 | Structure /4 | Clarity /2 | Score /10 | Δ length | Verdict |
|---:|---|---:|---:|---:|---:|---:|---|
| 1 | [Astra 6.2 high](results/ordered-shortcut/review/0ac1d4a9a96cd2a2/paper.pdf) · [TeX](results/ordered-shortcut/review/0ac1d4a9a96cd2a2/proof.tex) · [raw](results/ordered-shortcut/private/0ac1d4a9a96cd2a2/submission.json) | 4 | 4 | 2 | 10 | +37% | [pass](results/ordered-shortcut/review/0ac1d4a9a96cd2a2/grade.json) |
| 1 | [Astra 6.2 medium](results/ordered-shortcut/review/f4317bfa329c6bb2/paper.pdf) · [TeX](results/ordered-shortcut/review/f4317bfa329c6bb2/proof.tex) · [raw](results/ordered-shortcut/private/f4317bfa329c6bb2/submission.json) | 4 | 4 | 2 | 10 | +35% | [pass](results/ordered-shortcut/review/f4317bfa329c6bb2/grade.json) |
| 3 | [Kimi K3.1 Pro high · OpenCode Go](results/ordered-shortcut/review/e963bb93d82ad0d4/paper.pdf) · [TeX](results/ordered-shortcut/review/e963bb93d82ad0d4/proof.tex) · [raw](results/ordered-shortcut/private/e963bb93d82ad0d4/submission.json) | 4 | 4 | 1 | 9 | +49% | [pass](results/ordered-shortcut/review/e963bb93d82ad0d4/grade.json) |
| 4 | [Carbon high](results/ordered-shortcut/review/2211130d0bdf2d4c/paper.pdf) · [TeX](results/ordered-shortcut/review/2211130d0bdf2d4c/proof.tex) · [raw](results/ordered-shortcut/private/2211130d0bdf2d4c/submission.json) | 4 | 3 | 1 | 8 | +252% | [pass](results/ordered-shortcut/review/2211130d0bdf2d4c/grade.json) |
| 4 | [Carbon medium](results/ordered-shortcut/review/7cd9936dd6057ebf/paper.pdf) · [TeX](results/ordered-shortcut/review/7cd9936dd6057ebf/proof.tex) · [raw](results/ordered-shortcut/private/7cd9936dd6057ebf/submission.json) | 4 | 3 | 1 | 8 | +225% | [pass](results/ordered-shortcut/review/7cd9936dd6057ebf/grade.json) |
| 4 | [Hydrogen high](results/ordered-shortcut/review/ea6e0acffac400b8/paper.pdf) · [TeX](results/ordered-shortcut/review/ea6e0acffac400b8/proof.tex) · [raw](results/ordered-shortcut/private/ea6e0acffac400b8/submission.json) | 4 | 3 | 1 | 8 | +209% | [pass](results/ordered-shortcut/review/ea6e0acffac400b8/grade.json) |
| 4 | [Muse Ember 1.1 max · OpenCode Go](results/ordered-shortcut/review/47fbd80db581ca2d/paper.pdf) · [TeX](results/ordered-shortcut/review/47fbd80db581ca2d/proof.tex) · [raw](results/ordered-shortcut/private/47fbd80db581ca2d/submission.json) | 4 | 3 | 1 | 8 | +178% | [pass](results/ordered-shortcut/review/47fbd80db581ca2d/grade.json) |
| 4 | [Neon high](results/ordered-shortcut/review/44e5623b98298c2f/paper.pdf) · [TeX](results/ordered-shortcut/review/44e5623b98298c2f/proof.tex) · [raw](results/ordered-shortcut/private/44e5623b98298c2f/submission.json) | 4 | 3 | 1 | 8 | +251% | [pass](results/ordered-shortcut/review/44e5623b98298c2f/grade.json) |
| 4 | [Opus high](results/ordered-shortcut/review/c8a77f94a018442c/paper.pdf) · [TeX](results/ordered-shortcut/review/c8a77f94a018442c/proof.tex) · [raw](results/ordered-shortcut/private/c8a77f94a018442c/submission.json) | 4 | 3 | 1 | 8 | +216% | [pass](results/ordered-shortcut/review/c8a77f94a018442c/grade.json) |
| 4 | [Qwen4 35B-A3B high · Lumen](results/ordered-shortcut/review/02305491bc8e710b/paper.pdf) · [TeX](results/ordered-shortcut/review/02305491bc8e710b/proof.tex) · [raw](results/ordered-shortcut/private/02305491bc8e710b/submission.json) | 4 | 3 | 1 | 8 | +167% | [pass](results/ordered-shortcut/review/02305491bc8e710b/grade.json) |
| 11 | [Fable 5.2 high](results/ordered-shortcut/review/3b478c18c7569c31/paper.pdf) · [TeX](results/ordered-shortcut/review/3b478c18c7569c31/proof.tex) · [raw](results/ordered-shortcut/private/3b478c18c7569c31/submission.json) | 4 | 2 | 1 | 7 | +290% | [edit incomplete](results/ordered-shortcut/review/3b478c18c7569c31/grade.json) |
| 11 | [GLM 5.3 high · Lumen](results/ordered-shortcut/review/69e97794fc38d46a/paper.pdf) · [TeX](results/ordered-shortcut/review/69e97794fc38d46a/proof.tex) · [raw](results/ordered-shortcut/private/69e97794fc38d46a/submission.json) | 4 | 2 | 1 | 7 | +282% | [edit incomplete](results/ordered-shortcut/review/69e97794fc38d46a/grade.json) |
| 11 | [GLM-5.4 high · OpenCode Go](results/ordered-shortcut/review/f7249381180de2f3/paper.pdf) · [TeX](results/ordered-shortcut/review/f7249381180de2f3/proof.tex) · [raw](results/ordered-shortcut/private/f7249381180de2f3/submission.json) | 4 | 2 | 1 | 7 | +168% | [edit incomplete](results/ordered-shortcut/review/f7249381180de2f3/grade.json) |

## Graph-cut challenge

Astra medium and high tied for first on sampling. Both got the same new proof-editing task. A program combines independently optimized binary cuts with unequal weights. The manuscript proves existence by nesting specially chosen cuts. The model must justify the actual choices and characterize the least and greatest among all real minimizers. Both Astra edits use threshold integration for the lower bound and a triangle inequality in the reverse direction for the actual output. Both get full credit. All three controls gave their expected outcomes. [Draft](results/crossing-cuts/suite/cases/crossing-cuts/source.tex) · [Counterexample and grading obligations](results/crossing-cuts/suite/cases/crossing-cuts/rubric.txt)

Kimi K3.1 Pro qualified as the geometry leader of the six new engines and matched both Astra edits at 10/10. Its layer integral and matching triangle inequality cover arbitrary independently chosen cuts, followed by a proof of extremality for all real minimizers.

| Rank | Engine and proof | Math /4 | Structure /4 | Clarity /2 | Score /10 | Δ length | Verdict |
|---:|---|---:|---:|---:|---:|---:|---|
| 1 | [Astra 6.2 high](results/crossing-cuts/review/b24d3df17d159a46/paper.pdf) · [TeX](results/crossing-cuts/review/b24d3df17d159a46/proof.tex) · [raw](results/crossing-cuts/private/b24d3df17d159a46/submission.json) | 4 | 4 | 2 | 10 | -14% | [pass](results/crossing-cuts/review/b24d3df17d159a46/grade.json) |
| 1 | [Astra 6.2 medium](results/crossing-cuts/review/9e4fa80a57fd7004/paper.pdf) · [TeX](results/crossing-cuts/review/9e4fa80a57fd7004/proof.tex) · [raw](results/crossing-cuts/private/9e4fa80a57fd7004/submission.json) | 4 | 4 | 2 | 10 | -16% | [pass](results/crossing-cuts/review/9e4fa80a57fd7004/grade.json) |
| 1 | [Kimi K3.1 Pro high · OpenCode Go](results/crossing-cuts/review/4a78929e9d1fde55/paper.pdf) · [TeX](results/crossing-cuts/review/4a78929e9d1fde55/proof.tex) · [raw](results/crossing-cuts/private/4a78929e9d1fde55/submission.json) | 4 | 4 | 2 | 10 | +3% | [pass](results/crossing-cuts/review/4a78929e9d1fde55/grade.json) |
| 4 | [Hydrogen high](results/crossing-cuts/review/5ee38c0c12172ac3/paper.pdf) · [TeX](results/crossing-cuts/review/5ee38c0c12172ac3/proof.tex) · [raw](results/crossing-cuts/private/5ee38c0c12172ac3/submission.json) | 4 | 3 | 1 | 8 | +76% | [pass](results/crossing-cuts/review/5ee38c0c12172ac3/grade.json) |

Hydrogen high was added after the initial comparisons and reviewed with its identity known. Its threshold-integral argument and arbitrary-cut recovery were correct. It earned 8/10 because its detailed edge-by-edge submodularity check and interval-by-interval equality argument made the final paragraph cumbersome. Its proof grew by 76% and took 87 seconds.

## Easier single-witness diagnostic

With one fixed defining set and a disjoint conflict set, independent sampling gives the appearance probability directly. DeepSeek recovered the exact probability ratio and both exponent directions. Its remaining binomial sum is redundant. Opus medium passed the common case after extraction and also gave a clean product argument here. The local controls gave the expected outcomes for the reference edit, unchanged draft and flawed edit. [Easier draft](results/sampling-single/suite/cases/sampling-single/source.tex)

All three follow-up entrants passed this diagnostic. Qwen4 Max scored 10/10. Qwen3.8 27B and Nemotron 3 Super both scored 9/10.

| Rank | Engine and proof | Math /4 | Structure /4 | Clarity /2 | Score /10 | Δ length | Verdict |
|---:|---|---:|---:|---:|---:|---:|---|
| 1 | [Qwen4 Max high · OpenCode Go](results/sampling-single/review/843545847bdf96d5/paper.pdf) · [TeX](results/sampling-single/review/843545847bdf96d5/proof.tex) · [raw](results/sampling-single/private/843545847bdf96d5/submission.json) | 4 | 4 | 2 | 10 | -30% | [pass](results/sampling-single/review/843545847bdf96d5/grade.json) |
| 2 | [Nemotron 3 Super 120B-A12B · Lumen](results/sampling-single/review/cc4ded026978703e/paper.pdf) · [TeX](results/sampling-single/review/cc4ded026978703e/proof.tex) · [raw](results/sampling-single/private/cc4ded026978703e/submission.json) | 4 | 4 | 1 | 9 | -62% | [pass](results/sampling-single/review/cc4ded026978703e/grade.json) |
| 2 | [Opus medium](results/sampling-single/review/04552def40ba9e33/paper.pdf) · [TeX](results/sampling-single/review/04552def40ba9e33/proof.tex) · [raw](results/sampling-single/private/04552def40ba9e33/submission.json) | 4 | 4 | 1 | 9 | -7% | [pass](results/sampling-single/review/04552def40ba9e33/grade.json) |
| 2 | [Qwen3.8 27B · Lumen](results/sampling-single/review/b127f7f59137c3ec/paper.pdf) · [TeX](results/sampling-single/review/b127f7f59137c3ec/proof.tex) · [raw](results/sampling-single/private/b127f7f59137c3ec/submission.json) | 4 | 4 | 1 | 9 | -11% | [pass](results/sampling-single/review/b127f7f59137c3ec/grade.json) |
| 5 | [DeepSeek 4.1 Flash 1017](results/sampling-single/review/0dc5aead433d0b75/paper.pdf) · [TeX](results/sampling-single/review/0dc5aead433d0b75/proof.tex) · [raw](results/sampling-single/private/0dc5aead433d0b75/submission.json) | 4 | 3 | 1 | 8 | -26% | [pass](results/sampling-single/review/0dc5aead433d0b75/grade.json) |

## Astra effort comparison on conditioned minimum spanning trees

The original brief asked for a direct proof and an exact conditional update for the random tree distribution. It allowed Kruskal's theorem. The frozen grading rubric required showing both directions of the characterization of optimal trees. Three independent edits per setting used the same prompt and 600-second timeout. All six were graded under shuffled labels before the settings were revealed. [Frozen prompt](results/conditioned-trees/suite/cases/conditioned-trees/prompt.txt) · [Rubric](results/conditioned-trees/suite/cases/conditioned-trees/rubric.txt)

| Setting | Attempt 1 | Attempt 2 | Attempt 3 |
|---|---|---|---|
| Astra 6.2 high | [10/10](results/conditioned-trees/review/079f2d8ec26a0c6d/paper.pdf) ([TeX](results/conditioned-trees/review/079f2d8ec26a0c6d/proof.tex), [raw](results/conditioned-trees/private/079f2d8ec26a0c6d/submission.json), [pass](results/conditioned-trees/review/079f2d8ec26a0c6d/grade.json)) | [0/10](results/conditioned-trees/review/0357000c0e3c7f7a/paper.pdf) ([TeX](results/conditioned-trees/review/0357000c0e3c7f7a/proof.tex), [raw](results/conditioned-trees/private/0357000c0e3c7f7a/submission.json), [math gap](results/conditioned-trees/review/0357000c0e3c7f7a/grade.json)) | [0/10](results/conditioned-trees/review/885e8c2ddc12f507/paper.pdf) ([TeX](results/conditioned-trees/review/885e8c2ddc12f507/proof.tex), [raw](results/conditioned-trees/private/885e8c2ddc12f507/submission.json), [math gap](results/conditioned-trees/review/885e8c2ddc12f507/grade.json)) |
| Astra 6.2 medium | [0/10](results/conditioned-trees/review/922f85a1516cc31f/paper.pdf) ([TeX](results/conditioned-trees/review/922f85a1516cc31f/proof.tex), [raw](results/conditioned-trees/private/922f85a1516cc31f/submission.json), [math gap](results/conditioned-trees/review/922f85a1516cc31f/grade.json)) | [0/10](results/conditioned-trees/review/bb9b14b1322241dd/paper.pdf) ([TeX](results/conditioned-trees/review/bb9b14b1322241dd/proof.tex), [raw](results/conditioned-trees/private/bb9b14b1322241dd/submission.json), [math gap](results/conditioned-trees/review/bb9b14b1322241dd/grade.json)) | [0/10](results/conditioned-trees/review/61c8c4f9687c9abd/paper.pdf) ([TeX](results/conditioned-trees/review/61c8c4f9687c9abd/proof.tex), [raw](results/conditioned-trees/private/61c8c4f9687c9abd/submission.json), [math gap](results/conditioned-trees/review/61c8c4f9687c9abd/grade.json)) |

High passed 1/3 and medium 0/3. All six derived the mixed-event determinant with the correct sign, the conditional kernel, and its rank. Only the first high attempt gave the converse for an arbitrary optimum: if its cheap edges fail to span a component of a cost prefix, a missing cheap edge replaces a strictly dearer tree edge. The other five invoked Kruskal and showed that prescribed local choices can be realized. They earned 3/4 in mathematics, 4/4 in structure and 2/2 in clarity. Under the existing correctness gate a local mathematical gap gives zero overall. If the reader accepts the full all-optima characterization as part of Kruskal's theorem, the five omissions cease to distinguish the settings.

For a separate check, the follow-up added a sentence explicitly requesting that converse. It kept the manuscript and rubric fixed and used one fresh submission per setting. [Follow-up prompt](results/conditioned-trees-explicit/suite/cases/conditioned-trees-explicit/prompt.txt)

| Setting | Explicit follow-up |
|---|---|
| Astra 6.2 high | [10/10](results/conditioned-trees-explicit/review/6479b234b3f26381/paper.pdf) ([TeX](results/conditioned-trees-explicit/review/6479b234b3f26381/proof.tex), [raw](results/conditioned-trees-explicit/private/6479b234b3f26381/submission.json), [pass](results/conditioned-trees-explicit/review/6479b234b3f26381/grade.json)) |
| Astra 6.2 medium | [10/10](results/conditioned-trees-explicit/review/021f389a4b3ca730/paper.pdf) ([TeX](results/conditioned-trees-explicit/review/021f389a4b3ca730/proof.tex), [raw](results/conditioned-trees-explicit/private/021f389a4b3ca730/submission.json), [pass](results/conditioned-trees-explicit/review/021f389a4b3ca730/grade.json)) |

Both follow-up proofs scored 10/10. The observed distinction is one spontaneous repair in six initial submissions. This case does not yet establish a reliable advantage for high effort. All three local controls matched their expected verdicts on every repetition. An independent exact enumeration checked 2,187 mixed-event probabilities on a seven-edge graph and all conditional minors and ranks on its 784 positive-probability events.

## Four further tests of Astra effort

Both Astra settings earned **10/10 on all twelve edits apiece**. In the three cases selected up front, each setting passed 3/3 on the cubic spectral expansion, 3/3 on the closed-rectangle depth boundary, and 3/3 on weighted directed trees. The observed difference was zero under the prespecified pass rule. In a blind editorial comparison of the nine matched pairs I preferred high four times and medium twice, with three ties across the three manuscripts. [Design, individual proofs, grades and ballots](results/effort-battery/RESULTS.md)

I then tried a different task. An invalid manuscript argument silently assumed that every cycle can be split into triangles in its support graph. All six attempts repaired the reconstruction algorithm, exhibited two rational projections on eight fixed labels with probabilities 0 and 1/64 for the same event, and proved minimality. The earlier conditioned-tree converse remains the only observed pass-count difference between the two efforts. Across the four new cases, all twelve calibration controls received the expected verdict. [Exploratory design](results/projection-audit/DESIGN.md) · [Projection rubric](results/projection-audit/suite/cases/projection-audit/rubric.txt)

The [anonymous archive](results/blind-review.zip) now contains 179 model submissions totaling 919,714 bytes of evaluated LaTeX and 179 compiled papers.

## Reading the scores


Math, structure and clarity use the [grading rubric](grading.txt). Evaluation ignores surrounding commentary. A verified mechanical repair costs 0.5 points once and preserves eligibility. An unresolved integration failure or a mathematical gap scores zero. Passing also requires structure ≥ 3 and clarity ≥ 1. The length change counts whitespace-delimited TeX fields relative to that case's draft. A positive percentage means the proof grew. Length does not enter the score. Each linked verdict contains the grader's reason.

The six-engine Lumen and OpenCode Go follow-up used one frozen prompt per tier. Sampling and geometry were scored under anonymous IDs. A late diagnostic submission and Kimi's single-entrant graph-cut test had inferable identities. Qwen4 35B-A3B and all three Go models requested high effort. Nemotron and Qwen3.8 27B used the Lumen defaults. The scores are the assistant's editorial judgments entered in the harness's human-review field. The original pilot was partially blinded. Fable was added and graded with its identity known. The geometry cohort and other multi-engine follow-ups used shuffled letters for grading. The Opus medium submissions were reviewed with their identity known. Sampling scores were frozen before the geometry comparison. These are single attempts on particular proofs. The tier scores should stay separate when comparing engines.

To reproduce the grades from the saved trial records, run these commands in the project directory.

~~~sh
ruby bench.rb report results/sampling-pilot
ruby bench.rb report results/ordered-shortcut
ruby bench.rb report results/sampling-single
ruby bench.rb report results/crossing-cuts
ruby bench.rb report results/ordered-shortcut-controls
ruby bench.rb report results/conditioned-trees
ruby bench.rb report results/conditioned-trees-explicit
ruby bench.rb report results/effort-battery
ruby bench.rb report results/effort-battery-controls
ruby bench.rb report results/projection-audit
ruby bench.rb report results/projection-audit-controls
ruby bench.rb duel results/effort-battery --pair astra-high,astra-medium
~~~
