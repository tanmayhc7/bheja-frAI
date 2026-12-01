<div align="center">

# bheja frAI

**Learn AI by seeing it work.** Change a learning rate, follow a retrieved passage into a prompt, then check what you understood.

[Start learning in your browser](https://tanmayhc7.github.io/bheja-frAI/) · [Download for Mac](https://github.com/tanmayhc7/bheja-frAI/releases/latest)

[![Gradient descent explainer showing a weight moving down a loss curve](media/gradient-descent.png)](https://tanmayhc7.github.io/bheja-frAI/#gradient-descent)

</div>

## Try a lesson

| Lesson | What you can explore |
| --- | --- |
| [Gradient descent](https://tanmayhc7.github.io/bheja-frAI/#gradient-descent) | Follow the loss downhill in 13 seconds, then change the learning rate and see when it overshoots. |
| [Retrieval-augmented generation](https://tanmayhc7.github.io/bheja-frAI/#rag) | In 12 seconds, follow a question from document search to an answer with a source. Then step through the full demo. |

The web course has **194 short lessons across 20 phases**, from Python and math through transformers, LLM applications, agents, and production. Each lesson includes an interactive demo and a two-question quiz. The glossary explains terms in context, and you can export your progress as JSON.

The offline Mac edition has **193 lessons across 19 phases**. It saves progress on your Mac.

## Install on Mac

Requires **macOS 13 or newer**. Open **Apple menu → About This Mac** to find your chip.

| Your Mac | Download from the [latest release](https://github.com/tanmayhc7/bheja-frAI/releases/latest) |
| --- | --- |
| Apple silicon (M1 or newer) | `bheja-frAI-mac-arm64.zip` |
| Intel | `bheja-frAI-mac-x64.zip` |

Unzip the download, then drag **bheja frAI** into **Applications**. The release is not notarized by Apple. If macOS blocks the first launch, open **System Settings → Privacy & Security**, scroll to the message about bheja frAI, and choose **Open Anyway**.

## Build it yourself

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

## Credits

bheja frAI is an independent companion to [AI Engineering from Scratch](https://github.com/rohitg00/ai-engineering-from-scratch), the MIT-licensed course by rohitg00. Demo numbers are illustrative.
