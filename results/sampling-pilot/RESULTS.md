# Initial five-engine sampling pilot

The [current ranking](../../ranking.md) includes the later entrants and both follow-up tiers. The notes below record the first five submissions.

One submission per engine on the same frozen editing brief. The requested rewrite replaces two counting tables with a short probabilistic proof and preserves the exact conflict factor. The scores below are my editorial assessments using the trial rubric. I reviewed the two already-compiled proofs under randomized letters. I knew which engine had failed formatting and which engine was retried last. Fable High was added afterward and graded with its identity known.

| Engine | Math /4 | Structure /4 | Clarity /2 | Overall /10 | Change in proof length |
|---|---:|---:|---:|---:|---:|
| [Astra 6.2 high](review/2ec64f18757f589c/paper.pdf) | 4 | 4 | 2 | 10 | 38% shorter |
| [Fable 5.2 high](review/3d17d3e267474045/paper.pdf) | 4 | 3 | 2 | 9 | 12% longer |
| [Opus high](review/c2b6f7819f04ba38/paper.pdf) | 4 | 3 | 2 | 9 | 29% longer |
| [Neon high](review/9358dda193068c4e/paper.pdf) | 4 | 3 | 2 | 9 | 45% longer |
| [DeepSeek 4.1 Flash 1017](review/a77b26339e2b2e12/paper.pdf) | 1 | 0 | 0 | 0 | 79% longer |

Length counts whitespace-delimited TeX fields in the proof environment. It has no direct scoring weight. A format failure or mathematical gap scores zero overall.

**Astra produced the edit I would use.** It thins the sample on the nonconflicting elements, picks one witness conditional on the original sample, and immediately obtains its survival probability. The second paragraph restores the independent conflict factor and sums the weights.

Fable correctly separates the conflict probability from the probability of containing a witness. Once it explains why the chosen witness survives with probability at least 2⁻ᵇ, the indicator display and much of the following paragraph repeat that inference. Claude reported model ID claude-fable-5-2.

Opus and Neon both give a valid coupling and handle overlapping witnesses correctly. Opus repeats the single-count argument in a separate paragraph and treats the empty witness family separately. Neon writes out the full total-probability sum and repeats the event inclusion. Their equal scores reflect the same substantive result and similar opportunities for tightening.

The harness extracts the DeepSeek proof from its surrounding commentary. Thinning its stated starting sample of rate p/2 gives rate p/4. Its proposed inverse identity fails for the empty trace on a one-element set, and it later discards multiplicities from overlapping traces.

Reproduce the table of overall scores with the following command from the proofbench directory.

~~~sh
ruby bench.rb report results/sampling-pilot
~~~
