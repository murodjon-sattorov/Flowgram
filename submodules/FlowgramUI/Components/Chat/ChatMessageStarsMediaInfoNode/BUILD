load("@build_bazel_rules_swift//swift:swift.bzl", "swift_library")

swift_library(
    name = "ChatMessageStarsMediaInfoNode",
    module_name = "ChatMessageStarsMediaInfoNode",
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
        "//submodules/FlowgramUI/Components/TextNodeWithEntities",
        "//submodules/ComponentFlow",
        "//submodules/WallpaperBackgroundNode",
        "//submodules/FlowgramUI/Components/ChatControllerInteraction",
    ],
    visibility = [
        "//visibility:public",
    ],
)
