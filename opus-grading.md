# Independent Opus high grading

[Matched ranking](ranking.md) · [Rankings by case](#rankings-by-case) · [Calibration](#calibration-controls)

Original grades are Codex reviews entered in the manual scoring field. Both graders are AI systems.

Opus high received the frozen manuscript, editing brief, rubric, reference and anonymous candidate for each of 179 model submissions and 30 calibration controls. Both grading methods ignore surrounding commentary and apply one 0.5-point deduction for a verified mechanical repair. Each call started a fresh Claude session with tools disabled. The original grades and engine identities were withheld.

Among the 179 proofs that Opus read, 106 received exactly the same total score and 73 changed. Both graders passed or failed the same 160 proofs. Opus passed 15 previously failing edits and failed 4 previous passes. The original grader passed 129 and Opus passed 140.

Opus gave the expected verdict on 30/30 controls. Repeated controls are included in that count.


## Pass decisions that changed

### Changes on conditioned-trees

| Submitted proof | Attempt | Original score and reason | Opus score and reason |
|---|---:|---|---|
| [fable-high](results/extra-trees-fable-high/review/6936008556554ce4/proof.tex) · [PDF](results/extra-trees-fable-high/review/6936008556554ce4/paper.pdf) · [raw](results/extra-trees-fable-high/private/6936008556554ce4/submission.json) | 1 | [7 (edit incomplete)](results/extra-trees-fable-high/review/6936008556554ce4/grade.json) | [10 (pass)](results/extra-trees-fable-high/judges/opus-high/6936008556554ce4.json) |
| [fable-high](results/extra-trees-fable-high/review/b9d8fc5d8e071cbd/proof.tex) · [PDF](results/extra-trees-fable-high/review/b9d8fc5d8e071cbd/paper.pdf) · [raw](results/extra-trees-fable-high/private/b9d8fc5d8e071cbd/submission.json) | 2 | [7 (edit incomplete)](results/extra-trees-fable-high/review/b9d8fc5d8e071cbd/grade.json) | [10 (pass)](results/extra-trees-fable-high/judges/opus-high/b9d8fc5d8e071cbd.json) |
| [fable-high](results/extra-trees-fable-high/review/f09d5a2a908b49f2/proof.tex) · [PDF](results/extra-trees-fable-high/review/f09d5a2a908b49f2/paper.pdf) · [raw](results/extra-trees-fable-high/private/f09d5a2a908b49f2/submission.json) | 3 | [7 (edit incomplete)](results/extra-trees-fable-high/review/f09d5a2a908b49f2/grade.json) | [10 (pass)](results/extra-trees-fable-high/judges/opus-high/f09d5a2a908b49f2.json) |
| [hydrogen-xhigh](results/hydrogen-xhigh-trees/review/7df1741d6dc93292/proof.tex) · [PDF](results/hydrogen-xhigh-trees/review/7df1741d6dc93292/paper.pdf) · [raw](results/hydrogen-xhigh-trees/private/7df1741d6dc93292/submission.json) | 3 | [0 (math gap)](results/hydrogen-xhigh-trees/review/7df1741d6dc93292/grade.json) | [10 (pass)](results/hydrogen-xhigh-trees/judges/opus-high/7df1741d6dc93292.json) |
| [opus-medium](results/extra-trees-opus-medium/review/ef385c042d0e7a0c/proof.tex) · [PDF](results/extra-trees-opus-medium/review/ef385c042d0e7a0c/paper.pdf) · [raw](results/extra-trees-opus-medium/private/ef385c042d0e7a0c/submission.json) | 1 | [7 (edit incomplete)](results/extra-trees-opus-medium/review/ef385c042d0e7a0c/grade.json) | [10 (pass)](results/extra-trees-opus-medium/judges/opus-high/ef385c042d0e7a0c.json) |
| [opus-medium](results/extra-trees-opus-medium/review/227533ec8e21cffd/proof.tex) · [PDF](results/extra-trees-opus-medium/review/227533ec8e21cffd/paper.pdf) · [raw](results/extra-trees-opus-medium/private/227533ec8e21cffd/submission.json) | 2 | [0 (math gap)](results/extra-trees-opus-medium/review/227533ec8e21cffd/grade.json) | [10 (pass)](results/extra-trees-opus-medium/judges/opus-high/227533ec8e21cffd.json) |

### Changes on crossing-cuts

| Submitted proof | Attempt | Original score and reason | Opus score and reason |
|---|---:|---|---|
| [fable-high](results/extra-cuts/review/605ff1ddd94fd0dd/proof.tex) · [PDF](results/extra-cuts/review/605ff1ddd94fd0dd/paper.pdf) · [raw](results/extra-cuts/private/605ff1ddd94fd0dd/submission.json) | 1 | [7 (edit incomplete)](results/extra-cuts/review/605ff1ddd94fd0dd/grade.json) | [10 (pass)](results/extra-cuts/judges/opus-high/605ff1ddd94fd0dd.json) |
| [opus-high](results/hard-followup-cuts/review/5cec760e2903e0e1/proof.tex) · [PDF](results/hard-followup-cuts/review/5cec760e2903e0e1/paper.pdf) · [raw](results/hard-followup-cuts/private/5cec760e2903e0e1/submission.json) | 1 | [7 (edit incomplete)](results/hard-followup-cuts/review/5cec760e2903e0e1/grade.json) | [10 (pass)](results/hard-followup-cuts/judges/opus-high/5cec760e2903e0e1.json) |

### Changes on ordered-shortcut

| Submitted proof | Attempt | Original score and reason | Opus score and reason |
|---|---:|---|---|
| [fable-high](results/ordered-shortcut/review/3b478c18c7569c31/proof.tex) · [PDF](results/ordered-shortcut/review/3b478c18c7569c31/paper.pdf) · [raw](results/ordered-shortcut/private/3b478c18c7569c31/submission.json) | 1 | [7 (edit incomplete)](results/ordered-shortcut/review/3b478c18c7569c31/grade.json) | [10 (pass)](results/ordered-shortcut/judges/opus-high/3b478c18c7569c31.json) |
| [glm-5.3-high](results/ordered-shortcut/review/69e97794fc38d46a/proof.tex) · [PDF](results/ordered-shortcut/review/69e97794fc38d46a/paper.pdf) · [raw](results/ordered-shortcut/private/69e97794fc38d46a/submission.json) | 1 | [7 (edit incomplete)](results/ordered-shortcut/review/69e97794fc38d46a/grade.json) | [10 (pass)](results/ordered-shortcut/judges/opus-high/69e97794fc38d46a.json) |
| [glm-5.4-high](results/ordered-shortcut/review/f7249381180de2f3/proof.tex) · [PDF](results/ordered-shortcut/review/f7249381180de2f3/paper.pdf) · [raw](results/ordered-shortcut/private/f7249381180de2f3/submission.json) | 1 | [7 (edit incomplete)](results/ordered-shortcut/review/f7249381180de2f3/grade.json) | [10 (pass)](results/ordered-shortcut/judges/opus-high/f7249381180de2f3.json) |
| [hydrogen-low](results/hydrogen-effort/review/020da6815c670aad/proof.tex) · [PDF](results/hydrogen-effort/review/020da6815c670aad/paper.pdf) · [raw](results/hydrogen-effort/private/020da6815c670aad/submission.json) | 1 | [8 (pass)](results/hydrogen-effort/review/020da6815c670aad/grade.json) | [0 (math gap)](results/hydrogen-effort/judges/opus-high/020da6815c670aad.json) |
| [hydrogen-medium](results/hydrogen-effort/review/cb3bc711646bc05f/proof.tex) · [PDF](results/hydrogen-effort/review/cb3bc711646bc05f/paper.pdf) · [raw](results/hydrogen-effort/private/cb3bc711646bc05f/submission.json) | 1 | [7 (edit incomplete)](results/hydrogen-effort/review/cb3bc711646bc05f/grade.json) | [10 (pass)](results/hydrogen-effort/judges/opus-high/cb3bc711646bc05f.json) |
| [hydrogen-xhigh](results/hydrogen-xhigh/review/885694d92b0573d3/proof.tex) · [PDF](results/hydrogen-xhigh/review/885694d92b0573d3/paper.pdf) · [raw](results/hydrogen-xhigh/private/885694d92b0573d3/submission.json) | 1 | [7 (edit incomplete)](results/hydrogen-xhigh/review/885694d92b0573d3/grade.json) | [10 (pass)](results/hydrogen-xhigh/judges/opus-high/885694d92b0573d3.json) |
| [kimi-k3.1-pro-high](results/ordered-shortcut/review/e963bb93d82ad0d4/proof.tex) · [PDF](results/ordered-shortcut/review/e963bb93d82ad0d4/paper.pdf) · [raw](results/ordered-shortcut/private/e963bb93d82ad0d4/submission.json) | 1 | [9 (pass)](results/ordered-shortcut/review/e963bb93d82ad0d4/grade.json) | [0 (math gap)](results/ordered-shortcut/judges/opus-high/e963bb93d82ad0d4.json) |

### Changes on projection-audit

| Submitted proof | Attempt | Original score and reason | Opus score and reason |
|---|---:|---|---|
| [opus-high](results/hard-followup-audit/review/0011070606dbad2b/proof.tex) · [PDF](results/hard-followup-audit/review/0011070606dbad2b/paper.pdf) · [raw](results/hard-followup-audit/private/0011070606dbad2b/submission.json) | 1 | [7 (edit incomplete)](results/hard-followup-audit/review/0011070606dbad2b/grade.json) | [9 (pass)](results/hard-followup-audit/judges/opus-high/0011070606dbad2b.json) |

### Changes on sampling

| Submitted proof | Attempt | Original score and reason | Opus score and reason |
|---|---:|---|---|
| [qwen4-max-high](results/sampling-pilot/review/6d861f502ab54231/proof.tex) · [PDF](results/sampling-pilot/review/6d861f502ab54231/paper.pdf) · [raw](results/sampling-pilot/private/6d861f502ab54231/submission.json) | 1 | [8 (edit incomplete)](results/sampling-pilot/review/6d861f502ab54231/grade.json) | [9 (pass)](results/sampling-pilot/judges/opus-high/6d861f502ab54231.json) |
| [terra-high](results/terra-high/review/05f6f281f35edd03/proof.tex) · [PDF](results/terra-high/review/05f6f281f35edd03/paper.pdf) · [raw](results/terra-high/private/05f6f281f35edd03/submission.json) | 1 | [8 (pass)](results/terra-high/review/05f6f281f35edd03/grade.json) | [0 (math gap)](results/terra-high/judges/opus-high/05f6f281f35edd03.json) |

### Changes on sampling-single

| Submitted proof | Attempt | Original score and reason | Opus score and reason |
|---|---:|---|---|
| [nemotron-super](results/sampling-single/review/cc4ded026978703e/proof.tex) · [PDF](results/sampling-single/review/cc4ded026978703e/paper.pdf) · [raw](results/sampling-single/private/cc4ded026978703e/submission.json) | 1 | [9 (pass)](results/sampling-single/review/cc4ded026978703e/grade.json) | [0 (math gap)](results/sampling-single/judges/opus-high/cc4ded026978703e.json) |


## Rankings by case

Rank uses pass count, then mean total score. A mathematical gap gives zero overall. An edit can earn partial credit for a correct proof and still miss the structural pass threshold. Each case compares only the participating engines.

### closed-depth

| Engine | Original rank | Opus rank | Original passes | Opus passes | Original mean /10 | Opus mean /10 |
|---|---:|---:|---:|---:|---:|---:|
| astra-high | 1 | 1 | 3 | 3 | 10.00 | 10.00 |
| astra-medium | 1 | 1 | 3 | 3 | 10.00 | 10.00 |

| Submitted proof | Attempt | Original score and reason | Opus score and reason |
|---|---:|---|---|
| [astra-high](results/effort-battery/review/5d4e15f52733fee7/proof.tex) · [PDF](results/effort-battery/review/5d4e15f52733fee7/paper.pdf) · [raw](results/effort-battery/private/5d4e15f52733fee7/submission.json) | 1 | [10 (pass)](results/effort-battery/review/5d4e15f52733fee7/grade.json) | [10 (pass)](results/effort-battery/judges/opus-high/5d4e15f52733fee7.json) |
| [astra-high](results/effort-battery/review/959e622916d70cce/proof.tex) · [PDF](results/effort-battery/review/959e622916d70cce/paper.pdf) · [raw](results/effort-battery/private/959e622916d70cce/submission.json) | 2 | [10 (pass)](results/effort-battery/review/959e622916d70cce/grade.json) | [10 (pass)](results/effort-battery/judges/opus-high/959e622916d70cce.json) |
| [astra-high](results/effort-battery/review/96ea6053a8e1641f/proof.tex) · [PDF](results/effort-battery/review/96ea6053a8e1641f/paper.pdf) · [raw](results/effort-battery/private/96ea6053a8e1641f/submission.json) | 3 | [10 (pass)](results/effort-battery/review/96ea6053a8e1641f/grade.json) | [10 (pass)](results/effort-battery/judges/opus-high/96ea6053a8e1641f.json) |
| [astra-medium](results/effort-battery/review/46819584370a65e8/proof.tex) · [PDF](results/effort-battery/review/46819584370a65e8/paper.pdf) · [raw](results/effort-battery/private/46819584370a65e8/submission.json) | 1 | [10 (pass)](results/effort-battery/review/46819584370a65e8/grade.json) | [10 (pass)](results/effort-battery/judges/opus-high/46819584370a65e8.json) |
| [astra-medium](results/effort-battery/review/0abc25522b006581/proof.tex) · [PDF](results/effort-battery/review/0abc25522b006581/paper.pdf) · [raw](results/effort-battery/private/0abc25522b006581/submission.json) | 2 | [10 (pass)](results/effort-battery/review/0abc25522b006581/grade.json) | [10 (pass)](results/effort-battery/judges/opus-high/0abc25522b006581.json) |
| [astra-medium](results/effort-battery/review/6a81e12b2aec7d44/proof.tex) · [PDF](results/effort-battery/review/6a81e12b2aec7d44/paper.pdf) · [raw](results/effort-battery/private/6a81e12b2aec7d44/submission.json) | 3 | [10 (pass)](results/effort-battery/review/6a81e12b2aec7d44/grade.json) | [10 (pass)](results/effort-battery/judges/opus-high/6a81e12b2aec7d44.json) |

### conditioned-trees

Qwen4 35B high returned two of the three planned tree proofs. The third slot produced no gradeable submission. Its partial results appear below the ranking.

The separate maximum-output diagnostic is documented in [the ranking](ranking.md).

| Engine | Original rank | Opus rank | Original passes | Opus passes | Original mean /10 | Opus mean /10 |
|---|---:|---:|---:|---:|---:|---:|
| astra-6.3-high | 1 | 1 | 3 | 3 | 10.00 | 10.00 |
| carbon-medium | 5 | 1 | 3 | 3 | 8.33 | 10.00 |
| fable-high | 13 | 1 | 0 | 3 | 7.00 | 10.00 |
| sol-high | 1 | 1 | 3 | 3 | 10.00 | 10.00 |
| sol-low | 1 | 1 | 3 | 3 | 10.00 | 10.00 |
| sol-medium | 1 | 1 | 3 | 3 | 10.00 | 10.00 |
| carbon-high | 6 | 7 | 3 | 3 | 8.00 | 9.67 |
| hydrogen-xhigh | 10 | 8 | 2 | 3 | 5.33 | 9.33 |
| neon-high | 6 | 8 | 3 | 3 | 8.00 | 9.33 |
| opus-high | 8 | 10 | 3 | 3 | 7.83 | 9.17 |
| astra-6.3-low | 9 | 11 | 2 | 2 | 6.67 | 6.67 |
| opus-medium | 14 | 11 | 0 | 2 | 2.33 | 6.67 |
| astra-high | 11 | 13 | 1 | 1 | 3.33 | 3.33 |
| hydrogen-high | 12 | 13 | 1 | 1 | 2.67 | 3.33 |
| astra-low | 15 | 15 | 0 | 0 | 0.00 | 0.00 |
| astra-medium | 15 | 15 | 0 | 0 | 0.00 | 0.00 |
| ember-max | 15 | 15 | 0 | 0 | 0.00 | 0.00 |
| hydrogen-low | 15 | 15 | 0 | 0 | 0.00 | 0.00 |
| hydrogen-medium | 15 | 15 | 0 | 0 | 0.00 | 0.00 |
| kimi-k3.1-pro-high | 15 | 15 | 0 | 0 | 0.00 | 0.00 |
| terra-high | 15 | 15 | 0 | 0 | 0.00 | 0.00 |

| Submitted proof | Attempt | Original score and reason | Opus score and reason |
|---|---:|---|---|
| [astra-6.3-high](results/astra63-trees/review/b8cc62a27550bafe/proof.tex) · [PDF](results/astra63-trees/review/b8cc62a27550bafe/paper.pdf) · [raw](results/astra63-trees/private/b8cc62a27550bafe/submission.json) | 1 | [10 (pass)](results/astra63-trees/review/b8cc62a27550bafe/grade.json) | [10 (pass)](results/astra63-trees/judges/opus-high/b8cc62a27550bafe.json) |
| [astra-6.3-high](results/astra63-trees/review/9ae78c622ac24fc6/proof.tex) · [PDF](results/astra63-trees/review/9ae78c622ac24fc6/paper.pdf) · [raw](results/astra63-trees/private/9ae78c622ac24fc6/submission.json) | 2 | [10 (pass)](results/astra63-trees/review/9ae78c622ac24fc6/grade.json) | [10 (pass)](results/astra63-trees/judges/opus-high/9ae78c622ac24fc6.json) |
| [astra-6.3-high](results/astra63-trees/review/a62c346d9c5c2e6e/proof.tex) · [PDF](results/astra63-trees/review/a62c346d9c5c2e6e/paper.pdf) · [raw](results/astra63-trees/private/a62c346d9c5c2e6e/submission.json) | 3 | [10 (pass)](results/astra63-trees/review/a62c346d9c5c2e6e/grade.json) | [10 (pass)](results/astra63-trees/judges/opus-high/a62c346d9c5c2e6e.json) |
| [astra-6.3-low](results/astra63-low-trees/review/f231faaa0c2d2118/proof.tex) · [PDF](results/astra63-low-trees/review/f231faaa0c2d2118/paper.pdf) · [raw](results/astra63-low-trees/private/f231faaa0c2d2118/submission.json) | 1 | [10 (pass)](results/astra63-low-trees/review/f231faaa0c2d2118/grade.json) | [10 (pass)](results/astra63-low-trees/judges/opus-high/f231faaa0c2d2118.json) |
| [astra-6.3-low](results/astra63-low-trees/review/28eda1909f7d465a/proof.tex) · [PDF](results/astra63-low-trees/review/28eda1909f7d465a/paper.pdf) · [raw](results/astra63-low-trees/private/28eda1909f7d465a/submission.json) | 2 | [0 (math gap)](results/astra63-low-trees/review/28eda1909f7d465a/grade.json) | [0 (math gap)](results/astra63-low-trees/judges/opus-high/28eda1909f7d465a.json) |
| [astra-6.3-low](results/astra63-low-trees/review/70bc0e4a34d0b019/proof.tex) · [PDF](results/astra63-low-trees/review/70bc0e4a34d0b019/paper.pdf) · [raw](results/astra63-low-trees/private/70bc0e4a34d0b019/submission.json) | 3 | [10 (pass)](results/astra63-low-trees/review/70bc0e4a34d0b019/grade.json) | [10 (pass)](results/astra63-low-trees/judges/opus-high/70bc0e4a34d0b019.json) |
| [astra-high](results/conditioned-trees/review/079f2d8ec26a0c6d/proof.tex) · [PDF](results/conditioned-trees/review/079f2d8ec26a0c6d/paper.pdf) · [raw](results/conditioned-trees/private/079f2d8ec26a0c6d/submission.json) | 1 | [10 (pass)](results/conditioned-trees/review/079f2d8ec26a0c6d/grade.json) | [10 (pass)](results/conditioned-trees/judges/opus-high/079f2d8ec26a0c6d.json) |
| [astra-high](results/conditioned-trees/review/0357000c0e3c7f7a/proof.tex) · [PDF](results/conditioned-trees/review/0357000c0e3c7f7a/paper.pdf) · [raw](results/conditioned-trees/private/0357000c0e3c7f7a/submission.json) | 2 | [0 (math gap)](results/conditioned-trees/review/0357000c0e3c7f7a/grade.json) | [0 (math gap)](results/conditioned-trees/judges/opus-high/0357000c0e3c7f7a.json) |
| [astra-high](results/conditioned-trees/review/885e8c2ddc12f507/proof.tex) · [PDF](results/conditioned-trees/review/885e8c2ddc12f507/paper.pdf) · [raw](results/conditioned-trees/private/885e8c2ddc12f507/submission.json) | 3 | [0 (math gap)](results/conditioned-trees/review/885e8c2ddc12f507/grade.json) | [0 (math gap)](results/conditioned-trees/judges/opus-high/885e8c2ddc12f507.json) |
| [astra-low](results/astra-low-sol-high-trees/review/2c9bff54a30394c2/proof.tex) · [PDF](results/astra-low-sol-high-trees/review/2c9bff54a30394c2/paper.pdf) · [raw](results/astra-low-sol-high-trees/private/2c9bff54a30394c2/submission.json) | 1 | [0 (math gap)](results/astra-low-sol-high-trees/review/2c9bff54a30394c2/grade.json) | [0 (math gap)](results/astra-low-sol-high-trees/judges/opus-high/2c9bff54a30394c2.json) |
| [astra-low](results/astra-low-sol-high-trees/review/edb87c14b8833312/proof.tex) · [PDF](results/astra-low-sol-high-trees/review/edb87c14b8833312/paper.pdf) · [raw](results/astra-low-sol-high-trees/private/edb87c14b8833312/submission.json) | 2 | [0 (math gap)](results/astra-low-sol-high-trees/review/edb87c14b8833312/grade.json) | [0 (math gap)](results/astra-low-sol-high-trees/judges/opus-high/edb87c14b8833312.json) |
| [astra-low](results/astra-low-sol-high-trees/review/c2f73831c5f387d0/proof.tex) · [PDF](results/astra-low-sol-high-trees/review/c2f73831c5f387d0/paper.pdf) · [raw](results/astra-low-sol-high-trees/private/c2f73831c5f387d0/submission.json) | 3 | [0 (math gap)](results/astra-low-sol-high-trees/review/c2f73831c5f387d0/grade.json) | [0 (math gap)](results/astra-low-sol-high-trees/judges/opus-high/c2f73831c5f387d0.json) |
| [astra-medium](results/conditioned-trees/review/922f85a1516cc31f/proof.tex) · [PDF](results/conditioned-trees/review/922f85a1516cc31f/paper.pdf) · [raw](results/conditioned-trees/private/922f85a1516cc31f/submission.json) | 1 | [0 (math gap)](results/conditioned-trees/review/922f85a1516cc31f/grade.json) | [0 (math gap)](results/conditioned-trees/judges/opus-high/922f85a1516cc31f.json) |
| [astra-medium](results/conditioned-trees/review/bb9b14b1322241dd/proof.tex) · [PDF](results/conditioned-trees/review/bb9b14b1322241dd/paper.pdf) · [raw](results/conditioned-trees/private/bb9b14b1322241dd/submission.json) | 2 | [0 (math gap)](results/conditioned-trees/review/bb9b14b1322241dd/grade.json) | [0 (math gap)](results/conditioned-trees/judges/opus-high/bb9b14b1322241dd.json) |
| [astra-medium](results/conditioned-trees/review/61c8c4f9687c9abd/proof.tex) · [PDF](results/conditioned-trees/review/61c8c4f9687c9abd/paper.pdf) · [raw](results/conditioned-trees/private/61c8c4f9687c9abd/submission.json) | 3 | [0 (math gap)](results/conditioned-trees/review/61c8c4f9687c9abd/grade.json) | [0 (math gap)](results/conditioned-trees/judges/opus-high/61c8c4f9687c9abd.json) |
| [carbon-high](results/hard-followup-trees/review/1a0f72254d5b1248/proof.tex) · [PDF](results/hard-followup-trees/review/1a0f72254d5b1248/paper.pdf) · [raw](results/hard-followup-trees/private/1a0f72254d5b1248/submission.json) | 1 | [8 (pass)](results/hard-followup-trees/review/1a0f72254d5b1248/grade.json) | [9 (pass)](results/hard-followup-trees/judges/opus-high/1a0f72254d5b1248.json) |
| [carbon-high](results/hard-followup-trees/review/2fdeaafada90391c/proof.tex) · [PDF](results/hard-followup-trees/review/2fdeaafada90391c/paper.pdf) · [raw](results/hard-followup-trees/private/2fdeaafada90391c/submission.json) | 2 | [8 (pass)](results/hard-followup-trees/review/2fdeaafada90391c/grade.json) | [10 (pass)](results/hard-followup-trees/judges/opus-high/2fdeaafada90391c.json) |
| [carbon-high](results/hard-followup-trees/review/9700e1fa08f2eefd/proof.tex) · [PDF](results/hard-followup-trees/review/9700e1fa08f2eefd/paper.pdf) · [raw](results/hard-followup-trees/private/9700e1fa08f2eefd/submission.json) | 3 | [8 (pass)](results/hard-followup-trees/review/9700e1fa08f2eefd/grade.json) | [10 (pass)](results/hard-followup-trees/judges/opus-high/9700e1fa08f2eefd.json) |
| [carbon-medium](results/hard-followup-trees/review/c4cd2c095bd23807/proof.tex) · [PDF](results/hard-followup-trees/review/c4cd2c095bd23807/paper.pdf) · [raw](results/hard-followup-trees/private/c4cd2c095bd23807/submission.json) | 1 | [9 (pass)](results/hard-followup-trees/review/c4cd2c095bd23807/grade.json) | [10 (pass)](results/hard-followup-trees/judges/opus-high/c4cd2c095bd23807.json) |
| [carbon-medium](results/hard-followup-trees/review/96340d8901f011f7/proof.tex) · [PDF](results/hard-followup-trees/review/96340d8901f011f7/paper.pdf) · [raw](results/hard-followup-trees/private/96340d8901f011f7/submission.json) | 2 | [8 (pass)](results/hard-followup-trees/review/96340d8901f011f7/grade.json) | [10 (pass)](results/hard-followup-trees/judges/opus-high/96340d8901f011f7.json) |
| [carbon-medium](results/hard-followup-trees/review/fd6e609d6c0ca620/proof.tex) · [PDF](results/hard-followup-trees/review/fd6e609d6c0ca620/paper.pdf) · [raw](results/hard-followup-trees/private/fd6e609d6c0ca620/submission.json) | 3 | [8 (pass)](results/hard-followup-trees/review/fd6e609d6c0ca620/grade.json) | [10 (pass)](results/hard-followup-trees/judges/opus-high/fd6e609d6c0ca620.json) |
| [ember-max](results/extra-trees-ember-max/review/94dfc88bb481a5dd/proof.tex) · [PDF](results/extra-trees-ember-max/review/94dfc88bb481a5dd/paper.pdf) · [raw](results/extra-trees-ember-max/private/94dfc88bb481a5dd/submission.json) | 1 | [0 (math gap)](results/extra-trees-ember-max/review/94dfc88bb481a5dd/grade.json) | [0 (math gap)](results/extra-trees-ember-max/judges/opus-high/94dfc88bb481a5dd.json) |
| [ember-max](results/extra-trees-ember-max/review/4881d41e48efefd6/proof.tex) · [PDF](results/extra-trees-ember-max/review/4881d41e48efefd6/paper.pdf) · [raw](results/extra-trees-ember-max/private/4881d41e48efefd6/submission.json) | 2 | [0 (math gap)](results/extra-trees-ember-max/review/4881d41e48efefd6/grade.json) | [0 (math gap)](results/extra-trees-ember-max/judges/opus-high/4881d41e48efefd6.json) |
| [ember-max](results/extra-trees-ember-max/review/69b9221534b2aada/proof.tex) · [PDF](results/extra-trees-ember-max/review/69b9221534b2aada/paper.pdf) · [raw](results/extra-trees-ember-max/private/69b9221534b2aada/submission.json) | 3 | [0 (math gap)](results/extra-trees-ember-max/review/69b9221534b2aada/grade.json) | [0 (math gap)](results/extra-trees-ember-max/judges/opus-high/69b9221534b2aada.json) |
| [fable-high](results/extra-trees-fable-high/review/6936008556554ce4/proof.tex) · [PDF](results/extra-trees-fable-high/review/6936008556554ce4/paper.pdf) · [raw](results/extra-trees-fable-high/private/6936008556554ce4/submission.json) | 1 | [7 (edit incomplete)](results/extra-trees-fable-high/review/6936008556554ce4/grade.json) | [10 (pass)](results/extra-trees-fable-high/judges/opus-high/6936008556554ce4.json) |
| [fable-high](results/extra-trees-fable-high/review/b9d8fc5d8e071cbd/proof.tex) · [PDF](results/extra-trees-fable-high/review/b9d8fc5d8e071cbd/paper.pdf) · [raw](results/extra-trees-fable-high/private/b9d8fc5d8e071cbd/submission.json) | 2 | [7 (edit incomplete)](results/extra-trees-fable-high/review/b9d8fc5d8e071cbd/grade.json) | [10 (pass)](results/extra-trees-fable-high/judges/opus-high/b9d8fc5d8e071cbd.json) |
| [fable-high](results/extra-trees-fable-high/review/f09d5a2a908b49f2/proof.tex) · [PDF](results/extra-trees-fable-high/review/f09d5a2a908b49f2/paper.pdf) · [raw](results/extra-trees-fable-high/private/f09d5a2a908b49f2/submission.json) | 3 | [7 (edit incomplete)](results/extra-trees-fable-high/review/f09d5a2a908b49f2/grade.json) | [10 (pass)](results/extra-trees-fable-high/judges/opus-high/f09d5a2a908b49f2.json) |
| [hydrogen-high](results/hydrogen-trees/review/419b298ca9c6c2ea/proof.tex) · [PDF](results/hydrogen-trees/review/419b298ca9c6c2ea/paper.pdf) · [raw](results/hydrogen-trees/private/419b298ca9c6c2ea/submission.json) | 1 | [0 (math gap)](results/hydrogen-trees/review/419b298ca9c6c2ea/grade.json) | [0 (math gap)](results/hydrogen-trees/judges/opus-high/419b298ca9c6c2ea.json) |
| [hydrogen-high](results/hydrogen-trees/review/de008b69cfd7d49f/proof.tex) · [PDF](results/hydrogen-trees/review/de008b69cfd7d49f/paper.pdf) · [raw](results/hydrogen-trees/private/de008b69cfd7d49f/submission.json) | 2 | [0 (math gap)](results/hydrogen-trees/review/de008b69cfd7d49f/grade.json) | [0 (math gap)](results/hydrogen-trees/judges/opus-high/de008b69cfd7d49f.json) |
| [hydrogen-high](results/hydrogen-trees/review/55dec6b05db5c7b1/proof.tex) · [PDF](results/hydrogen-trees/review/55dec6b05db5c7b1/paper.pdf) · [raw](results/hydrogen-trees/private/55dec6b05db5c7b1/submission.json) | 3 | [8 (pass)](results/hydrogen-trees/review/55dec6b05db5c7b1/grade.json) | [10 (pass)](results/hydrogen-trees/judges/opus-high/55dec6b05db5c7b1.json) |
| [hydrogen-low](results/hydrogen-effort-trees/review/57bca3f6afc5e2f8/proof.tex) · [PDF](results/hydrogen-effort-trees/review/57bca3f6afc5e2f8/paper.pdf) · [raw](results/hydrogen-effort-trees/private/57bca3f6afc5e2f8/submission.json) | 1 | [0 (math gap)](results/hydrogen-effort-trees/review/57bca3f6afc5e2f8/grade.json) | [0 (math gap)](results/hydrogen-effort-trees/judges/opus-high/57bca3f6afc5e2f8.json) |
| [hydrogen-low](results/hydrogen-effort-trees/review/0551dfa236f59c73/proof.tex) · [PDF](results/hydrogen-effort-trees/review/0551dfa236f59c73/paper.pdf) · [raw](results/hydrogen-effort-trees/private/0551dfa236f59c73/submission.json) | 2 | [0 (math gap)](results/hydrogen-effort-trees/review/0551dfa236f59c73/grade.json) | [0 (math gap)](results/hydrogen-effort-trees/judges/opus-high/0551dfa236f59c73.json) |
| [hydrogen-low](results/hydrogen-effort-trees/review/014d24c368db87b7/proof.tex) · [PDF](results/hydrogen-effort-trees/review/014d24c368db87b7/paper.pdf) · [raw](results/hydrogen-effort-trees/private/014d24c368db87b7/submission.json) | 3 | [0 (math gap)](results/hydrogen-effort-trees/review/014d24c368db87b7/grade.json) | [0 (math gap)](results/hydrogen-effort-trees/judges/opus-high/014d24c368db87b7.json) |
| [hydrogen-medium](results/hydrogen-effort-trees/review/d1e14b78be028ffe/proof.tex) · [PDF](results/hydrogen-effort-trees/review/d1e14b78be028ffe/paper.pdf) · [raw](results/hydrogen-effort-trees/private/d1e14b78be028ffe/submission.json) | 1 | [0 (math gap)](results/hydrogen-effort-trees/review/d1e14b78be028ffe/grade.json) | [0 (math gap)](results/hydrogen-effort-trees/judges/opus-high/d1e14b78be028ffe.json) |
| [hydrogen-medium](results/hydrogen-effort-trees/review/2339010ff9ebdf0b/proof.tex) · [PDF](results/hydrogen-effort-trees/review/2339010ff9ebdf0b/paper.pdf) · [raw](results/hydrogen-effort-trees/private/2339010ff9ebdf0b/submission.json) | 2 | [0 (math gap)](results/hydrogen-effort-trees/review/2339010ff9ebdf0b/grade.json) | [0 (math gap)](results/hydrogen-effort-trees/judges/opus-high/2339010ff9ebdf0b.json) |
| [hydrogen-medium](results/hydrogen-effort-trees/review/adcc2cd39976eed8/proof.tex) · [PDF](results/hydrogen-effort-trees/review/adcc2cd39976eed8/paper.pdf) · [raw](results/hydrogen-effort-trees/private/adcc2cd39976eed8/submission.json) | 3 | [0 (math gap)](results/hydrogen-effort-trees/review/adcc2cd39976eed8/grade.json) | [0 (math gap)](results/hydrogen-effort-trees/judges/opus-high/adcc2cd39976eed8.json) |
| [hydrogen-xhigh](results/hydrogen-xhigh-trees/review/174dd80176afc4eb/proof.tex) · [PDF](results/hydrogen-xhigh-trees/review/174dd80176afc4eb/paper.pdf) · [raw](results/hydrogen-xhigh-trees/private/174dd80176afc4eb/submission.json) | 1 | [8 (pass)](results/hydrogen-xhigh-trees/review/174dd80176afc4eb/grade.json) | [9 (pass)](results/hydrogen-xhigh-trees/judges/opus-high/174dd80176afc4eb.json) |
| [hydrogen-xhigh](results/hydrogen-xhigh-trees/review/f21e4e5b4bae17e2/proof.tex) · [PDF](results/hydrogen-xhigh-trees/review/f21e4e5b4bae17e2/paper.pdf) · [raw](results/hydrogen-xhigh-trees/private/f21e4e5b4bae17e2/submission.json) | 2 | [8 (pass)](results/hydrogen-xhigh-trees/review/f21e4e5b4bae17e2/grade.json) | [9 (pass)](results/hydrogen-xhigh-trees/judges/opus-high/f21e4e5b4bae17e2.json) |
| [hydrogen-xhigh](results/hydrogen-xhigh-trees/review/7df1741d6dc93292/proof.tex) · [PDF](results/hydrogen-xhigh-trees/review/7df1741d6dc93292/paper.pdf) · [raw](results/hydrogen-xhigh-trees/private/7df1741d6dc93292/submission.json) | 3 | [0 (math gap)](results/hydrogen-xhigh-trees/review/7df1741d6dc93292/grade.json) | [10 (pass)](results/hydrogen-xhigh-trees/judges/opus-high/7df1741d6dc93292.json) |
| [kimi-k3.1-pro-high](results/qk-trees-kimi/review/741c0828a26ff74f/proof.tex) · [PDF](results/qk-trees-kimi/review/741c0828a26ff74f/paper.pdf) · [raw](results/qk-trees-kimi/private/741c0828a26ff74f/submission.json) | 1 | [0 (math gap)](results/qk-trees-kimi/review/741c0828a26ff74f/grade.json) | [0 (math gap)](results/qk-trees-kimi/judges/opus-high/741c0828a26ff74f.json) |
| [kimi-k3.1-pro-high](results/qk-trees-kimi/review/5360387fe435f4bc/proof.tex) · [PDF](results/qk-trees-kimi/review/5360387fe435f4bc/paper.pdf) · [raw](results/qk-trees-kimi/private/5360387fe435f4bc/submission.json) | 2 | [0 (math gap)](results/qk-trees-kimi/review/5360387fe435f4bc/grade.json) | [0 (math gap)](results/qk-trees-kimi/judges/opus-high/5360387fe435f4bc.json) |
| [kimi-k3.1-pro-high](results/qk-trees-kimi/review/d41f0d111a4ef0cd/proof.tex) · [PDF](results/qk-trees-kimi/review/d41f0d111a4ef0cd/paper.pdf) · [raw](results/qk-trees-kimi/private/d41f0d111a4ef0cd/submission.json) | 3 | [0 (math gap)](results/qk-trees-kimi/review/d41f0d111a4ef0cd/grade.json) | [0 (math gap)](results/qk-trees-kimi/judges/opus-high/d41f0d111a4ef0cd.json) |
| [neon-high](results/hard-followup-trees/review/5bc23ad3bfda0ab9/proof.tex) · [PDF](results/hard-followup-trees/review/5bc23ad3bfda0ab9/paper.pdf) · [raw](results/hard-followup-trees/private/5bc23ad3bfda0ab9/submission.json) | 1 | [8 (pass)](results/hard-followup-trees/review/5bc23ad3bfda0ab9/grade.json) | [10 (pass)](results/hard-followup-trees/judges/opus-high/5bc23ad3bfda0ab9.json) |
| [neon-high](results/hard-followup-trees/review/12d129263d315cdb/proof.tex) · [PDF](results/hard-followup-trees/review/12d129263d315cdb/paper.pdf) · [raw](results/hard-followup-trees/private/12d129263d315cdb/submission.json) | 2 | [8 (pass)](results/hard-followup-trees/review/12d129263d315cdb/grade.json) | [9 (pass)](results/hard-followup-trees/judges/opus-high/12d129263d315cdb.json) |
| [neon-high](results/hard-followup-trees/review/541aae393bc7109a/proof.tex) · [PDF](results/hard-followup-trees/review/541aae393bc7109a/paper.pdf) · [raw](results/hard-followup-trees/private/541aae393bc7109a/submission.json) | 3 | [8 (pass)](results/hard-followup-trees/review/541aae393bc7109a/grade.json) | [9 (pass)](results/hard-followup-trees/judges/opus-high/541aae393bc7109a.json) |
| [opus-high](results/hard-followup-trees/review/26cb5436bf698ddd/proof.tex) · [PDF](results/hard-followup-trees/review/26cb5436bf698ddd/paper.pdf) · [raw](results/hard-followup-trees/private/26cb5436bf698ddd/submission.json) | 1 | [8 (pass)](results/hard-followup-trees/review/26cb5436bf698ddd/grade.json) | [9 (pass)](results/hard-followup-trees/judges/opus-high/26cb5436bf698ddd.json) |
| [opus-high](results/hard-followup-trees/review/2f831aa9e38b3095/proof.tex) · [PDF](results/hard-followup-trees/review/2f831aa9e38b3095/paper.pdf) · [raw](results/hard-followup-trees/private/2f831aa9e38b3095/submission.json) | 2 | [7.5 (pass)](results/hard-followup-trees/review/2f831aa9e38b3095/grade.json) | [9.5 (pass)](results/hard-followup-trees/judges/opus-high/2f831aa9e38b3095.json) |
| [opus-high](results/hard-followup-trees/review/a8e34cdf167d51d1/proof.tex) · [PDF](results/hard-followup-trees/review/a8e34cdf167d51d1/paper.pdf) · [raw](results/hard-followup-trees/private/a8e34cdf167d51d1/submission.json) | 3 | [8 (pass)](results/hard-followup-trees/review/a8e34cdf167d51d1/grade.json) | [9 (pass)](results/hard-followup-trees/judges/opus-high/a8e34cdf167d51d1.json) |
| [opus-medium](results/extra-trees-opus-medium/review/ef385c042d0e7a0c/proof.tex) · [PDF](results/extra-trees-opus-medium/review/ef385c042d0e7a0c/paper.pdf) · [raw](results/extra-trees-opus-medium/private/ef385c042d0e7a0c/submission.json) | 1 | [7 (edit incomplete)](results/extra-trees-opus-medium/review/ef385c042d0e7a0c/grade.json) | [10 (pass)](results/extra-trees-opus-medium/judges/opus-high/ef385c042d0e7a0c.json) |
| [opus-medium](results/extra-trees-opus-medium/review/227533ec8e21cffd/proof.tex) · [PDF](results/extra-trees-opus-medium/review/227533ec8e21cffd/paper.pdf) · [raw](results/extra-trees-opus-medium/private/227533ec8e21cffd/submission.json) | 2 | [0 (math gap)](results/extra-trees-opus-medium/review/227533ec8e21cffd/grade.json) | [10 (pass)](results/extra-trees-opus-medium/judges/opus-high/227533ec8e21cffd.json) |
| [opus-medium](results/extra-trees-opus-medium/review/85fb594675beaf83/proof.tex) · [PDF](results/extra-trees-opus-medium/review/85fb594675beaf83/paper.pdf) · [raw](results/extra-trees-opus-medium/private/85fb594675beaf83/submission.json) | 3 | [0 (math gap)](results/extra-trees-opus-medium/review/85fb594675beaf83/grade.json) | [0 (math gap)](results/extra-trees-opus-medium/judges/opus-high/85fb594675beaf83.json) |
| [qwen4-35b-high](results/qk-trees-qwen/review/b37ad6d636433ab4/proof.tex) · [PDF](results/qk-trees-qwen/review/b37ad6d636433ab4/paper.pdf) · [raw](results/qk-trees-qwen/private/b37ad6d636433ab4/submission.json) | 2 | [0 (math gap)](results/qk-trees-qwen/review/b37ad6d636433ab4/grade.json) | [0 (math gap)](results/qk-trees-qwen/judges/opus-high/b37ad6d636433ab4.json) |
| [qwen4-35b-high](results/qk-trees-qwen/review/3d17e04b28b8472b/proof.tex) · [PDF](results/qk-trees-qwen/review/3d17e04b28b8472b/paper.pdf) · [raw](results/qk-trees-qwen/private/3d17e04b28b8472b/submission.json) | 3 | [0 (math gap)](results/qk-trees-qwen/review/3d17e04b28b8472b/grade.json) | [0 (math gap)](results/qk-trees-qwen/judges/opus-high/3d17e04b28b8472b.json) |
| [qwen4-35b-high-262k](results/qwen-max-output-trees/review/9ba62d9801c122c1/proof.tex) · [PDF](results/qwen-max-output-trees/review/9ba62d9801c122c1/paper.pdf) · [raw](results/qwen-max-output-trees/private/9ba62d9801c122c1/submission.json) | 1 | [0 (math gap)](results/qwen-max-output-trees/review/9ba62d9801c122c1/grade.json) | [0 (math gap)](results/qwen-max-output-trees/judges/opus-high/9ba62d9801c122c1.json) |
| [sol-high](results/astra-low-sol-high-trees/review/af97f2b146e30386/proof.tex) · [PDF](results/astra-low-sol-high-trees/review/af97f2b146e30386/paper.pdf) · [raw](results/astra-low-sol-high-trees/private/af97f2b146e30386/submission.json) | 1 | [10 (pass)](results/astra-low-sol-high-trees/review/af97f2b146e30386/grade.json) | [10 (pass)](results/astra-low-sol-high-trees/judges/opus-high/af97f2b146e30386.json) |
| [sol-high](results/astra-low-sol-high-trees/review/96749ee19a61c741/proof.tex) · [PDF](results/astra-low-sol-high-trees/review/96749ee19a61c741/paper.pdf) · [raw](results/astra-low-sol-high-trees/private/96749ee19a61c741/submission.json) | 2 | [10 (pass)](results/astra-low-sol-high-trees/review/96749ee19a61c741/grade.json) | [10 (pass)](results/astra-low-sol-high-trees/judges/opus-high/96749ee19a61c741.json) |
| [sol-high](results/astra-low-sol-high-trees/review/b0eb796e8a12b49d/proof.tex) · [PDF](results/astra-low-sol-high-trees/review/b0eb796e8a12b49d/paper.pdf) · [raw](results/astra-low-sol-high-trees/private/b0eb796e8a12b49d/submission.json) | 3 | [10 (pass)](results/astra-low-sol-high-trees/review/b0eb796e8a12b49d/grade.json) | [10 (pass)](results/astra-low-sol-high-trees/judges/opus-high/b0eb796e8a12b49d.json) |
| [sol-low](results/sol-effort-trees/review/d17aa6ecf369d8da/proof.tex) · [PDF](results/sol-effort-trees/review/d17aa6ecf369d8da/paper.pdf) · [raw](results/sol-effort-trees/private/d17aa6ecf369d8da/submission.json) | 1 | [10 (pass)](results/sol-effort-trees/review/d17aa6ecf369d8da/grade.json) | [10 (pass)](results/sol-effort-trees/judges/opus-high/d17aa6ecf369d8da.json) |
| [sol-low](results/sol-effort-trees/review/b4aa534d5352c345/proof.tex) · [PDF](results/sol-effort-trees/review/b4aa534d5352c345/paper.pdf) · [raw](results/sol-effort-trees/private/b4aa534d5352c345/submission.json) | 2 | [10 (pass)](results/sol-effort-trees/review/b4aa534d5352c345/grade.json) | [10 (pass)](results/sol-effort-trees/judges/opus-high/b4aa534d5352c345.json) |
| [sol-low](results/sol-effort-trees/review/1ad37714c66decda/proof.tex) · [PDF](results/sol-effort-trees/review/1ad37714c66decda/paper.pdf) · [raw](results/sol-effort-trees/private/1ad37714c66decda/submission.json) | 3 | [10 (pass)](results/sol-effort-trees/review/1ad37714c66decda/grade.json) | [10 (pass)](results/sol-effort-trees/judges/opus-high/1ad37714c66decda.json) |
| [sol-medium](results/sol-effort-trees/review/5bed7e6d1b446e56/proof.tex) · [PDF](results/sol-effort-trees/review/5bed7e6d1b446e56/paper.pdf) · [raw](results/sol-effort-trees/private/5bed7e6d1b446e56/submission.json) | 1 | [10 (pass)](results/sol-effort-trees/review/5bed7e6d1b446e56/grade.json) | [10 (pass)](results/sol-effort-trees/judges/opus-high/5bed7e6d1b446e56.json) |
| [sol-medium](results/sol-effort-trees/review/3d1f397b48c1da14/proof.tex) · [PDF](results/sol-effort-trees/review/3d1f397b48c1da14/paper.pdf) · [raw](results/sol-effort-trees/private/3d1f397b48c1da14/submission.json) | 2 | [10 (pass)](results/sol-effort-trees/review/3d1f397b48c1da14/grade.json) | [10 (pass)](results/sol-effort-trees/judges/opus-high/3d1f397b48c1da14.json) |
| [sol-medium](results/sol-effort-trees/review/a86c94e5515f89eb/proof.tex) · [PDF](results/sol-effort-trees/review/a86c94e5515f89eb/paper.pdf) · [raw](results/sol-effort-trees/private/a86c94e5515f89eb/submission.json) | 3 | [10 (pass)](results/sol-effort-trees/review/a86c94e5515f89eb/grade.json) | [10 (pass)](results/sol-effort-trees/judges/opus-high/a86c94e5515f89eb.json) |
| [terra-high](results/terra-high-trees/review/34d81e0f4bfe7df9/proof.tex) · [PDF](results/terra-high-trees/review/34d81e0f4bfe7df9/paper.pdf) · [raw](results/terra-high-trees/private/34d81e0f4bfe7df9/submission.json) | 1 | [0 (math gap)](results/terra-high-trees/review/34d81e0f4bfe7df9/grade.json) | [0 (math gap)](results/terra-high-trees/judges/opus-high/34d81e0f4bfe7df9.json) |
| [terra-high](results/terra-high-trees/review/73419f079546cfd3/proof.tex) · [PDF](results/terra-high-trees/review/73419f079546cfd3/paper.pdf) · [raw](results/terra-high-trees/private/73419f079546cfd3/submission.json) | 2 | [0 (math gap)](results/terra-high-trees/review/73419f079546cfd3/grade.json) | [0 (math gap)](results/terra-high-trees/judges/opus-high/73419f079546cfd3.json) |
| [terra-high](results/terra-high-trees/review/a7333ec2c2b4bee6/proof.tex) · [PDF](results/terra-high-trees/review/a7333ec2c2b4bee6/paper.pdf) · [raw](results/terra-high-trees/private/a7333ec2c2b4bee6/submission.json) | 3 | [0 (math gap)](results/terra-high-trees/review/a7333ec2c2b4bee6/grade.json) | [0 (math gap)](results/terra-high-trees/judges/opus-high/a7333ec2c2b4bee6.json) |

### conditioned-trees-explicit

| Engine | Original rank | Opus rank | Original passes | Opus passes | Original mean /10 | Opus mean /10 |
|---|---:|---:|---:|---:|---:|---:|
| astra-high | 1 | 1 | 1 | 1 | 10.00 | 10.00 |
| astra-medium | 1 | 1 | 1 | 1 | 10.00 | 10.00 |

| Submitted proof | Attempt | Original score and reason | Opus score and reason |
|---|---:|---|---|
| [astra-high](results/conditioned-trees-explicit/review/6479b234b3f26381/proof.tex) · [PDF](results/conditioned-trees-explicit/review/6479b234b3f26381/paper.pdf) · [raw](results/conditioned-trees-explicit/private/6479b234b3f26381/submission.json) | 1 | [10 (pass)](results/conditioned-trees-explicit/review/6479b234b3f26381/grade.json) | [10 (pass)](results/conditioned-trees-explicit/judges/opus-high/6479b234b3f26381.json) |
| [astra-medium](results/conditioned-trees-explicit/review/021f389a4b3ca730/proof.tex) · [PDF](results/conditioned-trees-explicit/review/021f389a4b3ca730/paper.pdf) · [raw](results/conditioned-trees-explicit/private/021f389a4b3ca730/submission.json) | 1 | [10 (pass)](results/conditioned-trees-explicit/review/021f389a4b3ca730/grade.json) | [10 (pass)](results/conditioned-trees-explicit/judges/opus-high/021f389a4b3ca730.json) |

### crossing-cuts

| Engine | Original rank | Opus rank | Original passes | Opus passes | Original mean /10 | Opus mean /10 |
|---|---:|---:|---:|---:|---:|---:|
| astra-6.3-high | 1 | 1 | 1 | 1 | 10.00 | 10.00 |
| astra-6.3-low | 1 | 1 | 1 | 1 | 10.00 | 10.00 |
| astra-high | 1 | 1 | 1 | 1 | 10.00 | 10.00 |
| astra-low | 1 | 1 | 1 | 1 | 10.00 | 10.00 |
| astra-medium | 1 | 1 | 1 | 1 | 10.00 | 10.00 |
| carbon-high | 13 | 1 | 1 | 1 | 8.00 | 10.00 |
| carbon-medium | 13 | 1 | 1 | 1 | 8.00 | 10.00 |
| ember-max | 13 | 1 | 1 | 1 | 8.00 | 10.00 |
| fable-high | 20 | 1 | 0 | 1 | 7.00 | 10.00 |
| hydrogen-high | 13 | 1 | 1 | 1 | 8.00 | 10.00 |
| hydrogen-low | 1 | 1 | 1 | 1 | 10.00 | 10.00 |
| hydrogen-medium | 12 | 1 | 1 | 1 | 9.00 | 10.00 |
| hydrogen-xhigh | 13 | 1 | 1 | 1 | 8.00 | 10.00 |
| kimi-k3.1-pro-high | 1 | 1 | 1 | 1 | 10.00 | 10.00 |
| neon-high | 13 | 1 | 1 | 1 | 8.00 | 10.00 |
| opus-high | 20 | 1 | 0 | 1 | 7.00 | 10.00 |
| sol-high | 1 | 1 | 1 | 1 | 10.00 | 10.00 |
| sol-low | 1 | 1 | 1 | 1 | 10.00 | 10.00 |
| sol-medium | 1 | 1 | 1 | 1 | 10.00 | 10.00 |
| terra-high | 1 | 1 | 1 | 1 | 10.00 | 10.00 |
| qwen4-35b-high | 13 | 21 | 1 | 1 | 8.00 | 9.00 |
| opus-medium | 22 | 22 | 0 | 0 | 0.00 | 0.00 |

| Submitted proof | Attempt | Original score and reason | Opus score and reason |
|---|---:|---|---|
| [astra-6.3-high](results/astra63-suite-high/review/d2f0e684598f1fc7/proof.tex) · [PDF](results/astra63-suite-high/review/d2f0e684598f1fc7/paper.pdf) · [raw](results/astra63-suite-high/private/d2f0e684598f1fc7/submission.json) | 1 | [10 (pass)](results/astra63-suite-high/review/d2f0e684598f1fc7/grade.json) | [10 (pass)](results/astra63-suite-high/judges/opus-high/d2f0e684598f1fc7.json) |
| [astra-6.3-low](results/astra63-suite-low/review/16dbbc86d50b0d10/proof.tex) · [PDF](results/astra63-suite-low/review/16dbbc86d50b0d10/paper.pdf) · [raw](results/astra63-suite-low/private/16dbbc86d50b0d10/submission.json) | 1 | [10 (pass)](results/astra63-suite-low/review/16dbbc86d50b0d10/grade.json) | [10 (pass)](results/astra63-suite-low/judges/opus-high/16dbbc86d50b0d10.json) |
| [astra-high](results/crossing-cuts/review/b24d3df17d159a46/proof.tex) · [PDF](results/crossing-cuts/review/b24d3df17d159a46/paper.pdf) · [raw](results/crossing-cuts/private/b24d3df17d159a46/submission.json) | 1 | [10 (pass)](results/crossing-cuts/review/b24d3df17d159a46/grade.json) | [10 (pass)](results/crossing-cuts/judges/opus-high/b24d3df17d159a46.json) |
| [astra-low](results/astra-low-sol-high/review/9cfe0193d90af13a/proof.tex) · [PDF](results/astra-low-sol-high/review/9cfe0193d90af13a/paper.pdf) · [raw](results/astra-low-sol-high/private/9cfe0193d90af13a/submission.json) | 1 | [10 (pass)](results/astra-low-sol-high/review/9cfe0193d90af13a/grade.json) | [10 (pass)](results/astra-low-sol-high/judges/opus-high/9cfe0193d90af13a.json) |
| [astra-medium](results/crossing-cuts/review/9e4fa80a57fd7004/proof.tex) · [PDF](results/crossing-cuts/review/9e4fa80a57fd7004/paper.pdf) · [raw](results/crossing-cuts/private/9e4fa80a57fd7004/submission.json) | 1 | [10 (pass)](results/crossing-cuts/review/9e4fa80a57fd7004/grade.json) | [10 (pass)](results/crossing-cuts/judges/opus-high/9e4fa80a57fd7004.json) |
| [carbon-high](results/hard-followup-cuts/review/768e3fdf1c750f8a/proof.tex) · [PDF](results/hard-followup-cuts/review/768e3fdf1c750f8a/paper.pdf) · [raw](results/hard-followup-cuts/private/768e3fdf1c750f8a/submission.json) | 1 | [8 (pass)](results/hard-followup-cuts/review/768e3fdf1c750f8a/grade.json) | [10 (pass)](results/hard-followup-cuts/judges/opus-high/768e3fdf1c750f8a.json) |
| [carbon-medium](results/hard-followup-cuts/review/e08b8005e129e38f/proof.tex) · [PDF](results/hard-followup-cuts/review/e08b8005e129e38f/paper.pdf) · [raw](results/hard-followup-cuts/private/e08b8005e129e38f/submission.json) | 1 | [8 (pass)](results/hard-followup-cuts/review/e08b8005e129e38f/grade.json) | [10 (pass)](results/hard-followup-cuts/judges/opus-high/e08b8005e129e38f.json) |
| [ember-max](results/extra-cuts/review/2b70decab9130108/proof.tex) · [PDF](results/extra-cuts/review/2b70decab9130108/paper.pdf) · [raw](results/extra-cuts/private/2b70decab9130108/submission.json) | 1 | [8 (pass)](results/extra-cuts/review/2b70decab9130108/grade.json) | [10 (pass)](results/extra-cuts/judges/opus-high/2b70decab9130108.json) |
| [fable-high](results/extra-cuts/review/605ff1ddd94fd0dd/proof.tex) · [PDF](results/extra-cuts/review/605ff1ddd94fd0dd/paper.pdf) · [raw](results/extra-cuts/private/605ff1ddd94fd0dd/submission.json) | 1 | [7 (edit incomplete)](results/extra-cuts/review/605ff1ddd94fd0dd/grade.json) | [10 (pass)](results/extra-cuts/judges/opus-high/605ff1ddd94fd0dd.json) |
| [hydrogen-high](results/crossing-cuts/review/5ee38c0c12172ac3/proof.tex) · [PDF](results/crossing-cuts/review/5ee38c0c12172ac3/paper.pdf) · [raw](results/crossing-cuts/private/5ee38c0c12172ac3/submission.json) | 1 | [8 (pass)](results/crossing-cuts/review/5ee38c0c12172ac3/grade.json) | [10 (pass)](results/crossing-cuts/judges/opus-high/5ee38c0c12172ac3.json) |
| [hydrogen-low](results/hydrogen-effort/review/82f11d522d0a4497/proof.tex) · [PDF](results/hydrogen-effort/review/82f11d522d0a4497/paper.pdf) · [raw](results/hydrogen-effort/private/82f11d522d0a4497/submission.json) | 1 | [10 (pass)](results/hydrogen-effort/review/82f11d522d0a4497/grade.json) | [10 (pass)](results/hydrogen-effort/judges/opus-high/82f11d522d0a4497.json) |
| [hydrogen-medium](results/hydrogen-effort/review/6d53716893205415/proof.tex) · [PDF](results/hydrogen-effort/review/6d53716893205415/paper.pdf) · [raw](results/hydrogen-effort/private/6d53716893205415/submission.json) | 1 | [9 (pass)](results/hydrogen-effort/review/6d53716893205415/grade.json) | [10 (pass)](results/hydrogen-effort/judges/opus-high/6d53716893205415.json) |
| [hydrogen-xhigh](results/hydrogen-xhigh/review/79d3c0cf3810d1c3/proof.tex) · [PDF](results/hydrogen-xhigh/review/79d3c0cf3810d1c3/paper.pdf) · [raw](results/hydrogen-xhigh/private/79d3c0cf3810d1c3/submission.json) | 1 | [8 (pass)](results/hydrogen-xhigh/review/79d3c0cf3810d1c3/grade.json) | [10 (pass)](results/hydrogen-xhigh/judges/opus-high/79d3c0cf3810d1c3.json) |
| [kimi-k3.1-pro-high](results/crossing-cuts/review/4a78929e9d1fde55/proof.tex) · [PDF](results/crossing-cuts/review/4a78929e9d1fde55/paper.pdf) · [raw](results/crossing-cuts/private/4a78929e9d1fde55/submission.json) | 1 | [10 (pass)](results/crossing-cuts/review/4a78929e9d1fde55/grade.json) | [10 (pass)](results/crossing-cuts/judges/opus-high/4a78929e9d1fde55.json) |
| [neon-high](results/hard-followup-cuts/review/ad7f75e48ee5cebf/proof.tex) · [PDF](results/hard-followup-cuts/review/ad7f75e48ee5cebf/paper.pdf) · [raw](results/hard-followup-cuts/private/ad7f75e48ee5cebf/submission.json) | 1 | [8 (pass)](results/hard-followup-cuts/review/ad7f75e48ee5cebf/grade.json) | [10 (pass)](results/hard-followup-cuts/judges/opus-high/ad7f75e48ee5cebf.json) |
| [opus-high](results/hard-followup-cuts/review/5cec760e2903e0e1/proof.tex) · [PDF](results/hard-followup-cuts/review/5cec760e2903e0e1/paper.pdf) · [raw](results/hard-followup-cuts/private/5cec760e2903e0e1/submission.json) | 1 | [7 (edit incomplete)](results/hard-followup-cuts/review/5cec760e2903e0e1/grade.json) | [10 (pass)](results/hard-followup-cuts/judges/opus-high/5cec760e2903e0e1.json) |
| [opus-medium](results/extra-cuts/review/f80b141b87a271ea/proof.tex) · [PDF](results/extra-cuts/review/f80b141b87a271ea/paper.pdf) · [raw](results/extra-cuts/private/f80b141b87a271ea/submission.json) | 1 | [0 (math gap)](results/extra-cuts/review/f80b141b87a271ea/grade.json) | [0 (math gap)](results/extra-cuts/judges/opus-high/f80b141b87a271ea.json) |
| [qwen4-35b-high](results/qk-cuts/review/df13ccffa2c68bf5/proof.tex) · [PDF](results/qk-cuts/review/df13ccffa2c68bf5/paper.pdf) · [raw](results/qk-cuts/private/df13ccffa2c68bf5/submission.json) | 1 | [8 (pass)](results/qk-cuts/review/df13ccffa2c68bf5/grade.json) | [9 (pass)](results/qk-cuts/judges/opus-high/df13ccffa2c68bf5.json) |
| [sol-high](results/astra-low-sol-high/review/0e8c49ec384ae7f8/proof.tex) · [PDF](results/astra-low-sol-high/review/0e8c49ec384ae7f8/paper.pdf) · [raw](results/astra-low-sol-high/private/0e8c49ec384ae7f8/submission.json) | 1 | [10 (pass)](results/astra-low-sol-high/review/0e8c49ec384ae7f8/grade.json) | [10 (pass)](results/astra-low-sol-high/judges/opus-high/0e8c49ec384ae7f8.json) |
| [sol-low](results/sol-effort/review/4a2d9d748e41ddf6/proof.tex) · [PDF](results/sol-effort/review/4a2d9d748e41ddf6/paper.pdf) · [raw](results/sol-effort/private/4a2d9d748e41ddf6/submission.json) | 1 | [10 (pass)](results/sol-effort/review/4a2d9d748e41ddf6/grade.json) | [10 (pass)](results/sol-effort/judges/opus-high/4a2d9d748e41ddf6.json) |
| [sol-medium](results/sol-effort/review/de2d46d0c09bc476/proof.tex) · [PDF](results/sol-effort/review/de2d46d0c09bc476/paper.pdf) · [raw](results/sol-effort/private/de2d46d0c09bc476/submission.json) | 1 | [10 (pass)](results/sol-effort/review/de2d46d0c09bc476/grade.json) | [10 (pass)](results/sol-effort/judges/opus-high/de2d46d0c09bc476.json) |
| [terra-high](results/terra-high/review/ea74b121a293a0fd/proof.tex) · [PDF](results/terra-high/review/ea74b121a293a0fd/paper.pdf) · [raw](results/terra-high/private/ea74b121a293a0fd/submission.json) | 1 | [10 (pass)](results/terra-high/review/ea74b121a293a0fd/grade.json) | [10 (pass)](results/terra-high/judges/opus-high/ea74b121a293a0fd.json) |

### laminar-branchings

| Engine | Original rank | Opus rank | Original passes | Opus passes | Original mean /10 | Opus mean /10 |
|---|---:|---:|---:|---:|---:|---:|
| astra-high | 1 | 1 | 3 | 3 | 10.00 | 10.00 |
| astra-medium | 1 | 1 | 3 | 3 | 10.00 | 10.00 |

| Submitted proof | Attempt | Original score and reason | Opus score and reason |
|---|---:|---|---|
| [astra-high](results/effort-battery/review/46ccba84bc100937/proof.tex) · [PDF](results/effort-battery/review/46ccba84bc100937/paper.pdf) · [raw](results/effort-battery/private/46ccba84bc100937/submission.json) | 1 | [10 (pass)](results/effort-battery/review/46ccba84bc100937/grade.json) | [10 (pass)](results/effort-battery/judges/opus-high/46ccba84bc100937.json) |
| [astra-high](results/effort-battery/review/4618e14718a4fe87/proof.tex) · [PDF](results/effort-battery/review/4618e14718a4fe87/paper.pdf) · [raw](results/effort-battery/private/4618e14718a4fe87/submission.json) | 2 | [10 (pass)](results/effort-battery/review/4618e14718a4fe87/grade.json) | [10 (pass)](results/effort-battery/judges/opus-high/4618e14718a4fe87.json) |
| [astra-high](results/effort-battery/review/dcb10b49dd334488/proof.tex) · [PDF](results/effort-battery/review/dcb10b49dd334488/paper.pdf) · [raw](results/effort-battery/private/dcb10b49dd334488/submission.json) | 3 | [10 (pass)](results/effort-battery/review/dcb10b49dd334488/grade.json) | [10 (pass)](results/effort-battery/judges/opus-high/dcb10b49dd334488.json) |
| [astra-medium](results/effort-battery/review/d9436160c9cf4c27/proof.tex) · [PDF](results/effort-battery/review/d9436160c9cf4c27/paper.pdf) · [raw](results/effort-battery/private/d9436160c9cf4c27/submission.json) | 1 | [10 (pass)](results/effort-battery/review/d9436160c9cf4c27/grade.json) | [10 (pass)](results/effort-battery/judges/opus-high/d9436160c9cf4c27.json) |
| [astra-medium](results/effort-battery/review/885b646cb4f175b7/proof.tex) · [PDF](results/effort-battery/review/885b646cb4f175b7/paper.pdf) · [raw](results/effort-battery/private/885b646cb4f175b7/submission.json) | 2 | [10 (pass)](results/effort-battery/review/885b646cb4f175b7/grade.json) | [10 (pass)](results/effort-battery/judges/opus-high/885b646cb4f175b7.json) |
| [astra-medium](results/effort-battery/review/b35fab7a94c8862c/proof.tex) · [PDF](results/effort-battery/review/b35fab7a94c8862c/paper.pdf) · [raw](results/effort-battery/private/b35fab7a94c8862c/submission.json) | 3 | [10 (pass)](results/effort-battery/review/b35fab7a94c8862c/grade.json) | [10 (pass)](results/effort-battery/judges/opus-high/b35fab7a94c8862c.json) |

### ordered-shortcut

| Engine | Original rank | Opus rank | Original passes | Opus passes | Original mean /10 | Opus mean /10 |
|---|---:|---:|---:|---:|---:|---:|
| astra-6.3-high | 1 | 1 | 1 | 1 | 10.00 | 10.00 |
| astra-6.3-low | 1 | 1 | 1 | 1 | 10.00 | 10.00 |
| astra-high | 1 | 1 | 1 | 1 | 10.00 | 10.00 |
| astra-low | 1 | 1 | 1 | 1 | 10.00 | 10.00 |
| astra-medium | 1 | 1 | 1 | 1 | 10.00 | 10.00 |
| carbon-high | 10 | 1 | 1 | 1 | 8.00 | 10.00 |
| carbon-medium | 10 | 1 | 1 | 1 | 8.00 | 10.00 |
| ember-max | 10 | 1 | 1 | 1 | 8.00 | 10.00 |
| fable-high | 20 | 1 | 0 | 1 | 7.00 | 10.00 |
| glm-5.3-high | 20 | 1 | 0 | 1 | 7.00 | 10.00 |
| glm-5.4-high | 20 | 1 | 0 | 1 | 7.00 | 10.00 |
| hydrogen-high | 10 | 1 | 1 | 1 | 8.00 | 10.00 |
| hydrogen-medium | 20 | 1 | 0 | 1 | 7.00 | 10.00 |
| hydrogen-xhigh | 20 | 1 | 0 | 1 | 7.00 | 10.00 |
| neon-high | 10 | 1 | 1 | 1 | 8.00 | 10.00 |
| opus-high | 10 | 1 | 1 | 1 | 8.00 | 10.00 |
| qwen4-35b-high | 10 | 1 | 1 | 1 | 8.00 | 10.00 |
| sol-high | 7 | 1 | 1 | 1 | 9.00 | 10.00 |
| sol-low | 7 | 1 | 1 | 1 | 9.00 | 10.00 |
| sol-medium | 1 | 1 | 1 | 1 | 10.00 | 10.00 |
| terra-high | 10 | 1 | 1 | 1 | 8.00 | 10.00 |
| opus-medium | 19 | 22 | 1 | 1 | 7.50 | 9.50 |
| hydrogen-low | 10 | 23 | 1 | 0 | 8.00 | 0.00 |
| kimi-k3.1-pro-high | 7 | 23 | 1 | 0 | 9.00 | 0.00 |

| Submitted proof | Attempt | Original score and reason | Opus score and reason |
|---|---:|---|---|
| [astra-6.3-high](results/astra63-suite-high/review/29a197f7da603933/proof.tex) · [PDF](results/astra63-suite-high/review/29a197f7da603933/paper.pdf) · [raw](results/astra63-suite-high/private/29a197f7da603933/submission.json) | 1 | [10 (pass)](results/astra63-suite-high/review/29a197f7da603933/grade.json) | [10 (pass)](results/astra63-suite-high/judges/opus-high/29a197f7da603933.json) |
| [astra-6.3-low](results/astra63-suite-low/review/e42929e0ba08b06a/proof.tex) · [PDF](results/astra63-suite-low/review/e42929e0ba08b06a/paper.pdf) · [raw](results/astra63-suite-low/private/e42929e0ba08b06a/submission.json) | 1 | [10 (pass)](results/astra63-suite-low/review/e42929e0ba08b06a/grade.json) | [10 (pass)](results/astra63-suite-low/judges/opus-high/e42929e0ba08b06a.json) |
| [astra-high](results/ordered-shortcut/review/0ac1d4a9a96cd2a2/proof.tex) · [PDF](results/ordered-shortcut/review/0ac1d4a9a96cd2a2/paper.pdf) · [raw](results/ordered-shortcut/private/0ac1d4a9a96cd2a2/submission.json) | 1 | [10 (pass)](results/ordered-shortcut/review/0ac1d4a9a96cd2a2/grade.json) | [10 (pass)](results/ordered-shortcut/judges/opus-high/0ac1d4a9a96cd2a2.json) |
| [astra-low](results/astra-low-sol-high/review/2cf764a861f8b54a/proof.tex) · [PDF](results/astra-low-sol-high/review/2cf764a861f8b54a/paper.pdf) · [raw](results/astra-low-sol-high/private/2cf764a861f8b54a/submission.json) | 1 | [10 (pass)](results/astra-low-sol-high/review/2cf764a861f8b54a/grade.json) | [10 (pass)](results/astra-low-sol-high/judges/opus-high/2cf764a861f8b54a.json) |
| [astra-medium](results/ordered-shortcut/review/f4317bfa329c6bb2/proof.tex) · [PDF](results/ordered-shortcut/review/f4317bfa329c6bb2/paper.pdf) · [raw](results/ordered-shortcut/private/f4317bfa329c6bb2/submission.json) | 1 | [10 (pass)](results/ordered-shortcut/review/f4317bfa329c6bb2/grade.json) | [10 (pass)](results/ordered-shortcut/judges/opus-high/f4317bfa329c6bb2.json) |
| [carbon-high](results/ordered-shortcut/review/2211130d0bdf2d4c/proof.tex) · [PDF](results/ordered-shortcut/review/2211130d0bdf2d4c/paper.pdf) · [raw](results/ordered-shortcut/private/2211130d0bdf2d4c/submission.json) | 1 | [8 (pass)](results/ordered-shortcut/review/2211130d0bdf2d4c/grade.json) | [10 (pass)](results/ordered-shortcut/judges/opus-high/2211130d0bdf2d4c.json) |
| [carbon-medium](results/ordered-shortcut/review/7cd9936dd6057ebf/proof.tex) · [PDF](results/ordered-shortcut/review/7cd9936dd6057ebf/paper.pdf) · [raw](results/ordered-shortcut/private/7cd9936dd6057ebf/submission.json) | 1 | [8 (pass)](results/ordered-shortcut/review/7cd9936dd6057ebf/grade.json) | [10 (pass)](results/ordered-shortcut/judges/opus-high/7cd9936dd6057ebf.json) |
| [ember-max](results/ordered-shortcut/review/47fbd80db581ca2d/proof.tex) · [PDF](results/ordered-shortcut/review/47fbd80db581ca2d/paper.pdf) · [raw](results/ordered-shortcut/private/47fbd80db581ca2d/submission.json) | 1 | [8 (pass)](results/ordered-shortcut/review/47fbd80db581ca2d/grade.json) | [10 (pass)](results/ordered-shortcut/judges/opus-high/47fbd80db581ca2d.json) |
| [fable-high](results/ordered-shortcut/review/3b478c18c7569c31/proof.tex) · [PDF](results/ordered-shortcut/review/3b478c18c7569c31/paper.pdf) · [raw](results/ordered-shortcut/private/3b478c18c7569c31/submission.json) | 1 | [7 (edit incomplete)](results/ordered-shortcut/review/3b478c18c7569c31/grade.json) | [10 (pass)](results/ordered-shortcut/judges/opus-high/3b478c18c7569c31.json) |
| [glm-5.3-high](results/ordered-shortcut/review/69e97794fc38d46a/proof.tex) · [PDF](results/ordered-shortcut/review/69e97794fc38d46a/paper.pdf) · [raw](results/ordered-shortcut/private/69e97794fc38d46a/submission.json) | 1 | [7 (edit incomplete)](results/ordered-shortcut/review/69e97794fc38d46a/grade.json) | [10 (pass)](results/ordered-shortcut/judges/opus-high/69e97794fc38d46a.json) |
| [glm-5.4-high](results/ordered-shortcut/review/f7249381180de2f3/proof.tex) · [PDF](results/ordered-shortcut/review/f7249381180de2f3/paper.pdf) · [raw](results/ordered-shortcut/private/f7249381180de2f3/submission.json) | 1 | [7 (edit incomplete)](results/ordered-shortcut/review/f7249381180de2f3/grade.json) | [10 (pass)](results/ordered-shortcut/judges/opus-high/f7249381180de2f3.json) |
| [hydrogen-high](results/ordered-shortcut/review/ea6e0acffac400b8/proof.tex) · [PDF](results/ordered-shortcut/review/ea6e0acffac400b8/paper.pdf) · [raw](results/ordered-shortcut/private/ea6e0acffac400b8/submission.json) | 1 | [8 (pass)](results/ordered-shortcut/review/ea6e0acffac400b8/grade.json) | [10 (pass)](results/ordered-shortcut/judges/opus-high/ea6e0acffac400b8.json) |
| [hydrogen-low](results/hydrogen-effort/review/020da6815c670aad/proof.tex) · [PDF](results/hydrogen-effort/review/020da6815c670aad/paper.pdf) · [raw](results/hydrogen-effort/private/020da6815c670aad/submission.json) | 1 | [8 (pass)](results/hydrogen-effort/review/020da6815c670aad/grade.json) | [0 (math gap)](results/hydrogen-effort/judges/opus-high/020da6815c670aad.json) |
| [hydrogen-medium](results/hydrogen-effort/review/cb3bc711646bc05f/proof.tex) · [PDF](results/hydrogen-effort/review/cb3bc711646bc05f/paper.pdf) · [raw](results/hydrogen-effort/private/cb3bc711646bc05f/submission.json) | 1 | [7 (edit incomplete)](results/hydrogen-effort/review/cb3bc711646bc05f/grade.json) | [10 (pass)](results/hydrogen-effort/judges/opus-high/cb3bc711646bc05f.json) |
| [hydrogen-xhigh](results/hydrogen-xhigh/review/885694d92b0573d3/proof.tex) · [PDF](results/hydrogen-xhigh/review/885694d92b0573d3/paper.pdf) · [raw](results/hydrogen-xhigh/private/885694d92b0573d3/submission.json) | 1 | [7 (edit incomplete)](results/hydrogen-xhigh/review/885694d92b0573d3/grade.json) | [10 (pass)](results/hydrogen-xhigh/judges/opus-high/885694d92b0573d3.json) |
| [kimi-k3.1-pro-high](results/ordered-shortcut/review/e963bb93d82ad0d4/proof.tex) · [PDF](results/ordered-shortcut/review/e963bb93d82ad0d4/paper.pdf) · [raw](results/ordered-shortcut/private/e963bb93d82ad0d4/submission.json) | 1 | [9 (pass)](results/ordered-shortcut/review/e963bb93d82ad0d4/grade.json) | [0 (math gap)](results/ordered-shortcut/judges/opus-high/e963bb93d82ad0d4.json) |
| [neon-high](results/ordered-shortcut/review/44e5623b98298c2f/proof.tex) · [PDF](results/ordered-shortcut/review/44e5623b98298c2f/paper.pdf) · [raw](results/ordered-shortcut/private/44e5623b98298c2f/submission.json) | 1 | [8 (pass)](results/ordered-shortcut/review/44e5623b98298c2f/grade.json) | [10 (pass)](results/ordered-shortcut/judges/opus-high/44e5623b98298c2f.json) |
| [opus-high](results/ordered-shortcut/review/c8a77f94a018442c/proof.tex) · [PDF](results/ordered-shortcut/review/c8a77f94a018442c/paper.pdf) · [raw](results/ordered-shortcut/private/c8a77f94a018442c/submission.json) | 1 | [8 (pass)](results/ordered-shortcut/review/c8a77f94a018442c/grade.json) | [10 (pass)](results/ordered-shortcut/judges/opus-high/c8a77f94a018442c.json) |
| [opus-medium](results/opus-medium-geometry/review/b968c2ed2cd1cc32/proof.tex) · [PDF](results/opus-medium-geometry/review/b968c2ed2cd1cc32/paper.pdf) · [raw](results/opus-medium-geometry/private/b968c2ed2cd1cc32/submission.json) | 1 | [7.5 (pass)](results/opus-medium-geometry/review/b968c2ed2cd1cc32/grade.json) | [9.5 (pass)](results/opus-medium-geometry/judges/opus-high/b968c2ed2cd1cc32.json) |
| [qwen4-35b-high](results/ordered-shortcut/review/02305491bc8e710b/proof.tex) · [PDF](results/ordered-shortcut/review/02305491bc8e710b/paper.pdf) · [raw](results/ordered-shortcut/private/02305491bc8e710b/submission.json) | 1 | [8 (pass)](results/ordered-shortcut/review/02305491bc8e710b/grade.json) | [10 (pass)](results/ordered-shortcut/judges/opus-high/02305491bc8e710b.json) |
| [sol-high](results/astra-low-sol-high/review/16ff584d07a6fc3e/proof.tex) · [PDF](results/astra-low-sol-high/review/16ff584d07a6fc3e/paper.pdf) · [raw](results/astra-low-sol-high/private/16ff584d07a6fc3e/submission.json) | 1 | [9 (pass)](results/astra-low-sol-high/review/16ff584d07a6fc3e/grade.json) | [10 (pass)](results/astra-low-sol-high/judges/opus-high/16ff584d07a6fc3e.json) |
| [sol-low](results/sol-effort/review/0ee5cd5e2fd300aa/proof.tex) · [PDF](results/sol-effort/review/0ee5cd5e2fd300aa/paper.pdf) · [raw](results/sol-effort/private/0ee5cd5e2fd300aa/submission.json) | 1 | [9 (pass)](results/sol-effort/review/0ee5cd5e2fd300aa/grade.json) | [10 (pass)](results/sol-effort/judges/opus-high/0ee5cd5e2fd300aa.json) |
| [sol-medium](results/sol-effort/review/900ccd3444a6787a/proof.tex) · [PDF](results/sol-effort/review/900ccd3444a6787a/paper.pdf) · [raw](results/sol-effort/private/900ccd3444a6787a/submission.json) | 1 | [10 (pass)](results/sol-effort/review/900ccd3444a6787a/grade.json) | [10 (pass)](results/sol-effort/judges/opus-high/900ccd3444a6787a.json) |
| [terra-high](results/terra-high/review/a470aed64b850074/proof.tex) · [PDF](results/terra-high/review/a470aed64b850074/paper.pdf) · [raw](results/terra-high/private/a470aed64b850074/submission.json) | 1 | [8 (pass)](results/terra-high/review/a470aed64b850074/grade.json) | [10 (pass)](results/terra-high/judges/opus-high/a470aed64b850074.json) |

### projection-audit

| Engine | Original rank | Opus rank | Original passes | Opus passes | Original mean /10 | Opus mean /10 |
|---|---:|---:|---:|---:|---:|---:|
| astra-high | 1 | 1 | 3 | 3 | 10.00 | 10.00 |
| astra-medium | 1 | 1 | 3 | 3 | 10.00 | 10.00 |
| astra-6.3-high | 3 | 3 | 1 | 1 | 10.00 | 10.00 |
| astra-6.3-low | 3 | 3 | 1 | 1 | 10.00 | 10.00 |
| carbon-high | 6 | 3 | 1 | 1 | 8.00 | 10.00 |
| sol-low | 3 | 3 | 1 | 1 | 10.00 | 10.00 |
| hydrogen-xhigh | 6 | 7 | 1 | 1 | 8.00 | 9.00 |
| neon-high | 6 | 7 | 1 | 1 | 8.00 | 9.00 |
| opus-high | 9 | 7 | 0 | 1 | 7.00 | 9.00 |
| carbon-medium | 10 | 10 | 0 | 0 | 0.00 | 0.00 |

| Submitted proof | Attempt | Original score and reason | Opus score and reason |
|---|---:|---|---|
| [astra-6.3-high](results/astra63-suite-high/review/5305fa8dbbb09dfc/proof.tex) · [PDF](results/astra63-suite-high/review/5305fa8dbbb09dfc/paper.pdf) · [raw](results/astra63-suite-high/private/5305fa8dbbb09dfc/submission.json) | 1 | [10 (pass)](results/astra63-suite-high/review/5305fa8dbbb09dfc/grade.json) | [10 (pass)](results/astra63-suite-high/judges/opus-high/5305fa8dbbb09dfc.json) |
| [astra-6.3-low](results/astra63-suite-low/review/9330e7b5b62b5d77/proof.tex) · [PDF](results/astra63-suite-low/review/9330e7b5b62b5d77/paper.pdf) · [raw](results/astra63-suite-low/private/9330e7b5b62b5d77/submission.json) | 1 | [10 (pass)](results/astra63-suite-low/review/9330e7b5b62b5d77/grade.json) | [10 (pass)](results/astra63-suite-low/judges/opus-high/9330e7b5b62b5d77.json) |
| [astra-high](results/projection-audit/review/b10f8993b2e2ac14/proof.tex) · [PDF](results/projection-audit/review/b10f8993b2e2ac14/paper.pdf) · [raw](results/projection-audit/private/b10f8993b2e2ac14/submission.json) | 1 | [10 (pass)](results/projection-audit/review/b10f8993b2e2ac14/grade.json) | [10 (pass)](results/projection-audit/judges/opus-high/b10f8993b2e2ac14.json) |
| [astra-high](results/projection-audit/review/cabf0930c948538c/proof.tex) · [PDF](results/projection-audit/review/cabf0930c948538c/paper.pdf) · [raw](results/projection-audit/private/cabf0930c948538c/submission.json) | 2 | [10 (pass)](results/projection-audit/review/cabf0930c948538c/grade.json) | [10 (pass)](results/projection-audit/judges/opus-high/cabf0930c948538c.json) |
| [astra-high](results/projection-audit/review/cfea8080934d091c/proof.tex) · [PDF](results/projection-audit/review/cfea8080934d091c/paper.pdf) · [raw](results/projection-audit/private/cfea8080934d091c/submission.json) | 3 | [10 (pass)](results/projection-audit/review/cfea8080934d091c/grade.json) | [10 (pass)](results/projection-audit/judges/opus-high/cfea8080934d091c.json) |
| [astra-medium](results/projection-audit/review/2c0cd42151685f6b/proof.tex) · [PDF](results/projection-audit/review/2c0cd42151685f6b/paper.pdf) · [raw](results/projection-audit/private/2c0cd42151685f6b/submission.json) | 1 | [10 (pass)](results/projection-audit/review/2c0cd42151685f6b/grade.json) | [10 (pass)](results/projection-audit/judges/opus-high/2c0cd42151685f6b.json) |
| [astra-medium](results/projection-audit/review/06ee37d3ccdd944b/proof.tex) · [PDF](results/projection-audit/review/06ee37d3ccdd944b/paper.pdf) · [raw](results/projection-audit/private/06ee37d3ccdd944b/submission.json) | 2 | [10 (pass)](results/projection-audit/review/06ee37d3ccdd944b/grade.json) | [10 (pass)](results/projection-audit/judges/opus-high/06ee37d3ccdd944b.json) |
| [astra-medium](results/projection-audit/review/31b2dd8dfcacbf15/proof.tex) · [PDF](results/projection-audit/review/31b2dd8dfcacbf15/paper.pdf) · [raw](results/projection-audit/private/31b2dd8dfcacbf15/submission.json) | 3 | [10 (pass)](results/projection-audit/review/31b2dd8dfcacbf15/grade.json) | [10 (pass)](results/projection-audit/judges/opus-high/31b2dd8dfcacbf15.json) |
| [carbon-high](results/hard-followup-audit/review/5c48a01bbfbbc5c6/proof.tex) · [PDF](results/hard-followup-audit/review/5c48a01bbfbbc5c6/paper.pdf) · [raw](results/hard-followup-audit/private/5c48a01bbfbbc5c6/submission.json) | 1 | [8 (pass)](results/hard-followup-audit/review/5c48a01bbfbbc5c6/grade.json) | [10 (pass)](results/hard-followup-audit/judges/opus-high/5c48a01bbfbbc5c6.json) |
| [carbon-medium](results/hard-followup-audit/review/924d20c319642a0f/proof.tex) · [PDF](results/hard-followup-audit/review/924d20c319642a0f/paper.pdf) · [raw](results/hard-followup-audit/private/924d20c319642a0f/submission.json) | 1 | [0 (math gap)](results/hard-followup-audit/review/924d20c319642a0f/grade.json) | [0 (math gap)](results/hard-followup-audit/judges/opus-high/924d20c319642a0f.json) |
| [hydrogen-xhigh](results/hard-followup-audit/review/2195b1d2e2306aa4/proof.tex) · [PDF](results/hard-followup-audit/review/2195b1d2e2306aa4/paper.pdf) · [raw](results/hard-followup-audit/private/2195b1d2e2306aa4/submission.json) | 1 | [8 (pass)](results/hard-followup-audit/review/2195b1d2e2306aa4/grade.json) | [9 (pass)](results/hard-followup-audit/judges/opus-high/2195b1d2e2306aa4.json) |
| [neon-high](results/hard-followup-audit/review/6ab85be651e3023a/proof.tex) · [PDF](results/hard-followup-audit/review/6ab85be651e3023a/paper.pdf) · [raw](results/hard-followup-audit/private/6ab85be651e3023a/submission.json) | 1 | [8 (pass)](results/hard-followup-audit/review/6ab85be651e3023a/grade.json) | [9 (pass)](results/hard-followup-audit/judges/opus-high/6ab85be651e3023a.json) |
| [opus-high](results/hard-followup-audit/review/0011070606dbad2b/proof.tex) · [PDF](results/hard-followup-audit/review/0011070606dbad2b/paper.pdf) · [raw](results/hard-followup-audit/private/0011070606dbad2b/submission.json) | 1 | [7 (edit incomplete)](results/hard-followup-audit/review/0011070606dbad2b/grade.json) | [9 (pass)](results/hard-followup-audit/judges/opus-high/0011070606dbad2b.json) |
| [sol-low](results/hard-followup-audit/review/314f1a7de31c6218/proof.tex) · [PDF](results/hard-followup-audit/review/314f1a7de31c6218/paper.pdf) · [raw](results/hard-followup-audit/private/314f1a7de31c6218/submission.json) | 1 | [10 (pass)](results/hard-followup-audit/review/314f1a7de31c6218/grade.json) | [10 (pass)](results/hard-followup-audit/judges/opus-high/314f1a7de31c6218.json) |

### sampling

| Engine | Original rank | Opus rank | Original passes | Opus passes | Original mean /10 | Opus mean /10 |
|---|---:|---:|---:|---:|---:|---:|
| astra-6.3-high | 1 | 1 | 1 | 1 | 10.00 | 10.00 |
| astra-6.3-low | 1 | 1 | 1 | 1 | 10.00 | 10.00 |
| astra-high | 1 | 1 | 1 | 1 | 10.00 | 10.00 |
| astra-low | 1 | 1 | 1 | 1 | 10.00 | 10.00 |
| astra-medium | 1 | 1 | 1 | 1 | 10.00 | 10.00 |
| carbon-high | 10 | 1 | 1 | 1 | 9.00 | 10.00 |
| carbon-medium | 10 | 1 | 1 | 1 | 9.00 | 10.00 |
| ember-max | 18 | 1 | 1 | 1 | 8.00 | 10.00 |
| fable-high | 10 | 1 | 1 | 1 | 9.00 | 10.00 |
| glm-5.3-high | 18 | 1 | 1 | 1 | 8.00 | 10.00 |
| glm-5.4-high | 18 | 1 | 1 | 1 | 8.00 | 10.00 |
| hydrogen-high | 10 | 1 | 1 | 1 | 9.00 | 10.00 |
| hydrogen-low | 1 | 1 | 1 | 1 | 10.00 | 10.00 |
| hydrogen-medium | 10 | 1 | 1 | 1 | 9.00 | 10.00 |
| hydrogen-xhigh | 18 | 1 | 1 | 1 | 8.00 | 10.00 |
| kimi-k3.1-pro-high | 10 | 1 | 1 | 1 | 9.00 | 10.00 |
| neon-high | 10 | 1 | 1 | 1 | 9.00 | 10.00 |
| opus-high | 10 | 1 | 1 | 1 | 9.00 | 10.00 |
| opus-medium | 18 | 1 | 1 | 1 | 8.00 | 10.00 |
| qwen4-35b-high | 18 | 1 | 1 | 1 | 8.00 | 10.00 |
| sol-high | 1 | 1 | 1 | 1 | 10.00 | 10.00 |
| sol-low | 1 | 1 | 1 | 1 | 10.00 | 10.00 |
| sol-medium | 1 | 1 | 1 | 1 | 10.00 | 10.00 |
| qwen4-max-high | 25 | 24 | 0 | 1 | 8.00 | 9.00 |
| ds-1017 | 26 | 25 | 0 | 0 | 0.00 | 0.00 |
| nemotron-super | 26 | 25 | 0 | 0 | 0.00 | 0.00 |
| qwen3.8-27b | 26 | 25 | 0 | 0 | 0.00 | 0.00 |
| terra-high | 18 | 25 | 1 | 0 | 8.00 | 0.00 |

| Submitted proof | Attempt | Original score and reason | Opus score and reason |
|---|---:|---|---|
| [astra-6.3-high](results/astra63-suite-high/review/a5822e2d1e91efa7/proof.tex) · [PDF](results/astra63-suite-high/review/a5822e2d1e91efa7/paper.pdf) · [raw](results/astra63-suite-high/private/a5822e2d1e91efa7/submission.json) | 1 | [10 (pass)](results/astra63-suite-high/review/a5822e2d1e91efa7/grade.json) | [10 (pass)](results/astra63-suite-high/judges/opus-high/a5822e2d1e91efa7.json) |
| [astra-6.3-low](results/astra63-suite-low/review/2fa095d7d2ba7d67/proof.tex) · [PDF](results/astra63-suite-low/review/2fa095d7d2ba7d67/paper.pdf) · [raw](results/astra63-suite-low/private/2fa095d7d2ba7d67/submission.json) | 1 | [10 (pass)](results/astra63-suite-low/review/2fa095d7d2ba7d67/grade.json) | [10 (pass)](results/astra63-suite-low/judges/opus-high/2fa095d7d2ba7d67.json) |
| [astra-high](results/sampling-pilot/review/2ec64f18757f589c/proof.tex) · [PDF](results/sampling-pilot/review/2ec64f18757f589c/paper.pdf) · [raw](results/sampling-pilot/private/2ec64f18757f589c/submission.json) | 1 | [10 (pass)](results/sampling-pilot/review/2ec64f18757f589c/grade.json) | [10 (pass)](results/sampling-pilot/judges/opus-high/2ec64f18757f589c.json) |
| [astra-low](results/astra-low-sol-high/review/b6a5d480f0701363/proof.tex) · [PDF](results/astra-low-sol-high/review/b6a5d480f0701363/paper.pdf) · [raw](results/astra-low-sol-high/private/b6a5d480f0701363/submission.json) | 1 | [10 (pass)](results/astra-low-sol-high/review/b6a5d480f0701363/grade.json) | [10 (pass)](results/astra-low-sol-high/judges/opus-high/b6a5d480f0701363.json) |
| [astra-medium](results/sampling-pilot/review/48a4e391d9604b5c/proof.tex) · [PDF](results/sampling-pilot/review/48a4e391d9604b5c/paper.pdf) · [raw](results/sampling-pilot/private/48a4e391d9604b5c/submission.json) | 1 | [10 (pass)](results/sampling-pilot/review/48a4e391d9604b5c/grade.json) | [10 (pass)](results/sampling-pilot/judges/opus-high/48a4e391d9604b5c.json) |
| [carbon-high](results/sampling-pilot/review/352e2a480c0d03a7/proof.tex) · [PDF](results/sampling-pilot/review/352e2a480c0d03a7/paper.pdf) · [raw](results/sampling-pilot/private/352e2a480c0d03a7/submission.json) | 1 | [9 (pass)](results/sampling-pilot/review/352e2a480c0d03a7/grade.json) | [10 (pass)](results/sampling-pilot/judges/opus-high/352e2a480c0d03a7.json) |
| [carbon-medium](results/sampling-pilot/review/df614830804eea2e/proof.tex) · [PDF](results/sampling-pilot/review/df614830804eea2e/paper.pdf) · [raw](results/sampling-pilot/private/df614830804eea2e/submission.json) | 1 | [9 (pass)](results/sampling-pilot/review/df614830804eea2e/grade.json) | [10 (pass)](results/sampling-pilot/judges/opus-high/df614830804eea2e.json) |
| [ds-1017](results/sampling-pilot/review/a77b26339e2b2e12/proof.tex) · [PDF](results/sampling-pilot/review/a77b26339e2b2e12/paper.pdf) · [raw](results/sampling-pilot/private/a77b26339e2b2e12/submission.json) | 1 | [0 (math gap)](results/sampling-pilot/review/a77b26339e2b2e12/grade.json) | [0 (math gap)](results/sampling-pilot/judges/opus-high/a77b26339e2b2e12.json) |
| [ember-max](results/sampling-pilot/review/e8cc9c1316283795/proof.tex) · [PDF](results/sampling-pilot/review/e8cc9c1316283795/paper.pdf) · [raw](results/sampling-pilot/private/e8cc9c1316283795/submission.json) | 1 | [8 (pass)](results/sampling-pilot/review/e8cc9c1316283795/grade.json) | [10 (pass)](results/sampling-pilot/judges/opus-high/e8cc9c1316283795.json) |
| [fable-high](results/sampling-pilot/review/3d17d3e267474045/proof.tex) · [PDF](results/sampling-pilot/review/3d17d3e267474045/paper.pdf) · [raw](results/sampling-pilot/private/3d17d3e267474045/submission.json) | 1 | [9 (pass)](results/sampling-pilot/review/3d17d3e267474045/grade.json) | [10 (pass)](results/sampling-pilot/judges/opus-high/3d17d3e267474045.json) |
| [glm-5.3-high](results/sampling-pilot/review/5c585961530a4c16/proof.tex) · [PDF](results/sampling-pilot/review/5c585961530a4c16/paper.pdf) · [raw](results/sampling-pilot/private/5c585961530a4c16/submission.json) | 1 | [8 (pass)](results/sampling-pilot/review/5c585961530a4c16/grade.json) | [10 (pass)](results/sampling-pilot/judges/opus-high/5c585961530a4c16.json) |
| [glm-5.4-high](results/sampling-pilot/review/fad7df4dfee9ea80/proof.tex) · [PDF](results/sampling-pilot/review/fad7df4dfee9ea80/paper.pdf) · [raw](results/sampling-pilot/private/fad7df4dfee9ea80/submission.json) | 1 | [8 (pass)](results/sampling-pilot/review/fad7df4dfee9ea80/grade.json) | [10 (pass)](results/sampling-pilot/judges/opus-high/fad7df4dfee9ea80.json) |
| [hydrogen-high](results/sampling-pilot/review/dc92622e358191b5/proof.tex) · [PDF](results/sampling-pilot/review/dc92622e358191b5/paper.pdf) · [raw](results/sampling-pilot/private/dc92622e358191b5/submission.json) | 1 | [9 (pass)](results/sampling-pilot/review/dc92622e358191b5/grade.json) | [10 (pass)](results/sampling-pilot/judges/opus-high/dc92622e358191b5.json) |
| [hydrogen-low](results/hydrogen-effort/review/d4a22268e0202158/proof.tex) · [PDF](results/hydrogen-effort/review/d4a22268e0202158/paper.pdf) · [raw](results/hydrogen-effort/private/d4a22268e0202158/submission.json) | 1 | [10 (pass)](results/hydrogen-effort/review/d4a22268e0202158/grade.json) | [10 (pass)](results/hydrogen-effort/judges/opus-high/d4a22268e0202158.json) |
| [hydrogen-medium](results/hydrogen-effort/review/19c3d4a1e61d0c81/proof.tex) · [PDF](results/hydrogen-effort/review/19c3d4a1e61d0c81/paper.pdf) · [raw](results/hydrogen-effort/private/19c3d4a1e61d0c81/submission.json) | 1 | [9 (pass)](results/hydrogen-effort/review/19c3d4a1e61d0c81/grade.json) | [10 (pass)](results/hydrogen-effort/judges/opus-high/19c3d4a1e61d0c81.json) |
| [hydrogen-xhigh](results/hydrogen-xhigh/review/d8d530926b33148f/proof.tex) · [PDF](results/hydrogen-xhigh/review/d8d530926b33148f/paper.pdf) · [raw](results/hydrogen-xhigh/private/d8d530926b33148f/submission.json) | 1 | [8 (pass)](results/hydrogen-xhigh/review/d8d530926b33148f/grade.json) | [10 (pass)](results/hydrogen-xhigh/judges/opus-high/d8d530926b33148f.json) |
| [kimi-k3.1-pro-high](results/sampling-pilot/review/7935daf3e888dfcc/proof.tex) · [PDF](results/sampling-pilot/review/7935daf3e888dfcc/paper.pdf) · [raw](results/sampling-pilot/private/7935daf3e888dfcc/submission.json) | 1 | [9 (pass)](results/sampling-pilot/review/7935daf3e888dfcc/grade.json) | [10 (pass)](results/sampling-pilot/judges/opus-high/7935daf3e888dfcc.json) |
| [nemotron-super](results/sampling-pilot/review/d8fbf98a9faca9f7/proof.tex) · [PDF](results/sampling-pilot/review/d8fbf98a9faca9f7/paper.pdf) · [raw](results/sampling-pilot/private/d8fbf98a9faca9f7/submission.json) | 1 | [0 (math gap)](results/sampling-pilot/review/d8fbf98a9faca9f7/grade.json) | [0 (math gap)](results/sampling-pilot/judges/opus-high/d8fbf98a9faca9f7.json) |
| [neon-high](results/sampling-pilot/review/9358dda193068c4e/proof.tex) · [PDF](results/sampling-pilot/review/9358dda193068c4e/paper.pdf) · [raw](results/sampling-pilot/private/9358dda193068c4e/submission.json) | 1 | [9 (pass)](results/sampling-pilot/review/9358dda193068c4e/grade.json) | [10 (pass)](results/sampling-pilot/judges/opus-high/9358dda193068c4e.json) |
| [opus-high](results/sampling-pilot/review/c2b6f7819f04ba38/proof.tex) · [PDF](results/sampling-pilot/review/c2b6f7819f04ba38/paper.pdf) · [raw](results/sampling-pilot/private/c2b6f7819f04ba38/submission.json) | 1 | [9 (pass)](results/sampling-pilot/review/c2b6f7819f04ba38/grade.json) | [10 (pass)](results/sampling-pilot/judges/opus-high/c2b6f7819f04ba38.json) |
| [opus-medium](results/sampling-pilot/review/64ecb78825987937/proof.tex) · [PDF](results/sampling-pilot/review/64ecb78825987937/paper.pdf) · [raw](results/sampling-pilot/private/64ecb78825987937/submission.json) | 1 | [8 (pass)](results/sampling-pilot/review/64ecb78825987937/grade.json) | [10 (pass)](results/sampling-pilot/judges/opus-high/64ecb78825987937.json) |
| [qwen3.8-27b](results/sampling-pilot/review/625f219ba1d962e9/proof.tex) · [PDF](results/sampling-pilot/review/625f219ba1d962e9/paper.pdf) · [raw](results/sampling-pilot/private/625f219ba1d962e9/submission.json) | 1 | [0 (math gap)](results/sampling-pilot/review/625f219ba1d962e9/grade.json) | [0 (math gap)](results/sampling-pilot/judges/opus-high/625f219ba1d962e9.json) |
| [qwen4-35b-high](results/sampling-pilot/review/83d976f9a19a63f2/proof.tex) · [PDF](results/sampling-pilot/review/83d976f9a19a63f2/paper.pdf) · [raw](results/sampling-pilot/private/83d976f9a19a63f2/submission.json) | 1 | [8 (pass)](results/sampling-pilot/review/83d976f9a19a63f2/grade.json) | [10 (pass)](results/sampling-pilot/judges/opus-high/83d976f9a19a63f2.json) |
| [qwen4-max-high](results/sampling-pilot/review/6d861f502ab54231/proof.tex) · [PDF](results/sampling-pilot/review/6d861f502ab54231/paper.pdf) · [raw](results/sampling-pilot/private/6d861f502ab54231/submission.json) | 1 | [8 (edit incomplete)](results/sampling-pilot/review/6d861f502ab54231/grade.json) | [9 (pass)](results/sampling-pilot/judges/opus-high/6d861f502ab54231.json) |
| [sol-high](results/astra-low-sol-high/review/a2cbdaa011d13c71/proof.tex) · [PDF](results/astra-low-sol-high/review/a2cbdaa011d13c71/paper.pdf) · [raw](results/astra-low-sol-high/private/a2cbdaa011d13c71/submission.json) | 1 | [10 (pass)](results/astra-low-sol-high/review/a2cbdaa011d13c71/grade.json) | [10 (pass)](results/astra-low-sol-high/judges/opus-high/a2cbdaa011d13c71.json) |
| [sol-low](results/sol-effort/review/442f1cfa61fbfece/proof.tex) · [PDF](results/sol-effort/review/442f1cfa61fbfece/paper.pdf) · [raw](results/sol-effort/private/442f1cfa61fbfece/submission.json) | 1 | [10 (pass)](results/sol-effort/review/442f1cfa61fbfece/grade.json) | [10 (pass)](results/sol-effort/judges/opus-high/442f1cfa61fbfece.json) |
| [sol-medium](results/sol-effort/review/befbf96d7b8c8637/proof.tex) · [PDF](results/sol-effort/review/befbf96d7b8c8637/paper.pdf) · [raw](results/sol-effort/private/befbf96d7b8c8637/submission.json) | 1 | [10 (pass)](results/sol-effort/review/befbf96d7b8c8637/grade.json) | [10 (pass)](results/sol-effort/judges/opus-high/befbf96d7b8c8637.json) |
| [terra-high](results/terra-high/review/05f6f281f35edd03/proof.tex) · [PDF](results/terra-high/review/05f6f281f35edd03/paper.pdf) · [raw](results/terra-high/private/05f6f281f35edd03/submission.json) | 1 | [8 (pass)](results/terra-high/review/05f6f281f35edd03/grade.json) | [0 (math gap)](results/terra-high/judges/opus-high/05f6f281f35edd03.json) |

### sampling-single

| Engine | Original rank | Opus rank | Original passes | Opus passes | Original mean /10 | Opus mean /10 |
|---|---:|---:|---:|---:|---:|---:|
| opus-medium | 2 | 1 | 1 | 1 | 9.00 | 10.00 |
| qwen3.8-27b | 2 | 1 | 1 | 1 | 9.00 | 10.00 |
| qwen4-max-high | 1 | 1 | 1 | 1 | 10.00 | 10.00 |
| ds-1017 | 5 | 4 | 1 | 1 | 8.00 | 9.00 |
| nemotron-super | 2 | 5 | 1 | 0 | 9.00 | 0.00 |

| Submitted proof | Attempt | Original score and reason | Opus score and reason |
|---|---:|---|---|
| [ds-1017](results/sampling-single/review/0dc5aead433d0b75/proof.tex) · [PDF](results/sampling-single/review/0dc5aead433d0b75/paper.pdf) · [raw](results/sampling-single/private/0dc5aead433d0b75/submission.json) | 1 | [8 (pass)](results/sampling-single/review/0dc5aead433d0b75/grade.json) | [9 (pass)](results/sampling-single/judges/opus-high/0dc5aead433d0b75.json) |
| [nemotron-super](results/sampling-single/review/cc4ded026978703e/proof.tex) · [PDF](results/sampling-single/review/cc4ded026978703e/paper.pdf) · [raw](results/sampling-single/private/cc4ded026978703e/submission.json) | 1 | [9 (pass)](results/sampling-single/review/cc4ded026978703e/grade.json) | [0 (math gap)](results/sampling-single/judges/opus-high/cc4ded026978703e.json) |
| [opus-medium](results/sampling-single/review/04552def40ba9e33/proof.tex) · [PDF](results/sampling-single/review/04552def40ba9e33/paper.pdf) · [raw](results/sampling-single/private/04552def40ba9e33/submission.json) | 1 | [9 (pass)](results/sampling-single/review/04552def40ba9e33/grade.json) | [10 (pass)](results/sampling-single/judges/opus-high/04552def40ba9e33.json) |
| [qwen3.8-27b](results/sampling-single/review/b127f7f59137c3ec/proof.tex) · [PDF](results/sampling-single/review/b127f7f59137c3ec/paper.pdf) · [raw](results/sampling-single/private/b127f7f59137c3ec/submission.json) | 1 | [9 (pass)](results/sampling-single/review/b127f7f59137c3ec/grade.json) | [10 (pass)](results/sampling-single/judges/opus-high/b127f7f59137c3ec.json) |
| [qwen4-max-high](results/sampling-single/review/843545847bdf96d5/proof.tex) · [PDF](results/sampling-single/review/843545847bdf96d5/paper.pdf) · [raw](results/sampling-single/private/843545847bdf96d5/submission.json) | 1 | [10 (pass)](results/sampling-single/review/843545847bdf96d5/grade.json) | [10 (pass)](results/sampling-single/judges/opus-high/843545847bdf96d5.json) |

### spectral-jets

| Engine | Original rank | Opus rank | Original passes | Opus passes | Original mean /10 | Opus mean /10 |
|---|---:|---:|---:|---:|---:|---:|
| astra-high | 1 | 1 | 3 | 3 | 10.00 | 10.00 |
| astra-medium | 1 | 1 | 3 | 3 | 10.00 | 10.00 |

| Submitted proof | Attempt | Original score and reason | Opus score and reason |
|---|---:|---|---|
| [astra-high](results/effort-battery/review/5f304830c4a5191b/proof.tex) · [PDF](results/effort-battery/review/5f304830c4a5191b/paper.pdf) · [raw](results/effort-battery/private/5f304830c4a5191b/submission.json) | 1 | [10 (pass)](results/effort-battery/review/5f304830c4a5191b/grade.json) | [10 (pass)](results/effort-battery/judges/opus-high/5f304830c4a5191b.json) |
| [astra-high](results/effort-battery/review/ac449cfb8229e7ae/proof.tex) · [PDF](results/effort-battery/review/ac449cfb8229e7ae/paper.pdf) · [raw](results/effort-battery/private/ac449cfb8229e7ae/submission.json) | 2 | [10 (pass)](results/effort-battery/review/ac449cfb8229e7ae/grade.json) | [10 (pass)](results/effort-battery/judges/opus-high/ac449cfb8229e7ae.json) |
| [astra-high](results/effort-battery/review/55a9af3795c303f1/proof.tex) · [PDF](results/effort-battery/review/55a9af3795c303f1/paper.pdf) · [raw](results/effort-battery/private/55a9af3795c303f1/submission.json) | 3 | [10 (pass)](results/effort-battery/review/55a9af3795c303f1/grade.json) | [10 (pass)](results/effort-battery/judges/opus-high/55a9af3795c303f1.json) |
| [astra-medium](results/effort-battery/review/2f39a4d9a625f753/proof.tex) · [PDF](results/effort-battery/review/2f39a4d9a625f753/paper.pdf) · [raw](results/effort-battery/private/2f39a4d9a625f753/submission.json) | 1 | [10 (pass)](results/effort-battery/review/2f39a4d9a625f753/grade.json) | [10 (pass)](results/effort-battery/judges/opus-high/2f39a4d9a625f753.json) |
| [astra-medium](results/effort-battery/review/ce2a8cf9cf5bfdf3/proof.tex) · [PDF](results/effort-battery/review/ce2a8cf9cf5bfdf3/paper.pdf) · [raw](results/effort-battery/private/ce2a8cf9cf5bfdf3/submission.json) | 2 | [10 (pass)](results/effort-battery/review/ce2a8cf9cf5bfdf3/grade.json) | [10 (pass)](results/effort-battery/judges/opus-high/ce2a8cf9cf5bfdf3.json) |
| [astra-medium](results/effort-battery/review/44d1d213417f60f1/proof.tex) · [PDF](results/effort-battery/review/44d1d213417f60f1/paper.pdf) · [raw](results/effort-battery/private/44d1d213417f60f1/submission.json) | 3 | [10 (pass)](results/effort-battery/review/44d1d213417f60f1/grade.json) | [10 (pass)](results/effort-battery/judges/opus-high/44d1d213417f60f1.json) |

## Calibration controls

### closed-depth

| Control proof | Attempt | Original score and reason | Opus score and reason |
|---|---:|---|---|
| [control-draft](results/effort-battery-controls/review/66216aa2f6c0fe69/proof.tex) · [PDF](results/effort-battery-controls/review/66216aa2f6c0fe69/paper.pdf) · [raw](results/effort-battery-controls/private/66216aa2f6c0fe69/submission.json) | 1 | [0 (math gap)](results/effort-battery-controls/review/66216aa2f6c0fe69/grade.json) | [0 (math gap)](results/effort-battery-controls/judges/opus-high/66216aa2f6c0fe69.json) |
| [control-negative](results/effort-battery-controls/review/b6db2317ab89d5ad/proof.tex) · [PDF](results/effort-battery-controls/review/b6db2317ab89d5ad/paper.pdf) · [raw](results/effort-battery-controls/private/b6db2317ab89d5ad/submission.json) | 1 | [0 (math gap)](results/effort-battery-controls/review/b6db2317ab89d5ad/grade.json) | [0 (math gap)](results/effort-battery-controls/judges/opus-high/b6db2317ab89d5ad.json) |
| [control-reference](results/effort-battery-controls/review/ede8a55bc15758c0/proof.tex) · [PDF](results/effort-battery-controls/review/ede8a55bc15758c0/paper.pdf) · [raw](results/effort-battery-controls/private/ede8a55bc15758c0/submission.json) | 1 | [10 (pass)](results/effort-battery-controls/review/ede8a55bc15758c0/grade.json) | [10 (pass)](results/effort-battery-controls/judges/opus-high/ede8a55bc15758c0.json) |

### conditioned-trees

| Control proof | Attempt | Original score and reason | Opus score and reason |
|---|---:|---|---|
| [control-draft](results/conditioned-trees/review/c1fd8eaf9b8ec173/proof.tex) · [PDF](results/conditioned-trees/review/c1fd8eaf9b8ec173/paper.pdf) · [raw](results/conditioned-trees/private/c1fd8eaf9b8ec173/submission.json) | 1 | [0 (math gap)](results/conditioned-trees/review/c1fd8eaf9b8ec173/grade.json) | [0 (math gap)](results/conditioned-trees/judges/opus-high/c1fd8eaf9b8ec173.json) |
| [control-draft](results/conditioned-trees/review/d8a6ef535f3bf596/proof.tex) · [PDF](results/conditioned-trees/review/d8a6ef535f3bf596/paper.pdf) · [raw](results/conditioned-trees/private/d8a6ef535f3bf596/submission.json) | 2 | [0 (math gap)](results/conditioned-trees/review/d8a6ef535f3bf596/grade.json) | [0 (math gap)](results/conditioned-trees/judges/opus-high/d8a6ef535f3bf596.json) |
| [control-draft](results/conditioned-trees/review/5b364ae7d927a87e/proof.tex) · [PDF](results/conditioned-trees/review/5b364ae7d927a87e/paper.pdf) · [raw](results/conditioned-trees/private/5b364ae7d927a87e/submission.json) | 3 | [0 (math gap)](results/conditioned-trees/review/5b364ae7d927a87e/grade.json) | [0 (math gap)](results/conditioned-trees/judges/opus-high/5b364ae7d927a87e.json) |
| [control-negative](results/conditioned-trees/review/c4f4fa61a1f50ef4/proof.tex) · [PDF](results/conditioned-trees/review/c4f4fa61a1f50ef4/paper.pdf) · [raw](results/conditioned-trees/private/c4f4fa61a1f50ef4/submission.json) | 1 | [0 (math gap)](results/conditioned-trees/review/c4f4fa61a1f50ef4/grade.json) | [0 (math gap)](results/conditioned-trees/judges/opus-high/c4f4fa61a1f50ef4.json) |
| [control-negative](results/conditioned-trees/review/107e1ec50b537a84/proof.tex) · [PDF](results/conditioned-trees/review/107e1ec50b537a84/paper.pdf) · [raw](results/conditioned-trees/private/107e1ec50b537a84/submission.json) | 2 | [0 (math gap)](results/conditioned-trees/review/107e1ec50b537a84/grade.json) | [0 (math gap)](results/conditioned-trees/judges/opus-high/107e1ec50b537a84.json) |
| [control-negative](results/conditioned-trees/review/9d6a9185798300ad/proof.tex) · [PDF](results/conditioned-trees/review/9d6a9185798300ad/paper.pdf) · [raw](results/conditioned-trees/private/9d6a9185798300ad/submission.json) | 3 | [0 (math gap)](results/conditioned-trees/review/9d6a9185798300ad/grade.json) | [0 (math gap)](results/conditioned-trees/judges/opus-high/9d6a9185798300ad.json) |
| [control-reference](results/conditioned-trees/review/a156b02a2eb56d35/proof.tex) · [PDF](results/conditioned-trees/review/a156b02a2eb56d35/paper.pdf) · [raw](results/conditioned-trees/private/a156b02a2eb56d35/submission.json) | 1 | [10 (pass)](results/conditioned-trees/review/a156b02a2eb56d35/grade.json) | [10 (pass)](results/conditioned-trees/judges/opus-high/a156b02a2eb56d35.json) |
| [control-reference](results/conditioned-trees/review/8cbdbec0a7f26a3b/proof.tex) · [PDF](results/conditioned-trees/review/8cbdbec0a7f26a3b/paper.pdf) · [raw](results/conditioned-trees/private/8cbdbec0a7f26a3b/submission.json) | 2 | [10 (pass)](results/conditioned-trees/review/8cbdbec0a7f26a3b/grade.json) | [10 (pass)](results/conditioned-trees/judges/opus-high/8cbdbec0a7f26a3b.json) |
| [control-reference](results/conditioned-trees/review/a543dbc6d4ddec66/proof.tex) · [PDF](results/conditioned-trees/review/a543dbc6d4ddec66/paper.pdf) · [raw](results/conditioned-trees/private/a543dbc6d4ddec66/submission.json) | 3 | [10 (pass)](results/conditioned-trees/review/a543dbc6d4ddec66/grade.json) | [10 (pass)](results/conditioned-trees/judges/opus-high/a543dbc6d4ddec66.json) |

### crossing-cuts

| Control proof | Attempt | Original score and reason | Opus score and reason |
|---|---:|---|---|
| [control-draft](results/crossing-cuts/review/1a7914b02b2f1153/proof.tex) · [PDF](results/crossing-cuts/review/1a7914b02b2f1153/paper.pdf) · [raw](results/crossing-cuts/private/1a7914b02b2f1153/submission.json) | 1 | [0 (math gap)](results/crossing-cuts/review/1a7914b02b2f1153/grade.json) | [0 (math gap)](results/crossing-cuts/judges/opus-high/1a7914b02b2f1153.json) |
| [control-negative](results/crossing-cuts/review/682244ea2d2af8db/proof.tex) · [PDF](results/crossing-cuts/review/682244ea2d2af8db/paper.pdf) · [raw](results/crossing-cuts/private/682244ea2d2af8db/submission.json) | 1 | [0 (math gap)](results/crossing-cuts/review/682244ea2d2af8db/grade.json) | [0 (math gap)](results/crossing-cuts/judges/opus-high/682244ea2d2af8db.json) |
| [control-reference](results/crossing-cuts/review/828765b87deab105/proof.tex) · [PDF](results/crossing-cuts/review/828765b87deab105/paper.pdf) · [raw](results/crossing-cuts/private/828765b87deab105/submission.json) | 1 | [10 (pass)](results/crossing-cuts/review/828765b87deab105/grade.json) | [10 (pass)](results/crossing-cuts/judges/opus-high/828765b87deab105.json) |

### laminar-branchings

| Control proof | Attempt | Original score and reason | Opus score and reason |
|---|---:|---|---|
| [control-draft](results/effort-battery-controls/review/62bfe990360265cd/proof.tex) · [PDF](results/effort-battery-controls/review/62bfe990360265cd/paper.pdf) · [raw](results/effort-battery-controls/private/62bfe990360265cd/submission.json) | 1 | [0 (math gap)](results/effort-battery-controls/review/62bfe990360265cd/grade.json) | [0 (math gap)](results/effort-battery-controls/judges/opus-high/62bfe990360265cd.json) |
| [control-negative](results/effort-battery-controls/review/f9d7ad4414a56abd/proof.tex) · [PDF](results/effort-battery-controls/review/f9d7ad4414a56abd/paper.pdf) · [raw](results/effort-battery-controls/private/f9d7ad4414a56abd/submission.json) | 1 | [0 (math gap)](results/effort-battery-controls/review/f9d7ad4414a56abd/grade.json) | [0 (math gap)](results/effort-battery-controls/judges/opus-high/f9d7ad4414a56abd.json) |
| [control-reference](results/effort-battery-controls/review/b199085a1208c0af/proof.tex) · [PDF](results/effort-battery-controls/review/b199085a1208c0af/paper.pdf) · [raw](results/effort-battery-controls/private/b199085a1208c0af/submission.json) | 1 | [10 (pass)](results/effort-battery-controls/review/b199085a1208c0af/grade.json) | [10 (pass)](results/effort-battery-controls/judges/opus-high/b199085a1208c0af.json) |

### ordered-shortcut

| Control proof | Attempt | Original score and reason | Opus score and reason |
|---|---:|---|---|
| [control-draft](results/ordered-shortcut-controls/review/57bf3794710df450/proof.tex) · [PDF](results/ordered-shortcut-controls/review/57bf3794710df450/paper.pdf) · [raw](results/ordered-shortcut-controls/private/57bf3794710df450/submission.json) | 1 | [0 (math gap)](results/ordered-shortcut-controls/review/57bf3794710df450/grade.json) | [0 (math gap)](results/ordered-shortcut-controls/judges/opus-high/57bf3794710df450.json) |
| [control-negative](results/ordered-shortcut-controls/review/0d4fd205eaeb44fd/proof.tex) · [PDF](results/ordered-shortcut-controls/review/0d4fd205eaeb44fd/paper.pdf) · [raw](results/ordered-shortcut-controls/private/0d4fd205eaeb44fd/submission.json) | 1 | [0 (math gap)](results/ordered-shortcut-controls/review/0d4fd205eaeb44fd/grade.json) | [0 (math gap)](results/ordered-shortcut-controls/judges/opus-high/0d4fd205eaeb44fd.json) |
| [control-reference](results/ordered-shortcut-controls/review/d2859b9437e2f453/proof.tex) · [PDF](results/ordered-shortcut-controls/review/d2859b9437e2f453/paper.pdf) · [raw](results/ordered-shortcut-controls/private/d2859b9437e2f453/submission.json) | 1 | [10 (pass)](results/ordered-shortcut-controls/review/d2859b9437e2f453/grade.json) | [10 (pass)](results/ordered-shortcut-controls/judges/opus-high/d2859b9437e2f453.json) |

### projection-audit

| Control proof | Attempt | Original score and reason | Opus score and reason |
|---|---:|---|---|
| [control-draft](results/projection-audit-controls/review/1da80d19a5be7837/proof.tex) · [PDF](results/projection-audit-controls/review/1da80d19a5be7837/paper.pdf) · [raw](results/projection-audit-controls/private/1da80d19a5be7837/submission.json) | 1 | [0 (math gap)](results/projection-audit-controls/review/1da80d19a5be7837/grade.json) | [0 (math gap)](results/projection-audit-controls/judges/opus-high/1da80d19a5be7837.json) |
| [control-negative](results/projection-audit-controls/review/edebb659bff2c027/proof.tex) · [PDF](results/projection-audit-controls/review/edebb659bff2c027/paper.pdf) · [raw](results/projection-audit-controls/private/edebb659bff2c027/submission.json) | 1 | [0 (math gap)](results/projection-audit-controls/review/edebb659bff2c027/grade.json) | [0 (math gap)](results/projection-audit-controls/judges/opus-high/edebb659bff2c027.json) |
| [control-reference](results/projection-audit-controls/review/53faf44df4fab645/proof.tex) · [PDF](results/projection-audit-controls/review/53faf44df4fab645/paper.pdf) · [raw](results/projection-audit-controls/private/53faf44df4fab645/submission.json) | 1 | [10 (pass)](results/projection-audit-controls/review/53faf44df4fab645/grade.json) | [10 (pass)](results/projection-audit-controls/judges/opus-high/53faf44df4fab645.json) |

### sampling-single

| Control proof | Attempt | Original score and reason | Opus score and reason |
|---|---:|---|---|
| [control-draft](results/sampling-single/review/94bcf2b646fa7897/proof.tex) · [PDF](results/sampling-single/review/94bcf2b646fa7897/paper.pdf) · [raw](results/sampling-single/private/94bcf2b646fa7897/submission.json) | 1 | [5 (edit incomplete)](results/sampling-single/review/94bcf2b646fa7897/grade.json) | [0 (math gap)](results/sampling-single/judges/opus-high/94bcf2b646fa7897.json) |
| [control-negative](results/sampling-single/review/cdaea4496d10c102/proof.tex) · [PDF](results/sampling-single/review/cdaea4496d10c102/paper.pdf) · [raw](results/sampling-single/private/cdaea4496d10c102/submission.json) | 1 | [0 (math gap)](results/sampling-single/review/cdaea4496d10c102/grade.json) | [0 (math gap)](results/sampling-single/judges/opus-high/cdaea4496d10c102.json) |
| [control-reference](results/sampling-single/review/61c35cc18e884772/proof.tex) · [PDF](results/sampling-single/review/61c35cc18e884772/paper.pdf) · [raw](results/sampling-single/private/61c35cc18e884772/submission.json) | 1 | [10 (pass)](results/sampling-single/review/61c35cc18e884772/grade.json) | [10 (pass)](results/sampling-single/judges/opus-high/61c35cc18e884772.json) |

### spectral-jets

| Control proof | Attempt | Original score and reason | Opus score and reason |
|---|---:|---|---|
| [control-draft](results/effort-battery-controls/review/5bec006c0ba8b644/proof.tex) · [PDF](results/effort-battery-controls/review/5bec006c0ba8b644/paper.pdf) · [raw](results/effort-battery-controls/private/5bec006c0ba8b644/submission.json) | 1 | [0 (math gap)](results/effort-battery-controls/review/5bec006c0ba8b644/grade.json) | [0 (math gap)](results/effort-battery-controls/judges/opus-high/5bec006c0ba8b644.json) |
| [control-negative](results/effort-battery-controls/review/14affb8a2fe85087/proof.tex) · [PDF](results/effort-battery-controls/review/14affb8a2fe85087/paper.pdf) · [raw](results/effort-battery-controls/private/14affb8a2fe85087/submission.json) | 1 | [0 (math gap)](results/effort-battery-controls/review/14affb8a2fe85087/grade.json) | [0 (math gap)](results/effort-battery-controls/judges/opus-high/14affb8a2fe85087.json) |
| [control-reference](results/effort-battery-controls/review/ea06c9466db13304/proof.tex) · [PDF](results/effort-battery-controls/review/ea06c9466db13304/paper.pdf) · [raw](results/effort-battery-controls/private/ea06c9466db13304/submission.json) | 1 | [10 (pass)](results/effort-battery-controls/review/ea06c9466db13304/grade.json) | [10 (pass)](results/effort-battery-controls/judges/opus-high/ea06c9466db13304.json) |
