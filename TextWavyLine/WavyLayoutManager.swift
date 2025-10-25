//
//  WavyLayoutManager.swift
//  TextWavyLine
//
//  Created by linghugoogle on 2025/10/24.
//

import UIKit
import Foundation

class WavyLayoutManager: NSLayoutManager {

    var wavyLineColor: UIColor = .red
    var wavyLineWidth: CGFloat = 1.0
    var waveHeight: CGFloat = 2.0
    var waveWidth: CGFloat = 10.0
    var wavyRanges: [NSRange] = []

    override func drawGlyphs(forGlyphRange glyphsToShow: NSRange, at origin: CGPoint) {
        super.drawGlyphs(forGlyphRange: glyphsToShow, at: origin)

        drawWavyUnderlines(forGlyphRange: glyphsToShow, at: origin)
    }

    func addWavyRange(_ range: NSRange) {
        wavyRanges.append(range)

        invalidateDisplay(forCharacterRange: range)
    }

    func removeWavyRange(_ range: NSRange) {
        wavyRanges.removeAll { NSEqualRanges($0, range) }

        invalidateDisplay(forCharacterRange: range)
    }

    func clearAllWavyRanges() {
        let allRanges = wavyRanges
        wavyRanges.removeAll()

        for range in allRanges {
            invalidateDisplay(forCharacterRange: range)
        }
    }

    public func drawWavyUnderlines(forGlyphRange glyphRange: NSRange, at origin: CGPoint) {
        guard let context = UIGraphicsGetCurrentContext() else {
            return
        }

        context.saveGState()

        context.setStrokeColor(wavyLineColor.cgColor)
        context.setLineWidth(wavyLineWidth)
        context.setLineCap(.round)
        context.setLineJoin(.round)

        for wavyRange in wavyRanges {
            let wavyGlyphRange = self.glyphRange(forCharacterRange: wavyRange, actualCharacterRange: nil)

            let intersection = NSIntersectionRange(glyphRange, wavyGlyphRange)
            if intersection.length > 0 {
                guard let textContainer = self.textContainer(forGlyphAt: intersection.location, effectiveRange: nil) else {
                    continue
                }

                let boundingRect = self.boundingRect(forGlyphRange: intersection, in: textContainer)

                var effectiveRange = NSRange()
                let lineRect = self.lineFragmentRect(forGlyphAt: intersection.location, effectiveRange: &effectiveRange)

                let wavyLineY = origin.y + lineRect.maxY + 1
                let startX = origin.x + boundingRect.minX + 2
                let width = boundingRect.width - 4

                if width > 0 {
                    self.drawWavyLine(context: context,
                                      startX: startX,
                                      y: wavyLineY,
                                      width: width)
                }
            }
        }

        context.restoreGState()
    }

    public func drawWavyLine(context: CGContext, startX: CGFloat, y: CGFloat, width: CGFloat) {
        guard width > 0 else { return }

        let frequency = 2.0 * Double.pi / Double(waveWidth)
        let step: CGFloat = 1.0
        var currentX = startX

        context.move(to: CGPoint(x: currentX, y: y))

        while currentX <= startX + width {
            let phase = Double(currentX - startX) * frequency
            let waveY = y + CGFloat(sin(phase)) * waveHeight
            context.addLine(to: CGPoint(x: currentX, y: waveY))
            currentX += step
        }

        context.strokePath()
    }
}
