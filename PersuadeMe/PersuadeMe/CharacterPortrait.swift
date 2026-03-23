import SwiftUI
import UIKit

/// Core Graphics rendered character portrait — draws a distinctive silhouette for each scenario character.
struct CharacterPortrait: View {
    let character: Character
    let categoryColor: Color
    let size: CGFloat

    init(character: Character, categoryColor: Color, size: CGFloat = 60) {
        self.character = character
        self.categoryColor = categoryColor
        self.size = size
    }

    var body: some View {
        CharacterPortraitCanvas(name: character.name, categoryColor: UIColor(categoryColor), size: size)
            .frame(width: size, height: size)
            .clipShape(Circle())
            .overlay(
                Circle()
                    .stroke(categoryColor.opacity(0.4), lineWidth: 1.5)
            )
            .shadow(color: categoryColor.opacity(0.25), radius: 6)
    }
}

struct CharacterPortraitCanvas: UIViewRepresentable {
    let name: String
    let categoryColor: UIColor
    let size: CGFloat

    func makeUIView(context: Context) -> PortraitView {
        let view = PortraitView(frame: CGRect(x: 0, y: 0, width: size, height: size))
        view.characterName = name
        view.accentColor = categoryColor
        view.backgroundColor = .clear
        view.isOpaque = false
        return view
    }

    func updateUIView(_ uiView: PortraitView, context: Context) {
        uiView.characterName = name
        uiView.accentColor = categoryColor
        uiView.setNeedsDisplay()
    }
}

class PortraitView: UIView {
    var characterName: String = ""
    var accentColor: UIColor = .cyan

    override func draw(_ rect: CGRect) {
        guard let ctx = UIGraphicsGetCurrentContext() else { return }
        let s = min(rect.width, rect.height)
        let cx = rect.midX
        let cy = rect.midY

        // Background gradient circle
        let bgGrad = CGGradient(colorsSpace: CGColorSpaceCreateDeviceRGB(), colors: [
            accentColor.withAlphaComponent(0.2).cgColor,
            accentColor.withAlphaComponent(0.06).cgColor
        ] as CFArray, locations: [0, 1])!
        ctx.drawRadialGradient(bgGrad, startCenter: CGPoint(x: cx, y: cy * 0.7), startRadius: 0, endCenter: CGPoint(x: cx, y: cy), endRadius: s / 2, options: [])

        // Draw character-specific silhouette
        ctx.setStrokeColor(UIColor.white.withAlphaComponent(0.85).cgColor)
        ctx.setLineWidth(1.8)
        ctx.setLineCap(.round)
        ctx.setLineJoin(.round)

        switch characterName {
        case "Diana":
            drawDiana(ctx: ctx, cx: cx, cy: cy, s: s)
        case "Jordan":
            drawJordan(ctx: ctx, cx: cx, cy: cy, s: s)
        case "Priya Mehta":
            drawPriya(ctx: ctx, cx: cx, cy: cy, s: s)
        case "Marcus Webb":
            drawMarcus(ctx: ctx, cx: cx, cy: cy, s: s)
        case "Rachel Torres":
            drawRachel(ctx: ctx, cx: cx, cy: cy, s: s)
        case "Kai Okonkwo":
            drawKai(ctx: ctx, cx: cx, cy: cy, s: s)
        case "Elena Vasquez":
            drawElena(ctx: ctx, cx: cx, cy: cy, s: s)
        case "Linda Park":
            drawLinda(ctx: ctx, cx: cx, cy: cy, s: s)
        case "Tom Bradley":
            drawTom(ctx: ctx, cx: cx, cy: cy, s: s)
        case "Samantha Lee":
            drawSamantha(ctx: ctx, cx: cx, cy: cy, s: s)
        case "Raymond":
            drawRaymond(ctx: ctx, cx: cx, cy: cy, s: s)
        case "Frank Moretti":
            drawFrank(ctx: ctx, cx: cx, cy: cy, s: s)
        default:
            drawDefault(ctx: ctx, cx: cx, cy: cy, s: s)
        }
    }

