load("@build_bazel_rules_swift//swift:swift.bzl", "swift_library")

swift_library(
    name = "ChatMessageThreadInfoNode",
    module_name = "ChatMessageThreadInfoNode",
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
        "//submodules/SSignalKit/SwiftSignalKit",
        "//submodules/FlowgramPresentationData",
        "//submodules/AccountContext",
        "//submodules/LocalizedPeerData",
        "//submodules/PhotoResources",
        "//submodules/FlowgramStringFormatting",
        "//submodules/TextFormat",
        "//submodules/InvisibleInkDustNode",
        "//submodules/FlowgramUI/Components/TextNodeWithEntities",
        "//submodules/FlowgramUI/Components/AnimationCache",
        "//submodules/FlowgramUI/Components/MultiAnimationRenderer",
        "//submodules/ComponentFlow",
        "//submodules/FlowgramUI/Components/EmojiStatusComponent",
        "//submodules/WallpaperBackgroundNode",
        "//submodules/FlowgramUI/Components/ChatControllerInteraction",
        "//submodules/AvatarNode",
    ],
    visibility = [
        "//visibility:public",
    ],
)
