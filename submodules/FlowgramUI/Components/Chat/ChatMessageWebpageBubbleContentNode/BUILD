load("@build_bazel_rules_swift//swift:swift.bzl", "swift_library")

swift_library(
    name = "ChatMessageWebpageBubbleContentNode",
    module_name = "ChatMessageWebpageBubbleContentNode",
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
        "//submodules/FlowgramUIPreferences",
        "//submodules/TextFormat",
        "//submodules/AccountContext",
        "//submodules/WebsiteType",
        "//submodules/InstantPageUI",
        "//submodules/UrlHandling",
        "//submodules/GalleryData",
        "//submodules/FlowgramPresentationData",
        "//submodules/FlowgramUI/Components/Chat/ChatMessageBubbleContentNode",
        "//submodules/FlowgramUI/Components/Chat/ChatMessageItemCommon",
        "//submodules/FlowgramUI/Components/WallpaperPreviewMedia",
        "//submodules/FlowgramUI/Components/Chat/ChatMessageInteractiveMediaNode",
        "//submodules/FlowgramUI/Components/Chat/ChatMessageAttachedContentNode",
        "//submodules/FlowgramUI/Components/Chat/ChatHistoryEntry",
        "//submodules/FlowgramUI/Components/ChatControllerInteraction",
    ],
    visibility = [
        "//visibility:public",
    ],
)
