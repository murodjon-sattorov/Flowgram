load("@build_bazel_rules_swift//swift:swift.bzl", "swift_library")

swift_library(
    name = "ChatListHeaderComponent",
    module_name = "ChatListHeaderComponent",
    srcs = glob([
        "Sources/**/*.swift",
    ]),
    copts = [
        "-warnings-as-errors",
    ],
    deps = [
        "//submodules/SSignalKit/SwiftSignalKit",
        "//submodules/Display",
        "//submodules/ComponentFlow",
        "//submodules/FlowgramPresentationData",
        "//submodules/FlowgramUI/Components/ChatListTitleView",
        "//submodules/AccountContext",
        "//submodules/FlowgramCore",
        "//submodules/AppBundle",
        "//submodules/AsyncDisplayKit",
        "//submodules/AnimationUI",
        "//submodules/FlowgramUI/Components/Stories/StoryPeerListComponent",
        "//submodules/Components/ComponentDisplayAdapters",
        "//submodules/SearchUI",
        "//submodules/FlowgramUI/Components/MoreHeaderButton",
        "//submodules/FlowgramUI/Components/EdgeEffect",
        "//submodules/FlowgramUI/Components/GlassBackgroundComponent",
    ],
    visibility = [
        "//visibility:public",
    ],
)
