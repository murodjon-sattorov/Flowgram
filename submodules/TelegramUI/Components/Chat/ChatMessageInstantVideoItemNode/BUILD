load("@build_bazel_rules_swift//swift:swift.bzl", "swift_library")

swift_library(
    name = "ChatMessageInstantVideoItemNode",
    module_name = "ChatMessageInstantVideoItemNode",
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
        "//submodules/FlowgramPresentationData",
        "//submodules/FlowgramUIPreferences",
        "//submodules/TextFormat",
        "//submodules/AccountContext",
        "//submodules/LocalizedPeerData",
        "//submodules/ContextUI",
        "//submodules/Markdown",
        "//submodules/FlowgramUI/Components/ChatControllerInteraction",
        "//submodules/FlowgramUI/Components/Chat/ChatMessageForwardInfoNode",
        "//submodules/FlowgramUI/Components/Chat/ChatMessageDateAndStatusNode",
        "//submodules/FlowgramUI/Components/Chat/ChatMessageItemCommon",
        "//submodules/FlowgramUI/Components/Chat/ChatMessageBubbleContentNode",
        "//submodules/FlowgramUI/Components/Chat/ChatMessageReplyInfoNode",
        "//submodules/FlowgramUI/Components/Chat/ChatMessageInteractiveInstantVideoNode",
        "//submodules/FlowgramUI/Components/Chat/ChatMessageItem",
        "//submodules/FlowgramUI/Components/Chat/ChatMessageItemView",
        "//submodules/FlowgramUI/Components/Chat/ChatMessageSwipeToReplyNode",
        "//submodules/FlowgramUI/Components/Chat/ChatMessageSelectionNode",
        "//submodules/FlowgramUI/Components/Chat/ChatMessageDeliveryFailedNode",
        "//submodules/FlowgramUI/Components/Chat/ChatMessageShareButton",
        "//submodules/FlowgramUI/Components/Chat/ChatMessageActionButtonsNode",
        "//submodules/FlowgramUI/Components/Chat/ChatSwipeToReplyRecognizer",
        "//submodules/FlowgramUI/Components/Chat/ChatMessageReactionsFooterContentNode",
    ],
    visibility = [
        "//visibility:public",
    ],
)
