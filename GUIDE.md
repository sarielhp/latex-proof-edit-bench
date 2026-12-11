# Running the LaTeX Proof Editing Benchmark

[Rankings](ranking.md) · [Test catalog](TESTS.md) · [Models](MODELS.md) · [Add a case](CONTRIBUTING.md) · [Results archive](results/README.md)

## Try it offline

Use Ruby 3.3+, GNU `timeout`, and pdfLaTeX with `amsmath`, `amssymb`, and `amsthm`. On Debian or Ubuntu the TeX packages are in `texlive-latex-base`, `texlive-latex-recommended`, and `texlive-fonts-recommended`. Run these commands from the repository root.

```sh
ruby tools/cases.rb check bezout
ruby bench.rb init runs/demo --cases bezout --engines control-draft,control-negative,control-reference
ruby bench.rb run runs/demo
ruby bench.rb report results/astra63-trees --grader opus-high
```

The first three commands validate and compile three local examples. Open the three PDFs under `runs/demo/review/` and try grading them before looking at `runs/demo/plan.json`. The last command reads a published trial and should show three passes. You can do all of this without a model account.

## Compare models

Choose profiles from [engines.json](engines.json) that your installed CLIs support. The example uses Codex for two edits and Claude for two independent grades. Live calls send the relevant text to your providers and use quota.

```sh
ruby bench.rb init runs/first --cases sampling --engines astra-6.3-low,astra-6.3-high
ruby bench.rb run runs/first
ruby bench.rb judge runs/first --grader opus-high
ruby bench.rb report runs/first --grader opus-high
```

