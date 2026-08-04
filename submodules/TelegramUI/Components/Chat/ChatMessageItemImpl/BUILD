load("@build_bazel_rules_swift//swift:swift.bzl", "swift_library")

swift_library(
    name = "ChatMessageItemImpl",
    module_name = "ChatMessageItemImpl",
    srcs = glob([
        "Sources/**/*.swift",
    ]),
    copts = [
        "-warnings-as-errors",
    ],
    deps = [
        "//submodules/Postbox",
        "//submodules/AsyncDisplayKit",
        "//submodules/Display",
        "//submodules/SSignalKit/SwiftSignalKit",
        "//submodules/FlowgramCore",
        "//submodules/FlowgramPresentationData",
        "//submodules/FlowgramUIPreferences",
        "//submodules/AccountContext",
        "//submodules/Emoji",
        "//submodules/PersistentStringHash",
        "//submodules/FlowgramUI/Components/ChatControllerInteraction",
        "//submodules/FlowgramUI/Components/Chat/ChatHistoryEntry",
        "//submodules/FlowgramUI/Components/Chat/ChatMessageItem",
        "//submodules/FlowgramUI/Components/Chat/ChatMessageItemCommon",
        "//submodules/FlowgramUI/Components/Chat/ChatMessageItemView",
        "//submodules/FlowgramUI/Components/Chat/ChatMessageStickerItemNode",
        "//submodules/FlowgramUI/Components/Chat/ChatMessageAnimatedStickerItemNode",
        "//submodules/FlowgramUI/Components/Chat/ChatMessageBubbleItemNode",
        "//submodules/AvatarNode",
        "//submodules/FlowgramUniversalVideoContent",
        "//submodules/MediaPlayer:UniversalMediaPlayer",
        "//submodules/GalleryUI",
        "//submodules/Components/HierarchyTrackingLayer",
        "//submodules/WallpaperBackgroundNode",
        "//submodules/AvatarVideoNode",
        "//submodules/ComponentFlow",
        "//submodules/FlowgramUI/Components/EmojiStatusComponent",
    ],
    visibility = [
        "//visibility:public",
    ],
)
