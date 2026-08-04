load("@build_bazel_rules_swift//swift:swift.bzl", "swift_library")

swift_library(
    name = "CreateExternalMediaStreamScreen",
    module_name = "CreateExternalMediaStreamScreen",
    srcs = glob([
		"Sources/**/*.swift",
    ]),
    copts = [
        "-warnings-as-errors",
    ],
    deps = [
        "//submodules/SSignalKit/SwiftSignalKit",
        "//submodules/AsyncDisplayKit",
        "//submodules/Display",
        "//submodules/FlowgramCore",
        "//submodules/FlowgramPresentationData",
        "//submodules/AccountContext",
        "//submodules/PresentationDataUtils",
        "//submodules/ComponentFlow",
        "//submodules/Components/ViewControllerComponent",
        "//submodules/Components/MultilineTextComponent",
        "//submodules/Components/BundleIconComponent",
        "//submodules/Components/AnimatedStickerComponent",
        "//submodules/Components/ActivityIndicatorComponent",
        "//submodules/FlowgramUI/Components/ButtonComponent",
        "//submodules/FlowgramUI/Components/GlassBarButtonComponent",
        "//submodules/FlowgramUI/Components/ListSectionComponent",
        "//submodules/FlowgramUI/Components/ListActionItemComponent",
        "//submodules/FlowgramUI/Components/PlainButtonComponent",
    ],
    visibility = [
        "//visibility:public",
    ],
)
