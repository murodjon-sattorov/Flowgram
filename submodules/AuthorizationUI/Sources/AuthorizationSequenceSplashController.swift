import Foundation
import UIKit
import Display
import AsyncDisplayKit
import FlowgramCore
import SSignalKit
import SwiftSignalKit
import FlowgramPresentationData
import SolidRoundedButtonNode

public final class AuthorizationSequenceSplashController: ViewController {
    private var controllerNode: AuthorizationSequenceSplashControllerNode {
        return self.displayNode as! AuthorizationSequenceSplashControllerNode
    }

    private let accountManager: AccountManager<FlowgramAccountManagerTypes>
    private let account: UnauthorizedAccount
    private let theme: PresentationTheme

    // Flowgram: custom splash instead of the RMIntro onboarding.
    private let splashView = FlowgramSplashView()

    private var validLayout: ContainerViewLayout?

    var nextPressed: ((PresentationStrings?) -> Void)?

    private let suggestedLocalization = Promise<SuggestedLocalizationInfo?>()
    private let activateLocalizationDisposable = MetaDisposable()

    private let startButton: SolidRoundedButtonNode

    private var didAppearOnce = false

    init(accountManager: AccountManager<FlowgramAccountManagerTypes>, account: UnauthorizedAccount, theme: PresentationTheme) {
        self.accountManager = accountManager
        self.account = account
        self.theme = theme

        self.suggestedLocalization.set(.single(nil)
        |> then(FlowgramEngineUnauthorized(account: self.account).localization.currentlySuggestedLocalization(extractKeys: ["Login.ContinueWithLocalization"])))

        self.startButton = SolidRoundedButtonNode(title: "Get Started", theme: SolidRoundedButtonTheme(theme: theme), glass: false, height: 50.0, cornerRadius: 50.0 * 0.5, isShimmering: true)
        self.startButton.accessibilityIdentifier = "Auth.Welcome.StartButton"

        super.init(navigationBarPresentationData: nil)

        self._hasGlassStyle = true

        self.supportedOrientations = ViewControllerSupportedOrientations(regularSize: .all, compactSize: .portrait)

        self.statusBar.statusBarStyle = .White

        self.startButton.pressed = { [weak self] in
            self?.activateLocalization("en")
        }
    }

    required init(coder aDecoder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    deinit {
        self.activateLocalizationDisposable.dispose()
    }

    public override func loadDisplayNode() {
        self.displayNode = AuthorizationSequenceSplashControllerNode(theme: self.theme)
        self.displayNode.view.addSubview(self.splashView)
        self.displayNode.view.addSubview(self.startButton.view)
        self.displayNodeDidLoad()
    }

    func animateIn() {
        self.splashView.animateIn()
    }

    var buttonFrame: CGRect {
        return self.startButton.frame
    }

    var buttonTitle: String {
        return self.startButton.title ?? ""
    }

    // Returning nil skips the morph transition into phone entry (safe, handled by the caller).
    var animationSnapshot: UIView? {
        return nil
    }

    var textSnaphot: UIView? {
        return nil
    }

    public override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        if !self.didAppearOnce {
            self.didAppearOnce = true
            self.splashView.animateIn()
        }
    }

    public override func containerLayoutUpdated(_ layout: ContainerViewLayout, transition: ContainedViewLayoutTransition) {
        super.containerLayoutUpdated(layout, transition: transition)

        self.validLayout = layout
        self.controllerNode.containerLayoutUpdated(layout, navigationBarHeight: 0.0, transition: transition)

        let size = layout.size
        self.splashView.frame = CGRect(origin: CGPoint(), size: size)

        let sideInset: CGFloat = 24.0
        let buttonWidth = size.width - sideInset * 2.0
        let buttonHeight = self.startButton.updateLayout(width: buttonWidth, transition: .immediate)
        let bottomInset = layout.intrinsicInsets.bottom + 24.0
        self.startButton.frame = CGRect(x: sideInset, y: size.height - bottomInset - buttonHeight, width: buttonWidth, height: buttonHeight)
    }

    private func activateLocalization(_ code: String) {
        let currentCode = self.accountManager.transaction { transaction -> String in
            if let current = transaction.getSharedData(SharedDataKeys.localizationSettings)?.get(LocalizationSettings.self) {
                return current.primaryComponent.languageCode
            } else {
                return "en"
            }
        }
        let suggestedCode = self.suggestedLocalization.get()
        |> map { localization -> String? in
            return localization?.availableLocalizations.first?.languageCode
        }

        let _ = (combineLatest(currentCode, suggestedCode)
        |> take(1)
        |> deliverOnMainQueue).start(next: { [weak self] currentCode, suggestedCode in
            guard let strongSelf = self else {
                return
            }

            if let suggestedCode = suggestedCode {
                _ = FlowgramEngineUnauthorized(account: strongSelf.account).localization.markSuggestedLocalizationAsSeenInteractively(languageCode: suggestedCode).start()
            }

            if currentCode == code {
                strongSelf.pressNext(strings: nil)
                return
            }

            strongSelf.startButton.alpha = 0.6
            let accountManager = strongSelf.accountManager

            strongSelf.activateLocalizationDisposable.set(FlowgramEngineUnauthorized(account: strongSelf.account).localization.downloadAndApplyLocalization(accountManager: accountManager, languageCode: code).start(completed: {
                let _ = (accountManager.transaction { transaction -> PresentationStrings? in
                    let localizationSettings: LocalizationSettings?
                    if let current = transaction.getSharedData(SharedDataKeys.localizationSettings)?.get(LocalizationSettings.self) {
                        localizationSettings = current
                    } else {
                        localizationSettings = nil
                    }
                    let stringsValue: PresentationStrings
                    if let localizationSettings = localizationSettings {
                        stringsValue = PresentationStrings(primaryComponent: PresentationStrings.Component(languageCode: localizationSettings.primaryComponent.languageCode, localizedName: localizationSettings.primaryComponent.localizedName, pluralizationRulesCode: localizationSettings.primaryComponent.customPluralizationCode, dict: dictFromLocalization(localizationSettings.primaryComponent.localization)), secondaryComponent: localizationSettings.secondaryComponent.flatMap({ PresentationStrings.Component(languageCode: $0.languageCode, localizedName: $0.localizedName, pluralizationRulesCode: $0.customPluralizationCode, dict: dictFromLocalization($0.localization)) }), groupingSeparator: "")
                    } else {
                        stringsValue = defaultPresentationStrings
                    }
                    return stringsValue
                }
                |> deliverOnMainQueue).start(next: { strings in
                    self?.startButton.alpha = 1.0
                    self?.pressNext(strings: strings)
                })
            }))
        })
    }

    private func pressNext(strings: PresentationStrings?) {
        if let navigationController = self.navigationController, navigationController.viewControllers.last === self {
            self.nextPressed?(strings)
        }
    }
}