    // Head shape helper
    private func headOval(ctx: CGContext, cx: CGFloat, cy: CGFloat, w: CGFloat, h: CGFloat) {
        ctx.strokeEllipse(in: CGRect(x: cx - w / 2, y: cy - h / 2, width: w, height: h))
    }

    // Eyes helper
    private func eyes(ctx: CGContext, cx: CGFloat, ey: CGFloat, spread: CGFloat, size: CGFloat) {
        ctx.fillEllipse(in: CGRect(x: cx - spread - size / 2, y: ey - size / 2, width: size, height: size))
        ctx.fillEllipse(in: CGRect(x: cx + spread - size / 2, y: ey - size / 2, width: size, height: size))
    }

    // MARK: - Characters

    private func drawDiana(ctx: CGContext, cx: CGFloat, cy: CGFloat, s: CGFloat) {
        // Updo hairstyle + sharp jaw
        let hy = cy - s * 0.08
        headOval(ctx: ctx, cx: cx, cy: hy, w: s * 0.38, h: s * 0.42)
        // Updo
        ctx.move(to: CGPoint(x: cx - s * 0.12, y: hy - s * 0.21))
        ctx.addCurve(to: CGPoint(x: cx + s * 0.12, y: hy - s * 0.21), control1: CGPoint(x: cx - s * 0.06, y: hy - s * 0.36), control2: CGPoint(x: cx + s * 0.06, y: hy - s * 0.36))
        ctx.strokePath()
        // Neck + shoulders
        ctx.move(to: CGPoint(x: cx - s * 0.04, y: hy + s * 0.21))
        ctx.addLine(to: CGPoint(x: cx - s * 0.04, y: hy + s * 0.28))
        ctx.addLine(to: CGPoint(x: cx - s * 0.22, y: hy + s * 0.38))
        ctx.strokePath()
        ctx.move(to: CGPoint(x: cx + s * 0.04, y: hy + s * 0.21))
        ctx.addLine(to: CGPoint(x: cx + s * 0.04, y: hy + s * 0.28))
        ctx.addLine(to: CGPoint(x: cx + s * 0.22, y: hy + s * 0.38))
        ctx.strokePath()
        // Eyes + confident smile
        ctx.setFillColor(UIColor.white.withAlphaComponent(0.8).cgColor)
        eyes(ctx: ctx, cx: cx, ey: hy - s * 0.02, spread: s * 0.07, size: s * 0.035)
        ctx.move(to: CGPoint(x: cx - s * 0.06, y: hy + s * 0.08))
        ctx.addQuadCurve(to: CGPoint(x: cx + s * 0.06, y: hy + s * 0.08), control: CGPoint(x: cx, y: hy + s * 0.12))
        ctx.strokePath()
    }

    private func drawJordan(ctx: CGContext, cx: CGFloat, cy: CGFloat, s: CGFloat) {
        let hy = cy - s * 0.06
        headOval(ctx: ctx, cx: cx, cy: hy, w: s * 0.36, h: s * 0.4)
        // Short hair
        ctx.move(to: CGPoint(x: cx - s * 0.18, y: hy - s * 0.1))
        ctx.addQuadCurve(to: CGPoint(x: cx + s * 0.18, y: hy - s * 0.1), control: CGPoint(x: cx, y: hy - s * 0.28))
        ctx.strokePath()
        // Glasses
        ctx.strokeEllipse(in: CGRect(x: cx - s * 0.14, y: hy - s * 0.07, width: s * 0.12, height: s * 0.1))
        ctx.strokeEllipse(in: CGRect(x: cx + s * 0.02, y: hy - s * 0.07, width: s * 0.12, height: s * 0.1))
        ctx.move(to: CGPoint(x: cx - s * 0.02, y: hy - s * 0.02))
        ctx.addLine(to: CGPoint(x: cx + s * 0.02, y: hy - s * 0.02))
        ctx.strokePath()
        // Eyes
        ctx.setFillColor(UIColor.white.withAlphaComponent(0.7).cgColor)
        eyes(ctx: ctx, cx: cx, ey: hy - s * 0.02, spread: s * 0.08, size: s * 0.028)
    }