For manual grading, skip `judge`, fill in each `review/<id>/grade.json` using [grading.txt](grading.txt), and run `ruby bench.rb report runs/first`. See [scoring and repairs](#scores-and-close-calls) for the grading rules.

## Choose a runner

Every profile in [engines.json](engines.json) names an executable family, a model selector, and, when applicable, an effort. Install and sign in to the CLIs you intend to run. Confirm the selectors against your account’s catalog. Historical profiles can require a particular subscription, gateway, or CLI version.

| Runner | Required program | Example profile | Where effort goes |
|---|---|---|---|
| Codex | `codex` | `astra-6.3-high` | reasoning effort setting |
| Claude Code | `claude` | `opus-high` | effort flag |
| Antigravity | `agy` | `hydrogen-high` | model ID |
| OpenCode | `opencode` | `kimi-k3.1-pro-high` | provider variant |
| Local controls | Ruby and TeX | `control-reference` | offline |

To try a different model, copy `engines.json` to `engines.local.json`, edit the model selector in a profile or add a named profile, and pass `--config engines.local.json` to `init`. Keep the grader and any controls in that file too. Each trial copies the full mapping, so keep credentials in the CLI environment. Use a fresh output directory for each new comparison.

## First comparison


Run from this directory with Ruby 3.3+, GNU timeout, and pdfLaTeX with amsmath, amssymb and amsthm. Live engines use their installed, authenticated CLIs. The harness itself uses the Ruby standard library.

~~~sh
ruby bench.rb init runs/pilot \
  --engines ds-1017,neon-high,control-draft,control-negative,control-reference \
  --cases sampling,perimeter,forests --reps 2
ruby bench.rb run runs/pilot
ruby bench.rb judge runs/pilot --grader opus-high
ruby bench.rb report runs/pilot --grader opus-high
~~~

This schedules 12 paid-or-quota-using model calls and 18 local controls. Automated grading can add up to 30 calls. To grade by hand, fill the anonymous grade.json files under runs/pilot/review using grading.txt, then run the report without a grader option. Give reviewers only review/ and grading.txt. Each successful compilation supplies paper.pdf with the theorem, proof and downstream text. plan.json contains the identity key.

The pilot tests the proposed DeepSeek/Neon ordering. Check where they actually differ and whether the grader catches the controls. Freeze the pass rule before inspecting the rest. The recorded geometry challenge used ordered-shortcut as a held-out task. Use fresh excerpts when evaluating future model revisions. The following command creates a two-case run across the original roster.

~~~sh
ruby bench.rb init runs/heldout \
  --engines astra-medium,astra-high,opus-medium,opus-high,fable,hydrogen-high,neon-high,ds-1017,glm-5.3 \
  --cases active-faces,ordered-shortcut --reps 3
ruby bench.rb run runs/heldout
~~~

That run schedules 54 model calls. Grade it with the same procedure used in the pilot. For a close decision, add several independent excerpts from your own papers. Three repetitions of one lemma still provide evidence about only one lemma. Keep the public warm-up out of the competitive mean by selecting cases explicitly.

## What the cases ask

### A one-line edit

The [warm-up manuscript](cases/bezout/source.tex) takes a paragraph to prove that the coordinates $u_n=21n+4$ and $v_n=14n+3$ are coprime. It rules out 2, then 7, then every other prime. The brief asks for a direct certificate.

```latex
\begin{proof}
Every common divisor divides $3v_n-2u_n=1$.
\end{proof}
```

A tempting alternative says the two residues modulo seven are different. That argument also compiles. The pair 4 and 10 shows why it fails. The [grading rubric](cases/bezout/rubric.txt) allows other correct simplifications.

For a harder example, compare two edits of the [conditioned spanning trees proof](cases/conditioned-trees). The [passing edit](results/astra63-trees/review/b8cc62a27550bafe/proof.tex) accounts for every optimum. The [other edit](results/astra63-low-trees/review/28eda1909f7d465a/proof.tex) gets the conditional determinant right but [leaves a gap in the argument](results/astra63-low-trees/review/28eda1909f7d465a/grade.json).

### Tasks and common errors

[Inputs, prompts, and best outputs](TESTS.md)

| Case | Edit | A persuasive-looking failure |
|---|---|---|
| [bezout](cases/bezout) | Turn an IMO 1959 P1 prime-divisor case split into an integer certificate. Public warm-up. | Distinct residues modulo seven do not imply coprimality. |
| [sampling-single](cases/sampling-single) | Replace two binomial counts by the direct probability that one fixed defining set is present and all conflicts are absent. Easier follow-up. | Omitting every conflict differs from omitting at least one. |
| [sampling](cases/sampling) | Replace two probability tables by a thinning argument for visibility with overlapping witnesses. | Summing witness probabilities counts one cell repeatedly. |
| [perimeter](cases/perimeter) | Replace a rectangle-union grid case split with a section argument that explains the sweep implementation. | An absolute change in section length misses equal-length disjoint sections. |
| [forests](cases/forests) | Unify the three MST edge classes and prove the next paragraph's simultaneous-choice claim. | Constructing a family of optimal trees leaves open whether it contains every optimum. |
| [active-faces](cases/active-faces) | Reorganize an optimality proof around one sparse certificate, including lower-dimensional polyhedra. | Sparsifying the slopes and normals separately loses the joint support bound. |
| [ordered-shortcut](cases/ordered-shortcut) | Replace a reachability recursion with a direct traversal and derive a closed finite computation of every ordered pair cost. | A bisector-only shortcut fails when the crossing lies outside the segment. |
| [crossing-cuts](cases/crossing-cuts) | Reconstruct a real-valued graph labeling from independently optimized binary cuts and prove extremality over every real optimum. | With unequal slab widths, thresholding the weighted sum need not recover the cuts used to construct it. |
| [conditioned-trees](cases/conditioned-trees) | Replace tree enumeration with a determinant and derive a single conditional update, including its projection rank. | Showing that prescribed local trees can be output by Kruskal leaves open whether every optimum is represented. |
| [spectral-jets](cases/spectral-jets) | Replace eigenvalue worksheets by a basis-free cubic expansion through repeated ties. | Dropping the shift in the resolvent changes the third coefficient. |
| [closed-depth](cases/closed-depth) | Recover the exact boundary at a rectangle-depth threshold, including isolated filaments. | Using only the left and right slabs misses features supported on an event line. |
| [laminar-branchings](cases/laminar-branchings) | Count optimal directed trees by combining nested contractions with one cubic cofactor computation per block. | Treating entry weights as independent of the entering head gives incorrect counts. |
| [projection-audit](cases/projection-audit) | Repair a false claim about low-order inclusion probabilities and construct a smallest rational counterexample. | Multiplying triangle equations along absent chords loses the sign on an induced cycle. |

The ordered-shortcut case asks for a missing implementation argument as well as simplification. The candidate must handle reversed clipped projections, unequal perpendicular distances and a segment that degenerates to a point. A grader has a numerical counterexample and a complete reference proof. All briefs, drafts, references and negative edits were written for this suite.

The Astra effort comparison used three independent submissions per effort on conditioned-trees. The separate [explicit follow-up](results/conditioned-trees-explicit/suite/cases/conditioned-trees-explicit/brief.txt) adds one instruction about the all-optima converse. Both versions, their grades and proofs are in [ranking.md](ranking.md). Three further cases and an exploratory counterexample task each used three submissions per effort. [Results and individual proofs](results/effort-battery/RESULTS.md)

## Scores and close calls

The harness saves the full response and extracts a single LaTeX proof environment for grading. Introductory text, Markdown fences and closing notes carry no penalty. Two pdfLaTeX passes check integration and unresolved or multiply defined references. For an obvious mechanical error, review a syntax-only correction and use the repair command below before grading. A missing runner or grader leaves the observation pending. Runs resume completed submissions and grades. Retrying a runner failure may submit the prompt again. Use the same timeout across engines, for example --seconds 600. Use --only astra-high on run to retry one profile.

~~~sh
ruby bench.rb repair runs/pilot --submission ID --proof corrected.tex --reason "Close the emphasis command."
~~~

The command recompiles the corrected proof with the frozen manuscript and reference checks. The grader scores that version on the usual rubric. A verified mechanical repair costs 0.5 points once per submission and preserves its pass eligibility. An independent mathematical gap still scores zero. The review directory keeps the extracted submission in submitted.tex, the corrected proof in proof.tex, and the compiled paper.pdf. The private result records the reason, and submission.json keeps the original response.

Reviewers assign mathematical correctness (0–4), structural improvement (0–4) and clarity (0–2), with written evidence and case-specific mathematical obligations. Mathematical correctness below 4 scores zero. A fully correct edit gets 4 plus structure plus clarity. A pass also requires structure of at least 3 and clarity of at least 1. Thus a cosmetic rewrite of a valid proof can receive partial credit while failing the editing task. Other complete proof strategies qualify. Shortening is a diagnostic measured in whitespace-delimited TeX fields, with no points attached.

The report orders complete runs by total points. Equal totals share a rank, with tied models listed alphabetically. Pass counts are reported separately. Each case has equal weight because the trial fixes the same repetition count throughout. It prints per-case means, failures and mean length reduction on passing edits. Incomplete profiles have a pending mean. Paired wins, ties and losses compare per-case mean scores and show the number of fully paired cases. A case-by-engine pass table flags observed ceilings, floors and incomplete cases. These are descriptive counts for this suite.

For models tied at the top, the duel command prepares a fresh anonymous A/B ballot for each matching case and repetition where both passed. Its grader option selects the grades used for eligibility. A human casts the preference.

~~~sh
ruby bench.rb duel runs/heldout --pair astra-high,neon-high --grader opus-high
~~~

In each duels/ packet read the brief and A.tex and B.tex. Choose the proof you would publish, or a tie. Enter A, B or tie in ballot.json with the decisive reason, then rerun the same command for totals. Packet orientation is randomized independently by trial ID. Compare the pass rates alongside these preferences, which describe only jointly passing submissions.

## Calibrating the grader

The three controls go through the same anonymization, compilation, grading and reporting as model outputs. The reference should pass, the unchanged draft should fail the editing brief, and the deliberately short negative should fail mathematical correctness. The report lists every unexpected or pending control outcome. An automated grader that approves the flawed ordered-shortcut proof has missed a specific testable mathematical error. Inspect its rationale before interpreting close differences. Separate --grader values keep independent reviews. Human adjudication uses review/*/grade.json and the default report.

## Runner settings and trial records

engines.json maps profile names to runner, model ID and optional effort. The Astra low, medium and high profiles request gpt-6.2-astra. The astra-6.3-low and astra-6.3-high profiles request gpt-6.3-astra with their named efforts. The sol-low, sol-medium and sol-high profiles request gpt-6.2-sol at the corresponding effort. The terra-high profile requests gpt-6.1-terra at high effort. Claude requests Opus at medium/high and Fable at that CLI's default effort. The fable-high profile explicitly requests high effort. The agy profiles use the catalog IDs gemini-4-neon-high, gemini-4-hydrogen-{low,medium,high,xhigh}, gemini-4-carbon-medium and gemini-4-carbon-high. These IDs already specify the effort. DeepSeek and GLM use the litellm/lumen routes. The glm-5.3-high profile sends reasoning_effort=high on the GLM 5.3 request. The ember-max profile selects the native max variant of opencode-go/muse-ember-1.1-free and uses the Go account. Supply OPENCODE_API_KEY in the runner environment or connect the Go account in OpenCode. OPENCODE_BIN overrides executable lookup. Edit a copy and pass --config FILE at initialization to use pinned provider IDs.

For a Lumen high-effort profile, an optional fourth array entry sets the maximum output tokens. The qwen4-35b-high-262k diagnostic requests 262144 via max_tokens on the same model as qwen4-35b-high. Set the run deadline with --seconds. Frozen trial profiles preserve the tested budget.

The six-engine follow-up uses Qwen4 35B-A3B at high effort on Lumen and the provider defaults for Nemotron 3 Super 120B-A12B and Qwen3.8 27B. OpenCode Go runs Kimi K3.1 Pro, Qwen4 Max and GLM-5.4 at high effort. The exact selectors are in [engines.json](engines.json).

For a second editorial review, open the anonymous proofs in a trial's `review/<id>/` directory. It contains the candidate's `proof.tex`, the compiled `paper.pdf` when available, and the frozen brief, manuscript, reference and rubric. Open `grade.json` to see the original score after recording your judgment. The candidate's complete returned text is under the `text` key of `private/<id>/submission.json`. Use `plan.json` to reveal model identities. The [ranking](ranking.md) links the LaTeX, raw response and grade for each submission.

Each trial snapshots the selected manuscript files, candidate prompts, rubric and engine mapping. Jobs run one at a time in shuffled order with fresh temporary working directories. Each prompt instructs the model to work from the supplied text. Claude disables tools, Codex disables shell execution and web search, and the OpenCode adapter requests denied tool permissions. agy uses plan/sandbox mode. Local CLI and account settings can still affect runs; the temporary working directory is not an access-control boundary. For a sealed evaluation, make only the model input accessible in the runner account. Record CLI versions and use dated model IDs when available. The requested profile, timestamp and runtime are stored privately; the Claude adapter also records returned model-usage keys. Display aliases alone cannot attest a server-side revision.

The candidate sees the draft, brief and preamble. Graders receive the draft, brief, obligations, a reference and the anonymous submission. The report uses exactly one grading source at a time. Each private job directory contains its raw submission or error. A runner failure returns exit status 2, and the next run retries missing jobs. An invalid model-judge response is retryable. Each trial has an exclusive writer lock.

## Add a manuscript

Follow the [case tutorial](CONTRIBUTING.md) for a worked example, a local suite, and calibration.

## Related work

The bezout case adapts the mathematical statement named imo_1959_p1 in miniF2F. Its manuscript and editing materials are new. This public item makes a reproducible warm-up and has a high chance of being familiar. [miniF2F statement](https://github.com/openai/miniF2F/blob/main/lean/src/test.lean#L584-L590)

ImProver evaluates optimization of existing Lean proofs, including modularity and readability. This benchmark adopts the existing-proof editing setup. Its natural-language mathematical assessment requires a reviewer. [ImProver](https://arxiv.org/abs/2410.04753)

ProofGrader's ProofBench uses expert scores and problem-specific marking schemes for natural-language proofs. This supports giving reviewers concrete obligations and accepting mathematically different solutions. This benchmark adds an independent score for the editorial work. [ProofGrader](https://proofgrader.github.io/)

arXivEdits aligns versions of scientific papers and annotates sentence-level revisions. That is a source of realistic editing patterns; the published annotations do not supply the theorem-specific correctness decisions needed here. The ordered-shortcut case has a research analogue in the backward-pair geometry of segment Fréchet queries. [arXivEdits](https://aclanthology.org/2022.emnlp-main.641/) · [Efficient Fréchet Distance Queries for Segments](https://doi.org/10.4230/LIPIcs.ESA.2022.29)

## Verification

Run ruby test/bench_test.rb for the end-to-end adapter, retry, ranking, PDF and blind-ballot checks. The tests use local CLI stand-ins. All thirteen references, original drafts and intentionally flawed controls compiled in the development environment.

The [ranking](ranking.md) links the live trials and explains their grading coverage.

## Rebuild the website

The [GitHub Pages site](https://sarielhp.github.io/latex-proof-edit-bench/) uses static files from the main branch’s docs directory. Run `ruby tools/site.rb` with Pandoc 3.11 after changing the Markdown pages. The builder reads the same ranking table shown on GitHub and renders the guides and detailed reviews. Commit the generated HTML alongside the source change. The harness itself runs independently of Pandoc.
