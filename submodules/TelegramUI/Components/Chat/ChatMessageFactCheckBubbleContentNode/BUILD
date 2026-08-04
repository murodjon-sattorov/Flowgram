load("@build_bazel_rules_swift//swift:swift.bzl", "swift_library")

swift_library(
    name = "ChatMessageFactCheckBubbleContentNode",
    module_name = "ChatMessageFactCheckBubbleContentNode",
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
        "//submodules/FlowgramStringFormatting",
        "//submodules/TextFormat",
        "//submodules/Geocoding",
        "//submodules/UrlEscaping",
        "//submodules/FlowgramUI/Components/Chat/ChatMessageDateAndStatusNode",
        "//submodules/FlowgramUI/Components/Chat/ChatMessageBubbleContentNode",
        "//submodules/FlowgramUI/Components/Chat/ChatMessageItemCommon",
        "//submodules/FlowgramUI/Components/Chat/MessageInlineBlockBackgroundView",
        "//submodules/TextSelectionNode",
    ],
    visibility = [
        "//visibility:public",
    ],
)