    private func drawPriya(ctx: CGContext, cx: CGFloat, cy: CGFloat, s: CGFloat) {
        let hy = cy - s * 0.06
        headOval(ctx: ctx, cx: cx, cy: hy, w: s * 0.36, h: s * 0.42)
        // Long hair swept back
        ctx.move(to: CGPoint(x: cx - s * 0.18, y: hy - s * 0.08))
        ctx.addQuadCurve(to: CGPoint(x: cx + s * 0.14, y: hy - s * 0.15), control: CGPoint(x: cx, y: hy - s * 0.28))
        ctx.addLine(to: CGPoint(x: cx + s * 0.2, y: hy + s * 0.2))
        ctx.strokePath()
        ctx.move(to: CGPoint(x: cx - s * 0.18, y: hy - s * 0.05))
        ctx.addLine(to: CGPoint(x: cx - s * 0.22, y: hy + s * 0.25))
        ctx.strokePath()
        // Pearl earring
        ctx.setFillColor(accentColor.withAlphaComponent(0.6).cgColor)
        ctx.fillEllipse(in: CGRect(x: cx + s * 0.18, y: hy + s * 0.04, width: s * 0.04, height: s * 0.04))
        // Sharp eyes
        ctx.setFillColor(UIColor.white.withAlphaComponent(0.8).cgColor)
        eyes(ctx: ctx, cx: cx, ey: hy - s * 0.02, spread: s * 0.07, size: s * 0.032)
    }

    private func drawMarcus(ctx: CGContext, cx: CGFloat, cy: CGFloat, s: CGFloat) {
        let hy = cy - s * 0.06
        // Square-ish jaw
        let headPath = CGMutablePath()
        headPath.addRoundedRect(in: CGRect(x: cx - s * 0.17, y: hy - s * 0.2, width: s * 0.34, height: s * 0.42), cornerWidth: s * 0.1, cornerHeight: s * 0.12)
        ctx.addPath(headPath)
        ctx.strokePath()
        // Short hair
        ctx.move(to: CGPoint(x: cx - s * 0.17, y: hy - s * 0.12))
        ctx.addQuadCurve(to: CGPoint(x: cx + s * 0.17, y: hy - s * 0.12), control: CGPoint(x: cx, y: hy - s * 0.25))
        ctx.strokePath()
        // Tie triangle
        ctx.setFillColor(accentColor.withAlphaComponent(0.5).cgColor)
        let tiePath = CGMutablePath()
        tiePath.move(to: CGPoint(x: cx, y: hy + s * 0.22))
        tiePath.addLine(to: CGPoint(x: cx - s * 0.04, y: hy + s * 0.32))
        tiePath.addLine(to: CGPoint(x: cx + s * 0.04, y: hy + s * 0.32))
        tiePath.closeSubpath()
        ctx.addPath(tiePath)
        ctx.fillPath()
        // Eyes
        ctx.setFillColor(UIColor.white.withAlphaComponent(0.8).cgColor)
        eyes(ctx: ctx, cx: cx, ey: hy - s * 0.02, spread: s * 0.07, size: s * 0.03)
    }

    private func drawRachel(ctx: CGContext, cx: CGFloat, cy: CGFloat, s: CGFloat) {
        let hy = cy - s * 0.06
        headOval(ctx: ctx, cx: cx, cy: hy, w: s * 0.36, h: s * 0.42)
        // Medium hair
        ctx.move(to: CGPoint(x: cx - s * 0.18, y: hy - s * 0.06))
        ctx.addQuadCurve(to: CGPoint(x: cx + s * 0.18, y: hy - s * 0.06), control: CGPoint(x: cx, y: hy - s * 0.26))
        ctx.strokePath()
        ctx.move(to: CGPoint(x: cx - s * 0.18, y: hy - s * 0.04))
        ctx.addLine(to: CGPoint(x: cx - s * 0.2, y: hy + s * 0.15))
        ctx.strokePath()
        ctx.move(to: CGPoint(x: cx + s * 0.18, y: hy - s * 0.04))
        ctx.addLine(to: CGPoint(x: cx + s * 0.2, y: hy + s * 0.15))
        ctx.strokePath()
        // Warm smile
        ctx.move(to: CGPoint(x: cx - s * 0.07, y: hy + s * 0.08))
        ctx.addQuadCurve(to: CGPoint(x: cx + s * 0.07, y: hy + s * 0.08), control: CGPoint(x: cx, y: hy + s * 0.14))
        ctx.strokePath()
        ctx.setFillColor(UIColor.white.withAlphaComponent(0.8).cgColor)
        eyes(ctx: ctx, cx: cx, ey: hy - s * 0.02, spread: s * 0.07, size: s * 0.032)
    }

