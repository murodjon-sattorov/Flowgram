load("@build_bazel_rules_swift//swift:swift.bzl", "swift_library")

swift_library(
    name = "PeerAllowedReactionsScreen",
    module_name = "PeerAllowedReactionsScreen",
    srcs = glob([
        "Sources/**/*.swift",
    ]),
    copts = [
        "-warnings-as-errors",
    ],
    deps = [
        "//submodules/Display:Display",
        "//submodules/FlowgramPresentationData:FlowgramPresentationData",
        "//submodules/ComponentFlow",
        "//submodules/Components/ComponentDisplayAdapters",
        "//submodules/AppBundle",
        "//submodules/Components/ViewControllerComponent",
        "//submodules/SSignalKit/SwiftSignalKit",
        "//submodules/FlowgramCore",
        "//submodules/AccountContext",
        "//submodules/FlowgramUI/Components/EntityKeyboard",
        "//submodules/FlowgramUI/Components/SwitchComponent",
        "//submodules/Components/MultilineTextComponent",
        "//submodules/Markdown",
        "//submodules/FlowgramUI/Components/ButtonComponent",
        "//submodules/FlowgramUI/Components/AnimatedTextComponent",
        "//submodules/FlowgramUI/Components/PremiumLockButtonSubtitleComponent",
        "//submodules/Components/BundleIconComponent",
        "//submodules/Components/PagerComponent",
        "//submodules/PremiumUI",
        "//submodules/UndoUI",
        "//submodules/TextFormat",
        "//submodules/Components/HierarchyTrackingLayer",
        "//submodules/FlowgramUI/Components/ListSectionComponent",
        "//submodules/FlowgramUI/Components/ListItemSliderSelectorComponent",
        "//submodules/FlowgramUI/Components/ListSwitchItemComponent",
    ],
    visibility = [
        "//visibility:public",
    ],
)
