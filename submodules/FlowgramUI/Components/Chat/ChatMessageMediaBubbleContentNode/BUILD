load("@build_bazel_rules_swift//swift:swift.bzl", "swift_library")

swift_library(
    name = "ChatMessageMediaBubbleContentNode",
    module_name = "ChatMessageMediaBubbleContentNode",
    srcs = glob([
        "Sources/**/*.swift",
    ]),
    copts = [
        "-warnings-as-errors",
    ],
    deps = [
        "//submodules/AsyncDisplayKit",
        "//submodules/Display",
        "//submodules/SSignalKit/SwiftSignalKit",
        "//submodules/FlowgramCore",
        "//submodules/FlowgramUIPreferences",
        "//submodules/FlowgramPresentationData",
        "//submodules/AccountContext",
        "//submodules/GridMessageSelectionNode",
        "//submodules/FlowgramUI/Components/ChatControllerInteraction",
        "//submodules/FlowgramUI/Components/Chat/ChatMessageDateAndStatusNode",
        "//submodules/FlowgramUI/Components/Chat/ChatMessageBubbleContentNode",
        "//submodules/FlowgramUI/Components/Chat/ChatMessageItemCommon",
        "//submodules/FlowgramUI/Components/Chat/ChatMessageInteractiveMediaNode",
        "//submodules/FlowgramUniversalVideoContent",
    ],
    visibility = [
        "//visibility:public",
    ],
)
