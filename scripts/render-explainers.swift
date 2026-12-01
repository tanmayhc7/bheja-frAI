// Render with: swift scripts/render-explainers.swift <frame-directory>
// Frames are 960 × 540 at 24 fps. Encode each subdirectory as H.264 for the course.
import AppKit

let width = 960
let height = 540
let fps = 24
let size = NSSize(width: width, height: height)
let output = URL(fileURLWithPath: CommandLine.arguments[1], isDirectory: true)
let teal = color(0x79D8D3)
let ink = color(0xEDF9F8)
let muted = color(0xA8C7C8)
let line = color(0x315257)

func color(_ rgb: Int) -> NSColor {
    NSColor(srgbRed: CGFloat((rgb >> 16) & 255) / 255,
            green: CGFloat((rgb >> 8) & 255) / 255,
            blue: CGFloat(rgb & 255) / 255, alpha: 1)
}

func label(_ value: String, _ x: CGFloat, _ y: CGFloat, _ fontSize: CGFloat,
           _ fill: NSColor = ink, weight: NSFont.Weight = .regular, mono: Bool = false) {
    let font = mono ? NSFont.monospacedSystemFont(ofSize: fontSize, weight: weight)
                    : NSFont.systemFont(ofSize: fontSize, weight: weight)
    (value as NSString).draw(at: NSPoint(x: x, y: y), withAttributes: [.font: font, .foregroundColor: fill])
}

func box(_ x: CGFloat, _ y: CGFloat, _ w: CGFloat, _ h: CGFloat, _ fill: NSColor, border: NSColor = line) {
    let path = NSBezierPath(roundedRect: NSRect(x: x, y: y, width: w, height: h), xRadius: 14, yRadius: 14)
    fill.setFill()
    path.fill()
    border.setStroke()
    path.lineWidth = 1.5
    path.stroke()
}

func path(_ points: [NSPoint], _ fill: NSColor, _ thickness: CGFloat = 2) {
    guard let first = points.first else { return }
    let shape = NSBezierPath()
    shape.move(to: first)
    for point in points.dropFirst() { shape.line(to: point) }
    shape.lineWidth = thickness
    shape.lineCapStyle = .round
    shape.lineJoinStyle = .round
    fill.setStroke()
    shape.stroke()
}

func dot(_ center: NSPoint, _ radius: CGFloat, _ fill: NSColor) {
    fill.setFill()
    NSBezierPath(ovalIn: NSRect(x: center.x - radius, y: center.y - radius,
                              width: radius * 2, height: radius * 2)).fill()
}

func base(_ topic: String, _ title: String, _ caption: String) {
    color(0x101F23).setFill()
    NSBezierPath(rect: NSRect(origin: .zero, size: size)).fill()
    label("BHEJA FRAI  /  \(topic)", 44, 30, 15, teal, weight: .semibold, mono: true)
    label(title, 44, 61, 43, ink, weight: .bold)
    box(44, 449, 872, 57, color(0x1A3136))
    label(caption, 64, 464, 21)
}

