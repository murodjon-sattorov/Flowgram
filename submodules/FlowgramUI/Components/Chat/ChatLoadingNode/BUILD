load("@build_bazel_rules_swift//swift:swift.bzl", "swift_library")

swift_library(
    name = "ChatLoadingNode",
    module_name = "ChatLoadingNode",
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
        "//submodules/FlowgramPresentationData",
        "//submodules/ActivityIndicator",
        "//submodules/WallpaperBackgroundNode",
        "//submodules/ShimmerEffect",
        "//submodules/ChatPresentationInterfaceState",
        "//submodules/AccountContext",
        "//submodules/FlowgramUI/Components/Chat/ChatMessageItem",
        "//submodules/FlowgramUI/Components/Chat/ChatMessageItemView",
        "//submodules/FlowgramUI/Components/Chat/ChatMessageStickerItemNode",
        "//submodules/FlowgramUI/Components/Chat/ChatMessageInstantVideoItemNode",
        "//submodules/FlowgramUI/Components/Chat/ChatMessageAnimatedStickerItemNode",
        "//submodules/FlowgramUI/Components/Chat/ChatMessageBubbleItemNode",
        "//submodules/FlowgramUI/Components/Chat/ChatMessageItemImpl",
    ],
    visibility = [
        "//visibility:public",
    ],
)
