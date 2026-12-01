<div align="center">

# bheja frAI

**Learn AI engineering on your Mac. Short lessons, live demos, quick quizzes.**

![macOS 13+](https://img.shields.io/badge/macOS-13%2B-0B7A8A?style=for-the-badge&logo=apple&logoColor=white)
![Apple silicon and Intel](https://img.shields.io/badge/Apple%20silicon%20%2B%20Intel-supported-0B7A8A?style=for-the-badge)
![Works offline](https://img.shields.io/badge/Works-offline-0B7A8A?style=for-the-badge)

</div>

---

## What you get

- **193 short lessons across 19 phases**, from vectors and model evaluation to LLMs, agents, and production systems
- **An interactive demo and a two-question quiz** in every lesson
- **A glossary** that opens at the word you tapped
- **XP, streaks, and a progress file** you can export and import as a JSON backup
- **No account, no internet, no tracking.** Your progress stays inside the app.

| Area | Example topics |
| --- | --- |
| Foundations | Python environments, vectors, gradient descent, precision and recall |
| Models and modalities | Transformers, tokenization, diffusion, vision, audio |
| LLM applications | RAG, structured outputs, tool calling, evaluation |
| Agents and workflows | MCP, agent loops, approval gates, handoffs |
| Production and safety | Serving costs, observability, rollout, guardrails |
| ML system design | Baselines, drift monitoring, feature stores, interview practice |

## Install

1. **Pick your download.** Apple menu → **About This Mac** shows your chip.

   | Your Mac | File |
   | --- | --- |
   | Apple silicon (M1 or newer) | `bheja-frAI-mac-arm64.zip` |
   | Intel | `bheja-frAI-mac-x64.zip` |

2. **Unzip it** and drag **bheja frAI** into your **Applications** folder.
3. **Open it the first time with one extra step.** The app is not notarized by Apple, so macOS asks you to confirm. Use whichever is easiest:

   | Option | Steps |
   | --- | --- |
   | Right click | Right click the app → **Open** → **Open** |
   | Settings | If macOS only offers *Move to Trash*: **System Settings → Privacy & Security** → scroll down → **Open Anyway** |
   | Terminal | `xattr -cr "/Applications/bheja frAI.app" && codesign --force --deep --sign - "/Applications/bheja frAI.app"` |

   You only do this once. After that it opens like any other app.

> Needs **macOS 13 (Ventura)** or newer.

## Build it yourself

You need Node.js, npm, Python 3, and `zip`.

```sh
bash mac/build.sh
```

The script packages the app for Apple silicon and Intel and writes both zips to `mac/_build/dist/`. If [`rcodesign`](https://github.com/indygreg/apple-platform-rs) is installed it also ad-hoc signs the apps.

## Credits

bheja frAI is an independent companion to [AI Engineering from Scratch](https://github.com/rohitg00/ai-engineering-from-scratch), the MIT-licensed course by rohitg00. Demo numbers are illustrative.
