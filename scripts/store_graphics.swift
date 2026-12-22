// Draws the app icon and the App Store hero image with CoreGraphics.
//
// Usage:
//   swift scripts/store_graphics.swift icon   writes the 1024 px app icon
//   swift scripts/store_graphics.swift hero   writes docs/images/store-hero.png
//                                             from the English screenshots
import AppKit
import CoreGraphics

let ball = CGColor(red: 0.67, green: 1.0, blue: 0.0, alpha: 1)
let court = CGColor(red: 0.04, green: 0.16, blue: 0.10, alpha: 1)
let black = CGColor(red: 0, green: 0, blue: 0, alpha: 1)

func canvas(width: Int, height: Int) -> CGContext {
    CGContext(data: nil, width: width, height: height, bitsPerComponent: 8, bytesPerRow: 0,
              space: CGColorSpace(name: CGColorSpace.sRGB)!, bitmapInfo: CGImageAlphaInfo.noneSkipLast.rawValue)!
}

func save(_ context: CGContext, to path: String) {
    let image = NSBitmapImageRep(cgImage: context.makeImage()!)
    try! image.representation(using: .png, properties: [:])!.write(to: URL(fileURLWithPath: path))
    print("Generated \(path)")
}

/// The ball with its two seams cut out, as in the Garmin icon.
func drawBall(in context: CGContext, center: CGPoint, radius: CGFloat, background: CGColor) {
    context.saveGState()
    context.addEllipse(in: CGRect(x: center.x - radius, y: center.y - radius, width: radius * 2, height: radius * 2))
    context.clip()
    context.setFillColor(ball)
    context.fill(CGRect(x: center.x - radius, y: center.y - radius, width: radius * 2, height: radius * 2))
    drawSeams(in: context, center: center, radius: radius, background: background)
    context.restoreGState()
}

func drawSeams(in context: CGContext, center: CGPoint, radius: CGFloat, background: CGColor) {
    let seamRadius = radius * 26 / 30
    context.setStrokeColor(background)
    context.setLineWidth(radius * 4 / 30)
    for offset in [-radius * 38 / 30, radius * 38 / 30] {
        context.strokeEllipse(in: CGRect(x: center.x + offset - seamRadius, y: center.y - seamRadius,
                                         width: seamRadius * 2, height: seamRadius * 2))
    }
}

func drawIcon() {
    let context = canvas(width: 1024, height: 1024)
    context.setFillColor(court)
    context.fill(CGRect(x: 0, y: 0, width: 1024, height: 1024))
    drawBall(in: context, center: CGPoint(x: 512, y: 512), radius: 330, background: court)
    save(context, to: "App/Resources/Assets.xcassets/AppIcon.appiconset/AppIcon.png")
}

func drawText(_ text: String, in context: CGContext, at point: CGPoint, size: CGFloat, color: NSColor) {
    let attributes: [NSAttributedString.Key: Any] = [.font: NSFont.systemFont(ofSize: size, weight: .bold), .foregroundColor: color]
    NSGraphicsContext.current = NSGraphicsContext(cgContext: context, flipped: false)
    NSAttributedString(string: text, attributes: attributes).draw(at: point)
}

/// The title on the left and three screenshots in a row on the right.
func drawHero() {
    let context = canvas(width: 2400, height: 1000)
    context.setFillColor(black)
    context.fill(CGRect(x: 0, y: 0, width: 2400, height: 1000))
    drawBall(in: context, center: CGPoint(x: 220, y: 690), radius: 110, background: black)
    drawText("Tennis", in: context, at: CGPoint(x: 120, y: 400), size: 140, color: .white)
    drawText("Score every point", in: context, at: CGPoint(x: 120, y: 320), size: 48, color: NSColor(cgColor: ball)!)
    drawText("from your wrist", in: context, at: CGPoint(x: 120, y: 255), size: 48, color: NSColor(cgColor: ball)!)
    let shots = ["match", "ending", "report"].map { "docs/images/en-49mm-\($0).png" }
    for (index, path) in shots.enumerated() {
        guard let image = NSImage(contentsOfFile: path)?.cgImage(forProposedRect: nil, context: nil, hints: nil) else { continue }
        let height: CGFloat = 640
        let width = height * CGFloat(image.width) / CGFloat(image.height)
        let frame = CGRect(x: 2340 - 3 * width - 80 + CGFloat(index) * (width + 40), y: 180, width: width, height: height)
        drawScreen(image, in: context, frame: frame)
    }
    save(context, to: "docs/images/store-hero.png")
}

/// A screenshot with the rounded corners of the watch screen.
func drawScreen(_ image: CGImage, in context: CGContext, frame: CGRect) {
    context.setFillColor(CGColor(gray: 0.2, alpha: 1))
    context.addPath(CGPath(roundedRect: frame.insetBy(dx: -16, dy: -16), cornerWidth: 86, cornerHeight: 86, transform: nil))
    context.fillPath()
    context.saveGState()
    context.addPath(CGPath(roundedRect: frame, cornerWidth: 70, cornerHeight: 70, transform: nil))
    context.clip()
    context.draw(image, in: frame)
    context.restoreGState()
}

switch CommandLine.arguments.dropFirst().first {
case "icon": drawIcon()
case "hero": drawHero()
default: print("usage: swift scripts/store_graphics.swift icon|hero"); exit(2)
}
