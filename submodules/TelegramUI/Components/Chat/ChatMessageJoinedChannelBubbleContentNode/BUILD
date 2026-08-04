load("@build_bazel_rules_swift//swift:swift.bzl", "swift_library")

swift_library(
    name = "ChatMessageJoinedChannelBubbleContentNode",
    module_name = "ChatMessageJoinedChannelBubbleContentNode",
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
        "//submodules/AccountContext",
        "//submodules/ComponentFlow",
        "//submodules/FlowgramPresentationData",
        "//submodules/FlowgramUIPreferences",
        "//submodules/TextFormat",
        "//submodules/LocalizedPeerData",
        "//submodules/UrlEscaping",
        "//submodules/FlowgramStringFormatting",
        "//submodules/WallpaperBackgroundNode",
        "//submodules/FlowgramUI/Components/ChatControllerInteraction",
        "//submodules/ShimmerEffect",
        "//submodules/Markdown",
        "//submodules/AvatarNode",
        "//submodules/FlowgramUI/Components/Chat/ChatMessageBubbleContentNode",
        "//submodules/FlowgramUI/Components/Chat/ChatMessagePollBubbleContentNode",
        "//submodules/FlowgramUI/Components/Chat/ChatMessageItemCommon",
        "//submodules/FlowgramUI/Components/Utils/RoundedRectWithTailPath",
        "//submodules/Components/MultilineTextComponent",
        "//submodules/Components/BundleIconComponent",
        "//submodules/ChatMessageBackground",
        "//submodules/ContextUI",
        "//submodules/UndoUI",
        "//submodules/FlowgramUI/Components/Chat/MergedAvatarsNode",
    ],
    visibility = [
        "//visibility:public",
    ],
)
