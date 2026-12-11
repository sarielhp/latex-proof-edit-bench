# LaTeX Proof Edit Bench

**[View the model rankings →](ranking.md)** · [Website](https://sarielhp.github.io/latex-proof-edit-bench/) · [All 28 settings](ranking.md#how-far-the-ranking-reaches) · [Scores by case](opus-grading.md#rankings-by-case) · [Download CSV](results/scores.csv)

Which models can simplify, reorganize, and repair **existing LaTeX proofs** while preserving the mathematics the rest of the paper depends on?

[Try it offline](#try-it-offline) · [Compare editors](#compare-editors) · [Add a case](CONTRIBUTING.md) · [Browse 13 tests](GUIDE.md#what-the-cases-ask)

An editor gets a LaTeX manuscript, a marked proof, and an editing brief. It might need to replace a case split with a single argument, reorganize a proof around an algorithm, or catch a claim that fails at the boundary. The harness inserts the edit into the paper and compiles it. A reviewer checks the mathematics, the structure of the rewrite, and the exposition.

## A one-line edit

The [warm-up manuscript](cases/bezout/source.tex) takes a paragraph to prove that the coordinates $u_n=21n+4$ and $v_n=14n+3$ are coprime. It rules out 2, then 7, then every other prime. The brief asks for a direct certificate.

```latex
\begin{proof}
Every common divisor divides $3v_n-2u_n=1$.
\end{proof}
```

A tempting alternative says the two residues modulo seven are different. That argument also compiles. The pair 4 and 10 shows why it fails. The [grading rubric](cases/bezout/rubric.txt) allows other correct simplifications.

The [conditioned spanning trees case](cases/conditioned-trees) asks for a more substantial rewrite. A paper enumerates optimal trees. The next paragraph needs a matrix update when some edges are required and others are forbidden. A reviewer must check that the new argument covers **every** optimal tree, even with ties and parallel edges. [Read a passing edit](results/astra63-trees/review/b8cc62a27550bafe/proof.tex) · [Inspect a missed inference](results/astra63-low-trees/review/28eda1909f7d465a/grade.json)

## Try it offline

Use Ruby 3.3+, GNU `timeout`, and pdfLaTeX with `amsmath`, `amssymb`, and `amsthm`. On Debian or Ubuntu the TeX packages are in `texlive-latex-base`, `texlive-latex-recommended`, and `texlive-fonts-recommended`. Run these commands from the repository root.

```sh
ruby tools/cases.rb check bezout
ruby bench.rb init runs/demo --cases bezout --engines control-draft,control-negative,control-reference
ruby bench.rb run runs/demo
ruby bench.rb report results/astra63-trees --grader opus-high
```

The first three commands validate and compile three local examples. Open the three PDFs under `runs/demo/review/` and try grading them before looking at `runs/demo/plan.json`. The last command reads a published trial and should show three passes. You can do all of this without a model account.

## Compare editors

Choose profiles from [engines.json](engines.json) that your installed CLIs support. The example uses Codex for two edits and Claude for two independent grades. Live calls send the relevant text to your providers and use quota.

```sh
ruby bench.rb init runs/first --cases sampling --engines astra-6.3-low,astra-6.3-high
ruby bench.rb run runs/first
ruby bench.rb judge runs/first --grader opus-high
ruby bench.rb report runs/first --grader opus-high
```

For manual grading, skip `judge`, fill in each `review/<id>/grade.json` using [grading.txt](grading.txt), and run `ruby bench.rb report runs/first`. The [guide](GUIDE.md) covers CLI setup, retries, scoring, LaTeX repairs, blind comparisons, and all 13 cases.

## Add a proof from a paper

```sh
ruby tools/cases.rb new my-lemma
# Replace the five example files in cases/my-lemma/.
ruby tools/cases.rb check my-lemma
```

The harness discovers case directories automatically. The [case-writing guide](CONTRIBUTING.md) walks through the five files, a counterexample, and a private suite for unpublished work.

## Inspect or regrade the results

The December 2026 snapshot contains **179 model submissions from 28 model and effort settings**. Codex assigned the primary grades. Opus high independently reviewed the anonymized proofs. They agreed on 160 of 179 pass decisions. The label `human` in the CLI identifies the manually entered grade file, including Codex's primary reviews in this snapshot. Some editor identities were inferable during primary review.

Later cases went to selected participants. Public cases can become familiar to future models.

- [Download the anonymous ballot and 179 proofs](results/blind-review.zip) to score them yourself before revealing the editors.
- [Browse the results](results/README.md) for frozen manuscripts, prompts, raw responses, PDFs, and instructions for reproducing scores.
- [See the 19 pass disagreements](opus-grading.md#pass-decisions-that-changed) with links to each grader’s reasoning.

## License and sources

The original harness, documentation, and cases are available under the [MIT License](LICENSE). The result records include model-generated submissions and evaluations. Their inclusion conveys no additional rights in third-party material. The [sources and related work](GUIDE.md#related-work) describe the warm-up’s mathematical origin and related benchmarks.
