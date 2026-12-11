# LaTeX Proof Edit Bench

**[View the model rankings →](ranking.md)** · [Tests and best outputs](TESTS.md) · [Models tested](MODELS.md) · [Website](https://sarielhp.github.io/latex-proof-edit-bench/)

**Which AI models can reliably rewrite mathematical proofs, and where do they fail?**

<!-- overview -->
Editing mathematical manuscripts is one of the most useful applications of large language models (LLMs), especially when AI generated the first draft. A model can replace a page of case analysis with one argument. It can also quietly lose a case. In our [spanning tree test](cases/conditioned-trees), several models explained how to construct **an** optimal tree when the next paragraph needed a characterization of **every** optimal tree.

Each model rewrites a marked proof in an existing LaTeX manuscript. We compile the paper and grade mathematical correctness, structure, and clarity. **A mathematical gap earns zero.**

[Run the benchmark](GUIDE.md) · [Add a test](CONTRIBUTING.md) · [Read both reviews](opus-grading.md) · [Download all 179 proofs](results/blind-review.zip)

## Credits

Sariel Har-Peled conceived and directed the benchmark. OpenAI Codex developed the harness, wrote the cases, ran the trials, and assigned the primary grades. Claude Opus high independently graded the anonymous submissions.

[MIT license](LICENSE) · [Sources and related work](GUIDE.md#related-work) · [Data and scoring notes](results/README.md)
