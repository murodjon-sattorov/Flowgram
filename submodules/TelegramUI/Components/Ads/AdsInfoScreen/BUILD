load("@build_bazel_rules_swift//swift:swift.bzl", "swift_library")

swift_library(
    name = "AdsInfoScreen",
    module_name = "AdsInfoScreen",
    srcs = glob([
        "Sources/**/*.swift",
    ]),
    copts = [
        "-warnings-as-errors",
    ],
    deps = [
        "//submodules/Display",
        "//submodules/FlowgramCore",
        "//submodules/SSignalKit/SwiftSignalKit",
        "//submodules/ComponentFlow",
        "//submodules/Components/ViewControllerComponent",
        "//submodules/Components/ResizableSheetComponent",
        "//submodules/Components/MultilineTextComponent",
        "//submodules/Components/BalancedTextComponent",
        "//submodules/Components/BundleIconComponent",
        "//submodules/FlowgramPresentationData",
        "//submodules/AccountContext",
        "//submodules/AppBundle",
        "//submodules/FlowgramStringFormatting",
        "//submodules/PresentationDataUtils",
        "//submodules/ContextUI",
        "//submodules/UndoUI",
        "//submodules/FlowgramUI/Components/ButtonComponent",
        "//submodules/FlowgramUI/Components/GlassBarButtonComponent",
        "//submodules/FlowgramUI/Components/Ads/AdsReportScreen",
        "//submodules/FlowgramUI/Components/LottieComponent",
    ],
    visibility = [
        "//visibility:public",
    ],
)
