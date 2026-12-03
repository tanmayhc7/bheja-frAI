<div align="center">

<img src="media/brand-icon.png" alt="bheja frAI logo" width="112" height="112">

# bheja frAI

**Learn AI by seeing it work.** Change a learning rate, follow a retrieved passage into a prompt, then check what you understood.

[![Start learning in your browser](https://img.shields.io/badge/Start%20learning-in%20your%20browser-0B7A8A?style=for-the-badge&logo=googlechrome&logoColor=white)](https://tanmayhc7.github.io/bheja-frAI/)

![193 lessons](https://img.shields.io/badge/lessons-193-0B7A8A?style=flat-square)
![19 phases](https://img.shields.io/badge/phases-19-3FB68B?style=flat-square)

[![Gradient descent explainer showing a weight moving down a loss curve](media/gradient-descent.png)](https://tanmayhc7.github.io/bheja-frAI/#gradient-descent)

</div>

---

## ✨ Try a lesson

| Lesson | What you can explore |
| --- | --- |
| [Gradient descent](https://tanmayhc7.github.io/bheja-frAI/#gradient-descent) | Follow the loss downhill in 13 seconds, then change the learning rate and see when it overshoots. |
| [Retrieval-augmented generation](https://tanmayhc7.github.io/bheja-frAI/#rag) | In 12 seconds, follow a question from document search to an answer with a source. Then step through the full demo. |

<p align="center"><a href="https://tanmayhc7.github.io/bheja-frAI/#rag"><img src="media/rag.png" alt="Retrieval-augmented generation explainer following a question from search to a sourced answer" width="720"></a></p>

### 📚 What's in the course

The web course has **193 short lessons across 19 phases**, from Python and math through transformers, LLM applications, agents, and production. Each lesson includes an interactive demo and a two-question quiz. The glossary explains terms in context, and you can export your progress as JSON.

It is made for everyone, including people who want very little math: each lesson starts from zero, and the math lessons stay at the intuition level. The **Resources** tab in the header lists free places to keep studying and AI certifications you can work toward, and the bottom of the home page links to our other courses, [AlgoLingo](https://tanmayhc7.github.io/AlgoLingo/) and [System Design 101](https://tanmayhc7.github.io/SystemDesign101/).

---

## 🛠️ Work on it locally

Open `index.html` in a browser to preview the course. It is a single self-contained file.

To regenerate an explainer on macOS, render frames with `swift scripts/render-explainers.swift /tmp/bheja-frames`, then encode the frames with FFmpeg.

```sh
ffmpeg -framerate 24 -i /tmp/bheja-frames/gradient-descent/%04d.png \
  -c:v libx264 -crf 21 -pix_fmt yuv420p -movflags +faststart media/gradient-descent.mp4
```

---

## License

bheja frAI is free software, licensed under the [GNU General Public License v3.0](LICENSE) (GPL-3.0). You can use, study, share, and change it, and if you distribute a modified version, you must share its source under the same license. The course it explains, [AI Engineering from Scratch](https://github.com/rohitg00/ai-engineering-from-scratch), is a separate MIT-licensed project by rohitg00.

---

## 🙏 Credits

bheja frAI is an independent companion to [AI Engineering from Scratch](https://github.com/rohitg00/ai-engineering-from-scratch), the MIT-licensed course by rohitg00. Demo numbers are illustrative.
