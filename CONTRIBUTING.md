# Add a proof-editing case

A case starts with an existing argument. Give the editor a reason to reorganize it and give the reviewer something concrete to check. The strongest cases include a later sentence that actually uses the new argument.

## 1. Make a working copy

From the repository root, run

```sh
ruby tools/cases.rb new my-lemma
ruby tools/cases.rb check my-lemma
```

This copies the [Bézout warm-up](cases/bezout) to a new directory and checks that all three versions compile in context. The command refuses to overwrite an existing case. Replace all five files before you evaluate a model. No registry or code change is needed.

For a private manuscript, use the following alternative. The command creates a separate suite with its own preamble. Both `local-suite/` and `runs/` are ignored by Git.

```sh
ruby tools/cases.rb new my-lemma local-suite
ruby tools/cases.rb check my-lemma local-suite
ruby bench.rb init runs/private --suite local-suite --cases my-lemma --engines control-reference
ruby bench.rb run runs/private
```

Edit the files before initializing a real trial. Local controls run offline. A live editor receives the excerpt, preamble, and brief. A hosted judge also receives the reference, rubric, and submission.

## 2. Write the five files

| File | Reader | Contents |
|---|---|---|
| [source.tex](cases/bezout/source.tex) | Editor and grader | Definitions, statement, one marked draft proof, and later uses |
| [brief.txt](cases/bezout/brief.txt) | Editor and grader | What the rewrite should accomplish and any permitted standard facts |
| [reference.tex](cases/bezout/reference.tex) | Grader | One complete replacement proof |
| [rubric.txt](cases/bezout/rubric.txt) | Grader | Required reasoning, acceptable alternatives, and a test for a tempting error |
| [negative.tex](cases/bezout/negative.tex) | Calibration | A plausible, compilable proof with a specific mathematical flaw |

### A worked example

Suppose a draft proves an interval bound by splitting into four sign cases. Here is a small case you can paste into the five files to see how the parts fit together.

**source.tex** uses the shared [preamble](preamble.tex). The markers each occupy a line. Omit document wrappers.

```latex
Let $a,b\in\mathbb R$ and $a\le b$.
\begin{lemma}\label{lem:radius}
For every $x\in[a,b]$, $|2x-a-b|\le b-a$.
\end{lemma}
% BEGIN EDIT
\begin{proof}
If $a=b$, both sides vanish. Otherwise split at $(a+b)/2$.
On the left the absolute value is $a+b-2x\le b-a$ since $x\ge a$.
On the right it is $2x-a-b\le b-a$ since $x\le b$.
\end{proof}
% END EDIT
By Lemma~\ref{lem:radius}, the maximum is $b-a$ and the
maximizers are exactly the endpoints.
```

**brief.txt**

> Replace the case split with a single two-sided inequality. Justify the equality claim in the next sentence, including a degenerate interval.

**reference.tex**

```latex
\begin{proof}
Subtracting $a+b$ from $2a\le 2x\le 2b$ gives
$-(b-a)\le 2x-a-b\le b-a$.
Equality on the left occurs exactly at $a$ and on the right
exactly at $b$, with both equalities when $a=b$.
\end{proof}
```

**rubric.txt**

> Require both bounds and all equality cases. Accept a centered interval argument. A division by the interval length needs a separate justification at zero length. A proof of the inequality alone leaves the later maximizer claim unsupported.

**negative.tex**

```latex
\begin{proof}
Since $x\le b$, we have $2x-a-b\le b-a$, hence
$|2x-a-b|\le b-a$ with equality only at $x=b$.
\end{proof}
```

The left endpoint of $[0,1]$ refutes the equality claim. This example is a tutorial. For a competitive case, use a richer argument such as [ordered shortcut](cases/ordered-shortcut) or [crossing cuts](cases/crossing-cuts).

## 3. Check and calibrate

```sh
ruby tools/cases.rb check my-lemma
ruby bench.rb init runs/calibration --cases my-lemma --engines control-reference,control-draft,control-negative
ruby bench.rb run runs/calibration
```

Check the anonymous PDFs in `runs/calibration/review/`. The validator compiles the draft, reference, and supplied negative twice and checks references. Mathematical validity needs review. The negative file is required for the negative control and expected for contributed cases.

Score each anonymous edit in its own `grade.json` with integer subscores and a specific reason. A valid example for the reference above is

```json
{"math":4,"structure":4,"clarity":2,"reason":"The two-sided inequality gives both endpoints and covers a singleton interval."}
```

```sh
ruby bench.rb report runs/calibration
```

Look for `3/3 expected outcomes`. The reference should pass, the unchanged draft should fail the editing objective, and the negative should fail mathematical correctness. An automated reviewer can do this separately with `judge` and `report --grader` as described in the [guide](GUIDE.md).

## 4. Freeze a comparison

```sh
ruby bench.rb init runs/comparison --cases my-lemma --engines astra-6.3-low,astra-6.3-high --reps 3
ruby bench.rb run runs/comparison
```

Choose profiles you have access to. This example uses six live editor calls. Each trial snapshots its inputs at initialization. To try an updated brief, initialize a fresh directory. Use the same timeout and number of attempts for each editor. Report the attempts and missing responses together.

## Contribute upstream

Submit the five case files, a short note on the source and permission to share it, and the decisive failure example. Keep private manuscripts, credentials, and provider logs out of the contribution. Use a new case name for a changed mathematical task so the historical scores stay interpretable.

Run `ruby tools/cases.rb check` and `ruby test/bench_test.rb` before submitting. For a new editor that uses an existing CLI, copy [engines.json](engines.json) to `engines.local.json`, add a profile, and pass `--config engines.local.json` at initialization. For another CLI, see [the adapter](lib/model.rb) and [offline stand-ins](test/bench_test.rb).
