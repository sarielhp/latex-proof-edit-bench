# Models tested

[Rankings](ranking.md) · [Test catalog](TESTS.md) · [Scores by case](opus-grading.md#rankings-by-case) · [Runner setup](GUIDE.md#choose-a-runner)

The December 2026 trials covered **18 models at 28 model and effort settings**. Select a model name for its technical documentation, release announcement, or model card. Each profile is a key in [engines.json](engines.json). Use it with `--engines` when starting a trial.

| Model information | Access route | Profiles tested | Graded proofs |
|---|---|---|---:|
| [OpenAI GPT-6.3 Astra](https://openai.com/index/introducing-gpt-6-3-astra/) | Codex | `astra-6.3-low`, `astra-6.3-high` | 14 |
| [OpenAI GPT-6.2 Astra](https://openai.com/index/introducing-gpt-6-2-astra-sol/) | Codex | `astra-low`, `astra-medium`, `astra-high` | 44 |
| [OpenAI GPT-6.2 Sol](https://developers.openai.com/api/docs/models/gpt-6.2-sol) | Codex | `sol-low`, `sol-medium`, `sol-high` | 19 |
| [OpenAI GPT-6.1 Terra](https://developers.openai.com/api/docs/models/gpt-6.1-terra) | Codex | `terra-high` | 6 |
| [Anthropic Claude Opus 5.5](https://www.anthropic.com/claude-opus-5-5) | Claude Code | `opus-medium`, `opus-high` | 14 |
| [Anthropic Claude Fable 5.2](https://www.anthropic.com/claude-fable-and-mythos-5-2) | Claude Code | `fable-high` | 6 |
| [Google Gemini 4 Hydrogen](https://docs.cloud.google.com/gemini/platform/models/gemini/4-hydrogen) | Antigravity | `hydrogen-low`, `hydrogen-medium`, `hydrogen-high`, `hydrogen-xhigh` | 25 |
| [Google Gemini 4 Carbon](https://docs.cloud.google.com/gemini/platform/models/gemini/4-carbon) | Antigravity | `carbon-medium`, `carbon-high` | 14 |
| [Google Gemini 4 Neon](https://docs.cloud.google.com/gemini/platform/models/gemini/4-neon) | Antigravity | `neon-high` | 7 |
| [DeepSeek V4.1 Flash 1017](https://huggingface.co/deepseek-ai/DeepSeek-V4.1-Flash-1017) | Lumen | `ds-1017` | 2 |
| [Z.ai GLM-5.3](https://huggingface.co/zai-org/GLM-5.3) | Lumen | `glm-5.3-high` | 2 |
| [Z.ai GLM-5.4](https://z.ai/blog/glm-5.4?lang=en) | OpenCode Go | `glm-5.4-high` | 2 |
| [Moonshot Kimi K3.1 Pro](https://www.kimi.com/en/blog/kimi-k3-1-pro) | OpenCode Go | `kimi-k3.1-pro-high` | 6 |
| [Meta Muse Ember 1.1](https://models.opencode.ai/models/meta/muse-ember-1.1/) | OpenCode Go | `ember-max` | 6 |
| [NVIDIA Nemotron 3 Super 120B A12B](https://build.nvidia.com/nvidia/nemotron-3-super-120b-a12b/build) | Lumen | `nemotron-super` | 2 |
| [Qwen3.8-27B](https://huggingface.co/Qwen/Qwen3.8-27B) | Lumen | `qwen3.8-27b` | 2 |
| [Qwen4-35B-A3B](https://huggingface.co/Qwen/Qwen4-35B-A3B) | Lumen | `qwen4-35b-high` | 5 |
| [Qwen4 Max](https://qwen.ai/blog/qwen4-max) | OpenCode Go | `qwen4-max-high` | 2 |

## Reading the profile names

The table counts 178 standard submissions. A [separate Qwen4-35B-A3B trial](results/qwen-max-output-trees/DESIGN.md) used `qwen4-35b-high-262k` on Lumen and supplied the 179th proof. One standard Qwen tree slot produced no submission. The [coverage table](ranking.md#how-far-the-ranking-reaches) shows which tasks each setting received.

Lumen and OpenCode Go both ran through OpenCode. DeepSeek, Nemotron, and Qwen3.8 used provider defaults for effort. The other profile names include their requested effort. The Ember profile used the Go selector `opencode-go/muse-ember-1.1-free`. Its link goes to OpenCode’s model directory.

Claude Code reported `claude-opus-5-5` and `claude-fable-5-2` for the corresponding model submissions. Other names identify the selectors requested in the trial records. Provider aliases may point to different revisions over time. The [CSV](results/scores.csv) retains the original profile keys for joining scores to trial records.
