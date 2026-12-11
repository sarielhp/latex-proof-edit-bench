# Reading the December 2026 trials

[Rankings](../ranking.md) · [Both reviews](../opus-grading.md) · [CSV](scores.csv) · [Anonymous ballot](blind-review.zip)

The 38 trial directories contain 179 editor submissions, one unavailable editor slot, and 30 calibration controls. Each CSV row is a scheduled slot. The 28 editor and effort settings include a separate output-budget experiment on Qwen4-35B-A3B high, identified by the extra profile suffix `-262k`. Exclude that diagnostic when comparing standard attempts.

## Trace a score

For example, [the first Astra 6.3 high tree edit](astra63-trees/review/b8cc62a27550bafe/proof.tex) has an [editor prompt](astra63-trees/suite/cases/conditioned-trees/prompt.txt), [raw response](astra63-trees/private/b8cc62a27550bafe/submission.json), [compiled manuscript](astra63-trees/review/b8cc62a27550bafe/paper.pdf), [primary grade](astra63-trees/review/b8cc62a27550bafe/grade.json), and [Opus grade](astra63-trees/judges/opus-high/b8cc62a27550bafe.json).

Within each trial, use `plan.json` to match anonymous IDs to editor profiles and repetitions. The `suite/` directory preserves the exact case version and preamble. The name `private/` refers to information withheld from the reviewer during grading. Its published files contain the editor’s response and run metadata. Executable paths are reduced to program names. Provider session logs are omitted. The failed Qwen slot has a short error summary.

## Reproduce the tables

From the repository root, run

```sh
ruby bench.rb report results/astra63-trees
ruby bench.rb report results/astra63-trees --grader opus-high
ruby tools/leaderboard.rb
ruby tools/scores.rb | diff - results/scores.csv
```

The first command uses the primary grade stored in the manual entry field. In this snapshot Codex performed that review. The second uses a fresh Opus high assessment of each anonymous submission recorded during the experiment. Both commands read saved files offline. The third command prints the matched leaderboard from the CSV. The last command recalculates the CSV from all plans and grading records and prints any differences. Ruby’s CSV library is required for export.

To reproduce the six-edit comparison, filter out controls, exclude the maximum-budget diagnostic, and select sampling, ordered-shortcut, crossing-cuts, and conditioned-trees. Retain profiles with one grade on each of the first three and three tree grades. For each grader, order by pass count then total score, keeping ties. A missing grade has an empty score. Each mathematical failure earns zero. A correct proof can miss the editing threshold. The projection audit is separate.

## Regrade anonymously

Download and unpack the ballot before consulting the identity key. Use the case manuscript and rubric with [the scoring instructions](../grading.txt). Enter one row per submission in `ballot.csv`. Each folder includes the evaluated proof, raw response, and PDF. Two mechanical corrections also include the original proof and repair note. The anonymized ID joins the ballot to the CSV after review.

The published grade files are historical observations. Use a new trial directory under `runs/` to collect more answers. The model names are requested selectors. Provider aliases, effort settings, and CLI behavior can change over time.
