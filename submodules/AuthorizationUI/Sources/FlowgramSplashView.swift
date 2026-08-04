import UIKit

// Flowgram: custom one-time splash shown before login (replaces the RMIntro onboarding).
final class FlowgramSplashView: UIView {
    private let gradientLayer = CAGradientLayer()
    private let logoContainer = UIView()
    private let planeLayer = CAShapeLayer()
    private let titleLabel = UILabel()
    private let subtitleLabel = UILabel()

    // Outlined plane from Telegram.icon/Assets/Plane.svg (viewBox 1024), fill-rule evenodd — the brand mark.
    private static let planeSubpaths: [[CGFloat]] = [
        [242.1,529.5,242.1,533.9,242.8,538.2,244.2,542.4,246.2,546.2,249.0,549.8,252.4,553.0,261.1,558.7,274.5,564.1,311.1,575.8,337.0,582.8,362.8,587.8,375.8,590.9,391.9,596.1,407.5,602.5,422.6,610.1,437.1,618.8,461.3,636.6,557.4,701.1,578.9,716.2,589.9,723.0,602.5,728.8,608.5,730.7,614.6,732.0,621.0,732.7,627.5,732.6,632.7,731.9,637.7,730.5,643.3,727.9,648.5,724.2,653.3,719.4,657.5,713.8,661.3,707.1,664.6,699.5,667.3,690.9,669.6,681.3,680.7,619.9,693.0,547.8,703.3,483.2,711.2,429.4,715.1,398.9,717.1,378.9,716.5,365.1,715.6,359.8,714.2,355.0,712.3,350.8,709.8,347.0,706.8,343.7,703.3,340.7,699.2,338.3,694.7,336.4,689.7,335.0,684.5,334.2,674.9,334.2,663.8,336.1,650.2,340.0,631.3,346.6,582.9,365.6,502.6,398.8,272.1,498.3,259.5,505.2,254.5,508.8,250.3,512.6,247.1,516.5,244.6,520.7,242.9,525.0,242.1,529.5],
        [272.9,531.7,278.7,527.8,286.9,523.8,418.4,466.7,519.5,423.5,602.4,389.3,640.9,374.3,664.8,366.2,673.0,364.1,679.2,363.3,683.8,363.8,686.7,365.1,687.6,371.2,687.7,378.9,681.4,430.5,669.0,512.7,652.4,611.7,642.0,669.7,639.3,682.2,636.9,689.7,634.0,696.0,630.9,700.5,627.7,703.0,622.0,703.3,615.3,702.2,608.5,699.5,600.5,695.2,477.6,612.2,454.1,594.9,440.3,586.4,425.1,578.3,407.6,570.6,390.3,564.6,373.8,560.2,347.3,555.0,328.1,550.2,286.6,537.3,278.4,534.3,272.9,531.7]
    ]

    override init(frame: CGRect) {
        super.init(frame: frame)

        // Brand-green gradient background.
        self.gradientLayer.colors = [
            UIColor(red: 0.164, green: 0.769, blue: 0.431, alpha: 1.0).cgColor, // #2AC46E
            UIColor(red: 0.039, green: 0.478, blue: 0.259, alpha: 1.0).cgColor  // #0A7A43
        ]
        self.gradientLayer.startPoint = CGPoint(x: 0.5, y: 0.0)
        self.gradientLayer.endPoint = CGPoint(x: 0.5, y: 1.0)
        self.layer.addSublayer(self.gradientLayer)

        // Flowgram outlined plane mark (white).
        self.planeLayer.fillColor = UIColor.white.cgColor
        self.planeLayer.fillRule = .evenOdd
        self.logoContainer.layer.addSublayer(self.planeLayer)
        self.addSubview(self.logoContainer)

        self.titleLabel.text = "Flowgram"
        self.titleLabel.font = .systemFont(ofSize: 42.0, weight: .bold)
        self.titleLabel.textColor = .white
        self.titleLabel.textAlignment = .center
        self.addSubview(self.titleLabel)

        self.subtitleLabel.text = "Messaging that flows"
        self.subtitleLabel.font = .systemFont(ofSize: 17.0, weight: .regular)
        self.subtitleLabel.textColor = UIColor.white.withAlphaComponent(0.9)
        self.subtitleLabel.textAlignment = .center
        self.addSubview(self.subtitleLabel)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    private func planePath(in rect: CGRect) -> UIBezierPath {
        let subpaths = FlowgramSplashView.planeSubpaths
        var minX = CGFloat.greatestFiniteMagnitude, minY = CGFloat.greatestFiniteMagnitude
        var maxX = -CGFloat.greatestFiniteMagnitude, maxY = -CGFloat.greatestFiniteMagnitude
        for sp in subpaths {
            var i = 0
            while i < sp.count - 1 {
                let x = sp[i], y = sp[i + 1]
                minX = min(minX, x); minY = min(minY, y)
                maxX = max(maxX, x); maxY = max(maxY, y)
                i += 2
            }
        }
        let pathW = max(maxX - minX, 1.0), pathH = max(maxY - minY, 1.0)
        let scale = min(rect.width / pathW, rect.height / pathH)
        let drawW = pathW * scale, drawH = pathH * scale
        let originX = rect.minX + (rect.width - drawW) / 2.0 - minX * scale
        let originY = rect.minY + (rect.height - drawH) / 2.0 - minY * scale

        let path = UIBezierPath()
        for sp in subpaths {
            var i = 0
            var first = true
            while i < sp.count - 1 {
                let point = CGPoint(x: sp[i] * scale + originX, y: sp[i + 1] * scale + originY)
                if first {
                    path.move(to: point)
                    first = false
                } else {
                    path.addLine(to: point)
                }
                i += 2
            }
            path.close()
        }
        path.usesEvenOddFillRule = true
        return path
    }

    override func layoutSubviews() {
        super.layoutSubviews()
        self.gradientLayer.frame = self.bounds

        let centerX = self.bounds.midX
        let logoSize: CGFloat = 110.0
        let blockCenterY = self.bounds.midY - 30.0

        self.logoContainer.frame = CGRect(x: centerX - logoSize / 2.0, y: blockCenterY - logoSize, width: logoSize, height: logoSize)
        self.planeLayer.frame = self.logoContainer.bounds
        self.planeLayer.path = self.planePath(in: self.logoContainer.bounds).cgPath

        self.titleLabel.sizeToFit()
        self.titleLabel.center = CGPoint(x: centerX, y: blockCenterY + 26.0)

        self.subtitleLabel.sizeToFit()
        self.subtitleLabel.center = CGPoint(x: centerX, y: self.titleLabel.frame.maxY + 20.0)
    }

    func animateIn() {
        let items: [UIView] = [self.logoContainer, self.titleLabel, self.subtitleLabel]
        for (index, view) in items.enumerated() {
            view.alpha = 0.0
            view.transform = CGAffineTransform(translationX: 0.0, y: 14.0)
            UIView.animate(withDuration: 0.5, delay: 0.1 * Double(index), options: [.curveEaseOut], animations: {
                view.alpha = 1.0
                view.transform = .identity
            }, completion: nil)
        }
    }
}
