load("@build_bazel_rules_swift//swift:swift.bzl", "swift_library")

swift_library(
    name = "QuickReplyNameAlertController",
    module_name = "QuickReplyNameAlertController",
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
        "//submodules/Components/MultilineTextComponent",
        "//submodules/Components/BalancedTextComponent",
        "//submodules/FlowgramUI/Components/EmojiStatusComponent",
        "//submodules/FlowgramUI/Components/AlertComponent",
        "//submodules/FlowgramUI/Components/AlertComponent/AlertInputFieldComponent",
    ],
    visibility = [
        "//visibility:public",
    ],
)
