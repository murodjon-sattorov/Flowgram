load("@build_bazel_rules_swift//swift:swift.bzl", "swift_library")

swift_library(
    name = "ChatMessageBubbleContentNode",
    module_name = "ChatMessageBubbleContentNode",
    srcs = glob([
        "Sources/**/*.swift",
    ]),
    copts = [
        "-warnings-as-errors",
    ],
    deps = [
        "//submodules/AsyncDisplayKit",
        "//submodules/SSignalKit/SwiftSignalKit",
        "//submodules/Display",
        "//submodules/FlowgramCore",
        "//submodules/FlowgramUIPreferences",
        "//submodules/FlowgramPresentationData",
        "//submodules/AccountContext",
        "//submodules/ChatMessageBackground",
        "//submodules/FlowgramUI/Components/ChatControllerInteraction",
        "//submodules/FlowgramUI/Components/Chat/ChatHistoryEntry",
        "//submodules/FlowgramUI/Components/Chat/ChatMessageItem",
        "//submodules/FlowgramUI/Components/Chat/ChatMessageItemCommon",
    ],
    visibility = [
        "//visibility:public",
    ],
)