    private func drawKai(ctx: CGContext, cx: CGFloat, cy: CGFloat, s: CGFloat) {
        let hy = cy - s * 0.06
        headOval(ctx: ctx, cx: cx, cy: hy, w: s * 0.36, h: s * 0.4)
        // Textured/styled hair
        for i in 0..<5 {
            let offset = CGFloat(i) * s * 0.06 - s * 0.12
            ctx.move(to: CGPoint(x: cx + offset, y: hy - s * 0.2))
            ctx.addQuadCurve(to: CGPoint(x: cx + offset + s * 0.03, y: hy - s * 0.14), control: CGPoint(x: cx + offset + s * 0.05, y: hy - s * 0.24))
            ctx.strokePath()
        }
        // Relaxed smile
        ctx.move(to: CGPoint(x: cx - s * 0.06, y: hy + s * 0.07))
        ctx.addQuadCurve(to: CGPoint(x: cx + s * 0.06, y: hy + s * 0.07), control: CGPoint(x: cx, y: hy + s * 0.12))
        ctx.strokePath()
        ctx.setFillColor(UIColor.white.withAlphaComponent(0.8).cgColor)
        eyes(ctx: ctx, cx: cx, ey: hy - s * 0.02, spread: s * 0.07, size: s * 0.032)
    }

    private func drawElena(ctx: CGContext, cx: CGFloat, cy: CGFloat, s: CGFloat) {
        let hy = cy - s * 0.06
        headOval(ctx: ctx, cx: cx, cy: hy, w: s * 0.35, h: s * 0.42)
        // Elegant updo
        ctx.move(to: CGPoint(x: cx - s * 0.14, y: hy - s * 0.16))
        ctx.addCurve(to: CGPoint(x: cx + s * 0.1, y: hy - s * 0.22), control1: CGPoint(x: cx - s * 0.05, y: hy - s * 0.34), control2: CGPoint(x: cx + s * 0.05, y: hy - s * 0.34))
        ctx.addQuadCurve(to: CGPoint(x: cx + s * 0.16, y: hy - s * 0.14), control: CGPoint(x: cx + s * 0.18, y: hy - s * 0.2))
        ctx.strokePath()
        // Pearl dots
        ctx.setFillColor(accentColor.withAlphaComponent(0.5).cgColor)
        ctx.fillEllipse(in: CGRect(x: cx - s * 0.18, y: hy + s * 0.03, width: s * 0.03, height: s * 0.03))
        ctx.fillEllipse(in: CGRect(x: cx + s * 0.16, y: hy + s * 0.03, width: s * 0.03, height: s * 0.03))
        ctx.setFillColor(UIColor.white.withAlphaComponent(0.8).cgColor)
        eyes(ctx: ctx, cx: cx, ey: hy - s * 0.02, spread: s * 0.07, size: s * 0.03)
    }

