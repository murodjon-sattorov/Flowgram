load("@build_bazel_rules_swift//swift:swift.bzl", "swift_library")

swift_library(
    name = "StarsTransferScreen",
    module_name = "StarsTransferScreen",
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
        "//submodules/ComponentFlow",
        "//submodules/Components/ViewControllerComponent",
        "//submodules/Components/ComponentDisplayAdapters",
        "//submodules/Components/MultilineTextComponent",
        "//submodules/Components/BalancedTextComponent",
        "//submodules/Components/BundleIconComponent",
        "//submodules/FlowgramPresentationData",
        "//submodules/AccountContext",
        "//submodules/AppBundle",
        "//submodules/ItemListUI",
        "//submodules/FlowgramStringFormatting",
        "//submodules/PresentationDataUtils",
        "//submodules/Components/SheetComponent",
        "//submodules/UndoUI",
        "//submodules/FlowgramUI/Components/ButtonComponent",
        "//submodules/FlowgramUI/Components/PlainButtonComponent",
        "//submodules/FlowgramUI/Components/GlassBarButtonComponent",
        "//submodules/FlowgramUI/Components/ListSectionComponent",
        "//submodules/FlowgramUI/Components/ListActionItemComponent",
        "//submodules/FlowgramUI/Components/Stars/StarsImageComponent",
        "//submodules/FlowgramUI/Components/PremiumPeerShortcutComponent",
        "//submodules/FlowgramUI/Components/Stars/StarsBalanceOverlayComponent",
        "//submodules/ConfettiEffect",
    ],
    visibility = [
        "//visibility:public",
    ],
)
