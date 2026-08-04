load("@build_bazel_rules_swift//swift:swift.bzl", "swift_library")

swift_library(
    name = "PremiumAlertController",
    module_name = "PremiumAlertController",
    srcs = glob([
        "Sources/**/*.swift",
    ]),
    copts = [
        "-warnings-as-errors",
    ],
    deps = [
        "//submodules/SSignalKit/SwiftSignalKit:SwiftSignalKit",
        "//submodules/AsyncDisplayKit:AsyncDisplayKit",
        "//submodules/Display:Display",
        "//submodules/FlowgramCore:FlowgramCore",
        "//submodules/AccountContext:AccountContext",
        "//submodules/FlowgramPresentationData:FlowgramPresentationData",
        "//submodules/ComponentFlow",
        "//submodules/FlowgramUI/Components/AlertComponent",
        "//submodules/FlowgramUI/Components/Premium/PremiumStarComponent",
    ],
    visibility = [
        "//visibility:public",
    ],
)
