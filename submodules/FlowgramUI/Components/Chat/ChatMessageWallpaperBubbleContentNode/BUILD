load("@build_bazel_rules_swift//swift:swift.bzl", "swift_library")

swift_library(
    name = "ChatMessageWallpaperBubbleContentNode",
    module_name = "ChatMessageWallpaperBubbleContentNode",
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
        "//submodules/FlowgramStringFormatting",
        "//submodules/WallpaperBackgroundNode",
        "//submodules/PhotoResources",
        "//submodules/WallpaperResources",
        "//submodules/Markdown",
        "//submodules/RadialStatusNode",
        "//submodules/ComponentFlow",
        "//submodules/PresentationDataUtils",
        "//submodules/FlowgramUI/Components/AudioTranscriptionPendingIndicatorComponent",
        "//submodules/FlowgramUI/Components/Chat/ChatMessageBubbleContentNode",
        "//submodules/FlowgramUI/Components/Chat/ChatMessageItemCommon",
        "//submodules/FlowgramUI/Components/WallpaperPreviewMedia",
        "//submodules/FlowgramUI/Components/ChatControllerInteraction",
    ],
    visibility = [
        "//visibility:public",
    ],
)
