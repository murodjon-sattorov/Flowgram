load("@build_bazel_rules_swift//swift:swift.bzl", "swift_library")

swift_library(
    name = "ChatMessageRestrictedBubbleContentNode",
    module_name = "ChatMessageRestrictedBubbleContentNode",
    srcs = glob([
        "Sources/**/*.swift",
    ]),
    copts = [
        "-warnings-as-errors",
    ],
    deps = [
        "//submodules/Display",
        "//submodules/AsyncDisplayKit",
        "//submodules/SSignalKit/SwiftSignalKit",
        "//submodules/FlowgramCore",
        "//submodules/FlowgramPresentationData",
        "//submodules/TextFormat",
        "//submodules/FlowgramUI/Components/Chat/ChatMessageDateAndStatusNode",
        "//submodules/FlowgramUI/Components/Chat/ChatMessageBubbleContentNode",
        "//submodules/FlowgramUI/Components/Chat/ChatMessageItemCommon",
    ],
    visibility = [
        "//visibility:public",
    ],
)