func gradient(_ time: Double) {
    let marks = [0.0, 2.5, 5.0, 7.5, 10.0]
    let weights = [-2.0, 0.0, 1.0, 1.5, 1.75]
    let step = marks.lastIndex(where: { time >= $0 }) ?? 0
    let phase = min((time - marks[step]) / 0.75, 1)
    let movement = phase * phase * (3 - 2 * phase)
    let previous = weights[max(0, step - 1)]
    let w = previous + (weights[step] - previous) * movement
    let captions = [
        "Start with a weight of −2. Its prediction error gives a high loss.",
        "The slope here is negative, so the update moves the weight right.",
        "Recalculate the slope at the new weight. The next step is smaller.",
        "Each update lowers the loss as the weight approaches 2.",
        "Near the minimum, the slope flattens and the updates shrink."
    ]
    base("GRADIENT DESCENT", "Follow the loss downhill", captions[step])

    func point(_ weight: Double) -> NSPoint {
        NSPoint(x: 98 + (weight + 2.4) * 82, y: 398 - pow(weight - 2, 2) * 11.5)
    }
    box(44, 140, 560, 285, color(0x12272B))
    for y in stride(from: 206, through: 398, by: 48) {
        path([NSPoint(x: 94, y: y), NSPoint(x: 570, y: y)], line, 1)
    }
    label("Loss", 61, 153, 15, muted)
    label("Weight", 522, 399, 15, muted)
    path((-24...33).map { point(Double($0) / 10) }, teal, 4)
    dot(point(2), 5, muted)
    for oldStep in 0..<step { dot(point(weights[oldStep]), 5, line) }
    dot(point(w), 15, teal.withAlphaComponent(0.18))
    dot(point(w), 8, teal)

    box(625, 140, 291, 285, color(0x12272B))
    label("LOSS FUNCTION", 649, 163, 15, muted, mono: true)
    label("L(w) = (w − 2)²", 649, 192, 29, ink, weight: .semibold)
    label("Weight", 649, 254, 18, muted)
    label(String(format: "%.2f", w), 649, 281, 31, teal, weight: .bold, mono: true)
    label("Loss", 649, 335, 18, muted)
    label(String(format: "%.3f", pow(w - 2, 2)), 649, 361, 31, teal, weight: .bold, mono: true)
}

func rag(_ time: Double) {
    let stage = min(Int(time / 3), 3)
    let captions = [
        "A traveler asks what they can bring on the train.",
        "Search ranks passages and retrieves the one about luggage.",
        "The prompt contains the question and the retrieved passage.",
        "The model can answer from the passage and point to its source."
    ]
    base("RETRIEVAL-AUGMENTED GENERATION", "Look it up, then answer", captions[stage])

    let titles = ["Ask", "Retrieve", "Add context", "Answer"]
    let lines = [
        ["Can I bring a bike", "on the train?"],
        ["Luggage policy", "Folding bikes only."],
        ["Question", "+ luggage policy"],
        ["Yes, if it folds.", "[Luggage policy]"]
    ]
    for index in titles.indices {
        let x = 44 + CGFloat(index) * 222
        let visible = index <= stage
        let active = index == stage
        box(x, 204, 206, 152, active ? color(0x234246) : color(0x142A2F), border: active ? teal : line)
        label(titles[index], x + 16, 224, 24, visible ? teal : muted, weight: .bold)
        for (row, text) in lines[index].enumerated() where visible {
            label(text, x + 16, 269 + CGFloat(row) * 25, 17, ink)
        }
        guard index < titles.count - 1 else { continue }
        let arrow = index < stage ? teal : line
        path([NSPoint(x: x + 207, y: 279), NSPoint(x: x + 221, y: 279)], arrow)
        path([NSPoint(x: x + 216, y: 274), NSPoint(x: x + 221, y: 279), NSPoint(x: x + 216, y: 284)], arrow)
        if index == stage - 1 {
            let progress = min((time - Double(stage) * 3) / 0.65, 1)
            dot(NSPoint(x: x + 206 + progress * 17, y: 279), 4, teal)
        }
    }
}

func render(_ name: String, seconds: Int, draw: @escaping (Double) -> Void) throws {
    let directory = output.appendingPathComponent(name, isDirectory: true)
    try FileManager.default.createDirectory(at: directory, withIntermediateDirectories: true)
    for index in 0 ..< seconds * fps {
        try autoreleasepool {
            let image = NSImage(size: size, flipped: true) { _ in
                draw(Double(index) / Double(fps))
                return true
            }
            guard let tiff = image.tiffRepresentation,
                  let bitmap = NSBitmapImageRep(data: tiff),
                  let png = bitmap.representation(using: .png, properties: [:]) else {
                throw CocoaError(.fileWriteUnknown)
            }
            try png.write(to: directory.appendingPathComponent(String(format: "%04d.png", index)))
        }
    }
}

try render("gradient-descent", seconds: 13, draw: gradient)
try render("rag", seconds: 12, draw: rag)
