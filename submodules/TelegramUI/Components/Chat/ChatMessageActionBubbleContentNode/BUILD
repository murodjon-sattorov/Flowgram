load("@build_bazel_rules_swift//swift:swift.bzl", "swift_library")

swift_library(
    name = "ChatMessageActionBubbleContentNode",
    module_name = "ChatMessageActionBubbleContentNode",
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
        "//submodules/FlowgramPresentationData",
        "//submodules/FlowgramUIPreferences",
        "//submodules/TextFormat",
        "//submodules/LocalizedPeerData",
        "//submodules/UrlEscaping",
        "//submodules/PhotoResources",
        "//submodules/FlowgramStringFormatting",
        "//submodules/MediaPlayer:UniversalMediaPlayer",
        "//submodules/FlowgramUniversalVideoContent",
        "//submodules/GalleryUI",
        "//submodules/WallpaperBackgroundNode",
        "//submodules/InvisibleInkDustNode",
        "//submodules/FlowgramUI/Components/TextNodeWithEntities",
        "//submodules/FlowgramUI/Components/Chat/ChatMessageBubbleContentNode",
        "//submodules/FlowgramUI/Components/Chat/ChatMessageItemCommon",
        "//submodules/Markdown",
        "//submodules/ComponentFlow",
        "//submodules/ReactionSelectionNode",
        "//submodules/Components/MultilineTextComponent",
    ],
    visibility = [
        "//visibility:public",
    ],
)
