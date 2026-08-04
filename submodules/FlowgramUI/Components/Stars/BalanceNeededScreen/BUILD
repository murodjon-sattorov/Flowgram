load("@build_bazel_rules_swift//swift:swift.bzl", "swift_library")

swift_library(
    name = "BalanceNeededScreen",
    module_name = "BalanceNeededScreen",
    srcs = glob([
        "Sources/**/*.swift",
    ]),
    copts = [
        "-warnings-as-errors",
    ],
    deps = [
        "//submodules/Display",
        "//submodules/ComponentFlow",
        "//submodules/FlowgramPresentationData",
        "//submodules/SSignalKit/SwiftSignalKit",
        "//submodules/AccountContext",
        "//submodules/Components/MultilineTextComponent",
        "//submodules/Components/BalancedTextComponent",
        "//submodules/Components/BundleIconComponent",
        "//submodules/Components/ViewControllerComponent",
        "//submodules/Components/SheetComponent",
        "//submodules/FlowgramUI/Components/ButtonComponent",
        "//submodules/FlowgramUI/Components/LottieComponent",
        "//submodules/FlowgramCore",
        "//submodules/FlowgramUI/Components/GlassBarButtonComponent",
        
    ],
    visibility = [
        "//visibility:public",
    ],
)
