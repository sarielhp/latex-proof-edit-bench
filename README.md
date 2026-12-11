# LaTeX Proof Editing Benchmark

**[Ranked by Astra](ranking.md) · [Ranked by Opus](https://sarielhp.github.io/latex-proof-edit-bench/ranking.html?grader=opus#sorting)** · [Tests and best outputs](TESTS.md) · [Models tested](MODELS.md) · [Website](https://sarielhp.github.io/latex-proof-edit-bench/)

**Which AI models can reliably rewrite mathematical proofs, and where do they fail?**

<!-- overview -->
> [!IMPORTANT]
> **Potential grading bias.** We built this suite with GPT-6.3 Astra in Codex, which also assigned the primary scores. The tests and grades may favor Astra’s editing style. Claude Opus high independently agreed on 160 of 179 pass decisions. The rankings broadly agree, with [some striking exceptions](ranking.md#six-matched-edits).

> [!NOTE]
> **Scope.** This initial benchmark tests one proof at a time. It does not yet cover rewriting a long, complex argument that spans several interdependent lemmas and theorems. If there’s enough interest, we’ll add such cases.

Editing mathematical manuscripts is one of the most useful applications of large language models (LLMs), especially when AI generated the first draft. A model can replace a page of case analysis with one argument. It can also quietly lose a case. In our [spanning tree test](cases/conditioned-trees), several models explained how to construct **an** optimal tree when the next paragraph needed a characterization of **every** optimal tree.

Each model rewrites a marked proof in an existing LaTeX manuscript. We compile the paper and grade mathematical correctness, structure, and clarity. **A mathematical gap earns zero.**

[Run the benchmark](GUIDE.md) · [Add a test](CONTRIBUTING.md) · [Read both reviews](opus-grading.md) · [Download all 179 proofs](results/blind-review.zip)

## Credits

Sariel Har-Peled conceived and directed the benchmark. OpenAI Codex developed the harness, wrote the cases, ran the trials, and graded the submissions. Claude Opus high provided the independent review.

[MIT license](LICENSE) · [Sources and related work](GUIDE.md#related-work) · [Data and scoring notes](results/README.md)
