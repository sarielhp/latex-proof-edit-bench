# Working on the LaTeX Proof Editing Benchmark

Use Ruby for the harness and ProjectTmp for temporary work. Run commands from this directory. See [GUIDE.md](GUIDE.md) for runner settings and [CONTRIBUTING.md](CONTRIBUTING.md) for new cases. Use runs/ for local experiments. The results/ directory is a historical snapshot. The published comparison lives in [ranking.md](ranking.md).

## Running a comparison

- Use bench.rb for submission, LaTeX compilation and reporting. Resume trials from their existing plan.json and suite/ snapshot. The run command skips completed submissions.
- Schedule the exact requested runner, provider, model and effort. Check the installed catalog when an alias is ambiguous. agy encodes effort in some model IDs. OpenCode accepts a model selector with a variant suffix. Keep credentials in the runner environment.
- Use the same frozen prompt, timeout and rubric for engines on a given case. Record later additions to a comparison as follow-ups. For a new engine on an existing trial, add its configuration and a fresh job ID under the trial lock, then use run with --only.
- Distinguish a provider failure from a submitted proof that fails formatting or compilation. Preserve raw responses, metadata, and successful grades when retrying.

## Grading and publishing

- Grade the anonymous proof from review/ against the frozen brief, downstream text, grading.txt and the case rubric. Write a concrete reason in grade.json before revealing model identities whenever possible. Record any unblinded grading.
- Grade only the uniquely identifiable proof. Preserve surrounding text in the raw response. Extra commentary and Markdown fences carry no penalty. Inspect integration failures before assigning zero. Apply evident syntax-only fixes with bench.rb repair, preserve both versions, and grade the compiled proof. Deduct 0.5 once, with the ordinary pass thresholds. A mathematical gap still scores zero. Proof length is a diagnostic.
- Report the common sampling case for every participant. Use sampling-single as a diagnostic for engines that fail sampling. Use ordered-shortcut to compare passing engines. The crossing-cuts trial compares the two Astra efforts that tied at the top of the original pilot with the geometry leader from the later Lumen and OpenCode Go cohort. Hydrogen high was later tested on the same graph-cut prompt. Keep tier scores separate because the participating groups differ. Report repeated Astra effort runs and the explicitly prompted follow-up separately.
- For repeated effort comparisons, freeze the separation criterion in DESIGN.md, grade under shuffled identifiers, and publish every repetition. Record any case added after reviewing results as a separate experiment.
- Update ranking.md with scores, ties, coverage, and links to submissions. Run the report for each affected trial and check the links. Keep the README focused on operating the harness.

## Checks

Run the offline integration tests with `ruby test/bench_test.rb`. When changing a provider adapter, also verify the requested route and effort using the installed CLI. A passing stand-in test alone cannot confirm live model routing.
