// Draws AppIcon.iconset. Run via `make icon`.
import AppKit

let output = URL(fileURLWithPath: CommandLine.arguments[1])
try? FileManager.default.createDirectory(at: output, withIntermediateDirectories: true)

let top = NSColor(srgbRed: 0.33, green: 0.47, blue: 0.71, alpha: 1)
let bottom = NSColor(srgbRed: 0.11, green: 0.16, blue: 0.27, alpha: 1)

/// Two mirrored curves that meet in a point on each side.
func eyeShape(center: NSPoint, width: CGFloat, height: CGFloat) -> NSBezierPath {
    let left = NSPoint(x: center.x - width / 2, y: center.y)
    let right = NSPoint(x: center.x + width / 2, y: center.y)
    // A cubic curve reaches three quarters of the way to its control points.
    let lift = height / 2 / 0.75
    let path = NSBezierPath()
    path.move(to: left)
    path.curve(
        to: right,
        controlPoint1: NSPoint(x: center.x - width * 0.22, y: center.y + lift),
        controlPoint2: NSPoint(x: center.x + width * 0.22, y: center.y + lift)
    )
    path.curve(
        to: left,
        controlPoint1: NSPoint(x: center.x + width * 0.22, y: center.y - lift),
        controlPoint2: NSPoint(x: center.x - width * 0.22, y: center.y - lift)
    )
    path.close()
    return path
}

func circle(center: NSPoint, radius: CGFloat) -> NSBezierPath {
    NSBezierPath(ovalIn: NSRect(x: center.x - radius, y: center.y - radius, width: radius * 2, height: radius * 2))
}

func icon(size: CGFloat) -> NSImage {
    let image = NSImage(size: CGSize(width: size, height: size))
    image.lockFocus()

    let plate = NSRect(x: 0, y: 0, width: size, height: size).insetBy(dx: size * 0.09, dy: size * 0.09)
    let radius = plate.width * 0.2237
    NSGradient(colors: [top, bottom])?.draw(in: NSBezierPath(roundedRect: plate, xRadius: radius, yRadius: radius), angle: -90)

    let center = NSPoint(x: size / 2, y: size / 2)
    NSColor.white.setFill()
    eyeShape(center: center, width: size * 0.6, height: size * 0.36).fill()
    bottom.setFill()
    circle(center: center, radius: size * 0.125).fill()
    NSColor.white.setFill()
    circle(center: NSPoint(x: center.x + size * 0.045, y: center.y + size * 0.045), radius: size * 0.034).fill()

    image.unlockFocus()
    return image
}

func write(_ image: NSImage, to name: String) throws {
    guard let tiff = image.tiffRepresentation,
          let png = NSBitmapImageRep(data: tiff)?.representation(using: .png, properties: [:])
    else { fatalError("cannot encode \(name)") }
    try png.write(to: output.appendingPathComponent(name))
}

for points in [16, 32, 128, 256, 512] {
    try write(icon(size: CGFloat(points)), to: "icon_\(points)x\(points).png")
    try write(icon(size: CGFloat(points * 2)), to: "icon_\(points)x\(points)@2x.png")
}
