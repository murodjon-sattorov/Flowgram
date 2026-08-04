load("@build_bazel_rules_swift//swift:swift.bzl", "swift_library")

swift_library(
    name = "PeerInfoCoverComponent",
    module_name = "PeerInfoCoverComponent",
    srcs = glob([
        "Sources/**/*.swift",
    ]),
    copts = [
        "-warnings-as-errors",
    ],
    deps = [
        "//submodules/SSignalKit/SwiftSignalKit",
        "//submodules/Display",
        "//submodules/FlowgramCore",
        "//submodules/FlowgramPresentationData",
        "//submodules/AccountContext",
        "//submodules/ComponentFlow",
        "//submodules/FlowgramUI/Components/MultiAnimationRenderer",
        "//submodules/FlowgramUI/Components/AnimationCache",
        "//submodules/Components/ComponentDisplayAdapters",
        "//submodules/Components/HierarchyTrackingLayer",
        "//submodules/FlowgramUI/Components/EmojiTextAttachmentView",
        "//submodules/Utils/LokiRng",
        "//submodules/TextFormat",
        "//submodules/AvatarNode",
        "//submodules/Components/BundleIconComponent",
    ],
    visibility = [
        "//visibility:public",
    ],
)
