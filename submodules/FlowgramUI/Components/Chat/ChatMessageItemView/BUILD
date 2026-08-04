load("@build_bazel_rules_swift//swift:swift.bzl", "swift_library")

swift_library(
    name = "ChatMessageItemView",
    module_name = "ChatMessageItemView",
    srcs = glob([
        "Sources/**/*.swift",
    ]),
    copts = [
        "-warnings-as-errors",
    ],
    deps = [
        "//submodules/AsyncDisplayKit",
        "//submodules/Display",
        "//submodules/FlowgramCore",
        "//submodules/AccountContext",
        "//submodules/LocalizedPeerData",
        "//submodules/ContextUI",
        "//submodules/ChatListUI",
        "//submodules/FlowgramPresentationData",
        "//submodules/SSignalKit/SwiftSignalKit",
        "//submodules/FlowgramUI/Components/ChatControllerInteraction",
        "//submodules/FlowgramUI/Components/Chat/ChatMessageItemCommon",
        "//submodules/TextFormat",
        "//submodules/FlowgramUI/Components/Chat/ChatMessageItem",
        "//submodules/FlowgramUI/Components/Chat/ChatMessageTransitionNode",
        "//submodules/FlowgramAnimatedStickerNode",
    ],
    visibility = [
        "//visibility:public",
    ],
)