    private func drawLinda(ctx: CGContext, cx: CGFloat, cy: CGFloat, s: CGFloat) {
        let hy = cy - s * 0.06
        headOval(ctx: ctx, cx: cx, cy: hy, w: s * 0.36, h: s * 0.42)
        // Power bob
        ctx.move(to: CGPoint(x: cx - s * 0.18, y: hy - s * 0.1))
        ctx.addQuadCurve(to: CGPoint(x: cx + s * 0.18, y: hy - s * 0.1), control: CGPoint(x: cx, y: hy - s * 0.26))
        ctx.strokePath()
        ctx.move(to: CGPoint(x: cx - s * 0.18, y: hy - s * 0.08))
        ctx.addLine(to: CGPoint(x: cx - s * 0.17, y: hy + s * 0.06))
        ctx.strokePath()
        ctx.move(to: CGPoint(x: cx + s * 0.18, y: hy - s * 0.08))
        ctx.addLine(to: CGPoint(x: cx + s * 0.17, y: hy + s * 0.06))
        ctx.strokePath()
        // Sharp shoulders
        ctx.move(to: CGPoint(x: cx - s * 0.06, y: hy + s * 0.21))
        ctx.addLine(to: CGPoint(x: cx - s * 0.25, y: hy + s * 0.3))
        ctx.strokePath()
        ctx.move(to: CGPoint(x: cx + s * 0.06, y: hy + s * 0.21))
        ctx.addLine(to: CGPoint(x: cx + s * 0.25, y: hy + s * 0.3))
        ctx.strokePath()
        ctx.setFillColor(UIColor.white.withAlphaComponent(0.8).cgColor)
        eyes(ctx: ctx, cx: cx, ey: hy - s * 0.02, spread: s * 0.07, size: s * 0.032)
    }

    private func drawTom(ctx: CGContext, cx: CGFloat, cy: CGFloat, s: CGFloat) {
        let hy = cy - s * 0.06
        headOval(ctx: ctx, cx: cx, cy: hy, w: s * 0.38, h: s * 0.42)
        // Strong brow
        ctx.setLineWidth(2.5)
        ctx.move(to: CGPoint(x: cx - s * 0.12, y: hy - s * 0.08))
        ctx.addLine(to: CGPoint(x: cx - s * 0.04, y: hy - s * 0.1))
        ctx.strokePath()
        ctx.move(to: CGPoint(x: cx + s * 0.04, y: hy - s * 0.1))
        ctx.addLine(to: CGPoint(x: cx + s * 0.12, y: hy - s * 0.08))
        ctx.strokePath()
        ctx.setLineWidth(1.8)
        // Short hair
        ctx.move(to: CGPoint(x: cx - s * 0.19, y: hy - s * 0.08))
        ctx.addQuadCurve(to: CGPoint(x: cx + s * 0.19, y: hy - s * 0.08), control: CGPoint(x: cx, y: hy - s * 0.26))
        ctx.strokePath()
        // Stern mouth
        ctx.move(to: CGPoint(x: cx - s * 0.05, y: hy + s * 0.1))
        ctx.addLine(to: CGPoint(x: cx + s * 0.05, y: hy + s * 0.1))
        ctx.strokePath()
        ctx.setFillColor(UIColor.white.withAlphaComponent(0.8).cgColor)
        eyes(ctx: ctx, cx: cx, ey: hy - s * 0.02, spread: s * 0.08, size: s * 0.032)
    }

    private func drawSamantha(ctx: CGContext, cx: CGFloat, cy: CGFloat, s: CGFloat) {
        let hy = cy - s * 0.06
        headOval(ctx: ctx, cx: cx, cy: hy, w: s * 0.36, h: s * 0.42)
        // Shoulder-length hair
        ctx.move(to: CGPoint(x: cx - s * 0.18, y: hy - s * 0.08))
        ctx.addQuadCurve(to: CGPoint(x: cx + s * 0.18, y: hy - s * 0.08), control: CGPoint(x: cx, y: hy - s * 0.24))
        ctx.strokePath()
        ctx.move(to: CGPoint(x: cx - s * 0.18, y: hy - s * 0.04))
        ctx.addQuadCurve(to: CGPoint(x: cx - s * 0.16, y: hy + s * 0.18), control: CGPoint(x: cx - s * 0.22, y: hy + s * 0.1))
        ctx.strokePath()
        ctx.move(to: CGPoint(x: cx + s * 0.18, y: hy - s * 0.04))
        ctx.addQuadCurve(to: CGPoint(x: cx + s * 0.16, y: hy + s * 0.18), control: CGPoint(x: cx + s * 0.22, y: hy + s * 0.1))
        ctx.strokePath()
        // Neutral thoughtful expression
        ctx.move(to: CGPoint(x: cx - s * 0.04, y: hy + s * 0.09))
        ctx.addLine(to: CGPoint(x: cx + s * 0.04, y: hy + s * 0.09))
        ctx.strokePath()
        ctx.setFillColor(UIColor.white.withAlphaComponent(0.8).cgColor)
        eyes(ctx: ctx, cx: cx, ey: hy - s * 0.02, spread: s * 0.07, size: s * 0.03)
    }

