load("@build_bazel_rules_swift//swift:swift.bzl", "swift_library")

swift_library(
    name = "ProfileLevelInfoScreen",
    module_name = "ProfileLevelInfoScreen",
    srcs = glob([
        "Sources/**/*.swift",
    ]),
    copts = [
        "-warnings-as-errors",
    ],
    deps = [
        "//submodules/Display",
        "//submodules/FlowgramPresentationData",
        "//submodules/PresentationDataUtils",
        "//submodules/ComponentFlow",
        "//submodules/Components/ViewControllerComponent",
        "//submodules/Components/ComponentDisplayAdapters",
        "//submodules/AppBundle",
        "//submodules/Markdown",
        "//submodules/AccountContext",
        "//submodules/FlowgramCore",
        "//submodules/Components/MultilineTextComponent",
        "//submodules/Components/BalancedTextComponent",
        "//submodules/FlowgramUI/Components/ButtonComponent",
        "//submodules/Components/BundleIconComponent",
        "//submodules/FlowgramUI/Components/PlainButtonComponent",
        "//submodules/PremiumUI",
        "//submodules/FlowgramUI/Components/LottieComponent",
        "//submodules/FlowgramUI/Components/Utils/RoundedRectWithTailPath",
        "//submodules/Components/HierarchyTrackingLayer",
        "//submodules/FlowgramUI/Components/AnimatedTextComponent",
        "//submodules/FlowgramUI/Components/PeerInfo/ProfileLevelRatingBarComponent",
        "//submodules/Components/ResizableSheetComponent",
        "//submodules/FlowgramUI/Components/GlassBarButtonComponent",
    ],
    visibility = [
        "//visibility:public",
    ],
)
