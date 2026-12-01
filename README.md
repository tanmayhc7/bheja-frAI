<div align="center">

<img src="media/brand-icon.png" alt="bheja frAI logo" width="112" height="112">

# bheja frAI

**Learn AI by seeing it work.** Change a learning rate, follow a retrieved passage into a prompt, then check what you understood.

[![Start learning in your browser](https://img.shields.io/badge/Start%20learning-in%20your%20browser-0B7A8A?style=for-the-badge&logo=googlechrome&logoColor=white)](https://tanmayhc7.github.io/bheja-frAI/)
[![Download for Mac](https://img.shields.io/badge/Download-for%20Mac-181818?style=for-the-badge&logo=apple&logoColor=white)](https://github.com/tanmayhc7/bheja-frAI/releases/latest)

![194 lessons](https://img.shields.io/badge/lessons-194-0B7A8A?style=flat-square)
![20 phases](https://img.shields.io/badge/phases-20-3FB68B?style=flat-square)
![macOS 13+](https://img.shields.io/badge/macOS-13%2B-555?style=flat-square&logo=apple&logoColor=white)
![Works offline on Mac](https://img.shields.io/badge/Mac%20edition-offline-F28C4B?style=flat-square)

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

The web course has **194 short lessons across 20 phases**, from Python and math through transformers, LLM applications, agents, and production. Each lesson includes an interactive demo and a two-question quiz. The glossary explains terms in context, and you can export your progress as JSON.

It is made for everyone, including people who want very little math: each lesson starts from zero, and the math lessons stay at the intuition level. The **Resources** tab in the header lists free places to keep studying and AI certifications you can work toward, and the bottom of the home page links to our other courses, [AlgoLingo](https://tanmayhc7.github.io/AlgoLingo/) and [System Design 101](https://tanmayhc7.github.io/SystemDesign101/).

> [!TIP]
> The offline Mac edition has **193 lessons across 19 phases**. It saves progress on your Mac.

---

## 🍎 Install on Mac

> Requires **macOS 13 or newer**. Open **Apple menu → About This Mac** to find your chip.

| Your Mac | Download from the [latest release](https://github.com/tanmayhc7/bheja-frAI/releases/latest) |
| --- | --- |
| Apple silicon (M1 or newer) | `bheja-frAI-mac-arm64.zip` |
| Intel | `bheja-frAI-mac-x64.zip` |

Unzip the download, then drag **bheja frAI** into **Applications**.

> [!NOTE]
> The release is not notarized by Apple. If macOS blocks the first launch, open **System Settings → Privacy & Security**, scroll to the message about bheja frAI, and choose **Open Anyway**.

---

## 🛠️ Build it yourself

Open `index.html` to preview the web course. Build the Mac app with Node.js, npm, Python 3, and `zip` installed.

```sh
bash mac/build.sh
```

The script writes both architectures to `mac/_build/dist/`. If [`rcodesign`](https://github.com/indygreg/apple-platform-rs) is installed, the script ad-hoc signs them.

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
