load("@build_bazel_rules_swift//swift:swift.bzl", "swift_library")

swift_library(
    name = "AccountPeerContextItem",
    module_name = "AccountPeerContextItem",
    srcs = glob([
        "Sources/**/*.swift",
    ]),
    copts = [
        "-warnings-as-errors",
    ],
    deps = [
        "//submodules/SSignalKit/SwiftSignalKit:SwiftSignalKit",
        "//submodules/AsyncDisplayKit",
        "//submodules/Display",
        "//submodules/FlowgramCore",
        "//submodules/PresentationDataUtils",
        "//submodules/FlowgramPresentationData",
        "//submodules/ComponentFlow",
        "//submodules/FlowgramUI/Components/EmojiStatusComponent",
        "//submodules/AvatarNode",
        "//submodules/ContextUI",
        "//submodules/AccountContext",
    ],
    visibility = [
        "//visibility:public",
    ],
)
