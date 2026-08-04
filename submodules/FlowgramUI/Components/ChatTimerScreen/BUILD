load("@build_bazel_rules_swift//swift:swift.bzl", "swift_library")

swift_library(
    name = "ChatTimerScreen",
    module_name = "ChatTimerScreen",
    srcs = glob([
        "Sources/**/*.swift",
    ]),
    copts = [
        "-warnings-as-errors",
    ],
    deps = [
        "//submodules/SSignalKit/SwiftSignalKit:SwiftSignalKit",
        "//submodules/Display:Display",
        "//submodules/FlowgramCore:FlowgramCore",
        "//submodules/AccountContext:AccountContext",
        "//submodules/FlowgramPresentationData:FlowgramPresentationData",
        "//submodules/PresentationDataUtils:PresentationDataUtils",
        "//submodules/FlowgramStringFormatting:FlowgramStringFormatting",
        "//submodules/ComponentFlow",
        "//submodules/Components/ViewControllerComponent",
        "//submodules/Components/SheetComponent",
        "//submodules/FlowgramUI/Components/ButtonComponent",
        "//submodules/Components/BundleIconComponent",
        "//submodules/FlowgramUI/Components/GlassBarButtonComponent",
    ],
    visibility = [
        "//visibility:public",
    ],
)
