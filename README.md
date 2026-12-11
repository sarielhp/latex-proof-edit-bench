# LaTeX Proof Edit Bench

**[View the model rankings →](ranking.md)** · [Website](https://sarielhp.github.io/latex-proof-edit-bench/) · [All 28 settings](ranking.md#how-far-the-ranking-reaches) · [Scores by case](opus-grading.md#rankings-by-case) · [Download CSV](results/scores.csv)

**Which AI models can reliably rewrite mathematical proofs, and where do they fail?**

<!-- overview -->
Editing mathematical manuscripts is one of the most useful applications of large language models (LLMs), especially when AI generated the first draft. You can ask an LLM to replace a page of case analysis with a single argument, bring the main idea to the front, or reorganize a proof so the next lemma follows immediately.

A rewrite can read better and still be wrong. In one of our tests, several editors showed how to construct **an** optimal spanning tree. The next paragraph needed a proof that the construction covers **every** optimal spanning tree. Without that step, the calculation can leave out trees that should count, even though the LaTeX compiles perfectly.

LaTeX Proof Edit Bench gives each AI editor a manuscript excerpt, a marked proof, and a specific editing request. The harness inserts the rewrite into the paper and compiles it. Reviewers check the mathematics, including what later arguments rely on, and score how much the edit improves the proof’s structure and clarity. **A mathematical gap earns zero.**

[Try it offline](#try-it-offline) · [Compare editors](#compare-editors) · [Add a case](CONTRIBUTING.md) · [Browse 13 tests](GUIDE.md#what-the-cases-ask)

## A one-line edit

The [warm-up manuscript](cases/bezout/source.tex) takes a paragraph to prove that the coordinates $u_n=21n+4$ and $v_n=14n+3$ are coprime. It rules out 2, then 7, then every other prime. The brief asks for a direct certificate.

```latex
\begin{proof}
Every common divisor divides $3v_n-2u_n=1$.
\end{proof}
```

A tempting alternative says the two residues modulo seven are different. That argument also compiles. The pair 4 and 10 shows why it fails. The [grading rubric](cases/bezout/rubric.txt) allows other correct simplifications.

For a harder example, compare two edits of the [conditioned spanning trees proof](cases/conditioned-trees). The [passing edit](results/astra63-trees/review/b8cc62a27550bafe/proof.tex) accounts for every optimum. The [other edit](results/astra63-low-trees/review/28eda1909f7d465a/proof.tex) gets the conditional determinant right but [leaves a gap in the argument](results/astra63-low-trees/review/28eda1909f7d465a/grade.json).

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
