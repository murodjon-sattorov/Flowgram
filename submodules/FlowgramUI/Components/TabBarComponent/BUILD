load("@build_bazel_rules_swift//swift:swift.bzl", "swift_library")

swift_library(
    name = "TabBarComponent",
    module_name = "TabBarComponent",
    srcs = glob([
        "Sources/**/*.swift",
    ]),
    copts = [
        "-warnings-as-errors",
    ],
    deps = [
        "//submodules/Display",
        "//submodules/FlowgramPresentationData",
        "//submodules/ComponentFlow",
        "//submodules/Components/ComponentDisplayAdapters",
        "//submodules/Components/MultilineTextComponent",
        "//submodules/FlowgramUI/Components/GlassBackgroundComponent",
        "//submodules/FlowgramUI/Components/LottieComponent",
        "//submodules/Components/BundleIconComponent",
        "//submodules/FlowgramUI/Components/TextBadgeComponent",
        "//submodules/UIKitRuntimeUtils",
        "//submodules/FlowgramUI/Components/LiquidLens",
        "//submodules/AppBundle",
        "//submodules/SearchBarNode",
        "//submodules/FlowgramUI/Components/TabSelectionRecognizer",
    ],
    visibility = [
        "//visibility:public",
    ],
)
