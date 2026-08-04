load("@build_bazel_rules_swift//swift:swift.bzl", "swift_library")

swift_library(
    name = "ChatMessageReactionsFooterContentNode",
    module_name = "ChatMessageReactionsFooterContentNode",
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
        "//submodules/FlowgramPresentationData",
        "//submodules/RadialStatusNode",
        "//submodules/AnimatedCountLabelNode",
        "//submodules/AnimatedAvatarSetNode",
        "//submodules/Components/ReactionButtonListComponent",
        "//submodules/AccountContext",
        "//submodules/WallpaperBackgroundNode",
        "//submodules/FlowgramUI/Components/ChatControllerInteraction",
        "//submodules/FlowgramUI/Components/Chat/ChatMessageBubbleContentNode",
        "//submodules/FlowgramUI/Components/Chat/ChatMessageItemCommon",
    ],
    visibility = [
        "//visibility:public",
    ],
)