    private func drawRaymond(ctx: CGContext, cx: CGFloat, cy: CGFloat, s: CGFloat) {
        let hy = cy - s * 0.06
        headOval(ctx: ctx, cx: cx, cy: hy, w: s * 0.38, h: s * 0.42)
        // Gray hair lines
        ctx.setStrokeColor(UIColor.white.withAlphaComponent(0.5).cgColor)
        ctx.move(to: CGPoint(x: cx - s * 0.12, y: hy - s * 0.18))
        ctx.addLine(to: CGPoint(x: cx - s * 0.16, y: hy - s * 0.08))
        ctx.strokePath()
        ctx.move(to: CGPoint(x: cx + s * 0.08, y: hy - s * 0.19))
        ctx.addLine(to: CGPoint(x: cx + s * 0.14, y: hy - s * 0.09))
        ctx.strokePath()
        ctx.setStrokeColor(UIColor.white.withAlphaComponent(0.85).cgColor)
        // Collar lines
        ctx.move(to: CGPoint(x: cx - s * 0.08, y: hy + s * 0.22))
        ctx.addLine(to: CGPoint(x: cx - s * 0.12, y: hy + s * 0.35))
        ctx.strokePath()
        ctx.move(to: CGPoint(x: cx + s * 0.08, y: hy + s * 0.22))
        ctx.addLine(to: CGPoint(x: cx + s * 0.12, y: hy + s * 0.35))
        ctx.strokePath()
        ctx.setFillColor(UIColor.white.withAlphaComponent(0.8).cgColor)
        eyes(ctx: ctx, cx: cx, ey: hy - s * 0.02, spread: s * 0.07, size: s * 0.03)
    }

    private func drawFrank(ctx: CGContext, cx: CGFloat, cy: CGFloat, s: CGFloat) {
        let hy = cy - s * 0.06
        // Rounder face
        headOval(ctx: ctx, cx: cx, cy: hy, w: s * 0.4, h: s * 0.42)
        // Balding — hair only on sides
        ctx.move(to: CGPoint(x: cx - s * 0.2, y: hy - s * 0.04))
        ctx.addQuadCurve(to: CGPoint(x: cx - s * 0.12, y: hy - s * 0.18), control: CGPoint(x: cx - s * 0.22, y: hy - s * 0.14))
        ctx.strokePath()
        ctx.move(to: CGPoint(x: cx + s * 0.2, y: hy - s * 0.04))
        ctx.addQuadCurve(to: CGPoint(x: cx + s * 0.12, y: hy - s * 0.18), control: CGPoint(x: cx + s * 0.22, y: hy - s * 0.14))
        ctx.strokePath()
        // Warm smile
        ctx.move(to: CGPoint(x: cx - s * 0.07, y: hy + s * 0.08))
        ctx.addQuadCurve(to: CGPoint(x: cx + s * 0.07, y: hy + s * 0.08), control: CGPoint(x: cx, y: hy + s * 0.14))
        ctx.strokePath()
        ctx.setFillColor(UIColor.white.withAlphaComponent(0.8).cgColor)
        eyes(ctx: ctx, cx: cx, ey: hy - s * 0.02, spread: s * 0.08, size: s * 0.032)
    }

    private func drawDefault(ctx: CGContext, cx: CGFloat, cy: CGFloat, s: CGFloat) {
        let hy = cy - s * 0.06
        headOval(ctx: ctx, cx: cx, cy: hy, w: s * 0.36, h: s * 0.42)
        ctx.setFillColor(UIColor.white.withAlphaComponent(0.8).cgColor)
        eyes(ctx: ctx, cx: cx, ey: hy - s * 0.02, spread: s * 0.07, size: s * 0.03)
    }
}
