load("@build_bazel_rules_swift//swift:swift.bzl", "swift_library")

swift_library(
    name = "ChatMessageCallBubbleContentNode",
    module_name = "ChatMessageCallBubbleContentNode",
    srcs = glob([
        "Sources/**/*.swift",
    ]),
    copts = [
        "-warnings-as-errors",
    ],
    deps = [
        "//submodules/SSignalKit/SwiftSignalKit",
        "//submodules/AsyncDisplayKit",
        "//submodules/Display",
        "//submodules/FlowgramCore",
        "//submodules/FlowgramPresentationData",
        "//submodules/AppBundle",
        "//submodules/FlowgramUI/Components/Chat/ChatMessageBubbleContentNode",
        "//submodules/FlowgramUI/Components/Chat/ChatMessageItemCommon",
        "//submodules/FlowgramUI/Components/Chat/ChatMessageDateAndStatusNode",
        "//submodules/AnimatedAvatarSetNode",
        "//submodules/AvatarNode",
    ],
    visibility = [
        "//visibility:public",
    ],
)
