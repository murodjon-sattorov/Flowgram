load("@build_bazel_rules_swift//swift:swift.bzl", "swift_library")

swift_library(
    name = "ChatbotSetupScreen",
    module_name = "ChatbotSetupScreen",
    srcs = glob([
        "Sources/**/*.swift",
    ]),
    copts = [
        "-warnings-as-errors",
    ],
    deps = [
        "//submodules/AsyncDisplayKit",
        "//submodules/Display",
        "//submodules/FlowgramCore",
        "//submodules/SSignalKit/SwiftSignalKit",
        "//submodules/FlowgramPresentationData",
        "//submodules/AccountContext",
        "//submodules/PresentationDataUtils",
        "//submodules/Markdown",
        "//submodules/ComponentFlow",
        "//submodules/Components/ViewControllerComponent",
        "//submodules/Components/BundleIconComponent",
        "//submodules/Components/MultilineTextComponent",
        "//submodules/Components/BalancedTextComponent",
        "//submodules/FlowgramUI/Components/AnimatedTextComponent",
        "//submodules/FlowgramUI/Components/ButtonComponent",
        "//submodules/FlowgramUI/Components/BackButtonComponent",
        "//submodules/FlowgramUI/Components/ListSectionComponent",
        "//submodules/FlowgramUI/Components/ListActionItemComponent",
        "//submodules/FlowgramUI/Components/ListTextFieldItemComponent",
        "//submodules/FlowgramUI/Components/LottieComponent",
        "//submodules/AvatarNode",
        "//submodules/FlowgramUI/Components/PlainButtonComponent",
        "//submodules/FlowgramUI/Components/Stories/PeerListItemComponent",
        "//submodules/FlowgramUI/Components/AlertComponent",
        "//submodules/ShimmerEffect",
        "//submodules/UndoUI",
    ],
    visibility = [
        "//visibility:public",
    ],
)
