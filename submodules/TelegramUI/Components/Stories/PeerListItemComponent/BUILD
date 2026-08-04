load("@build_bazel_rules_swift//swift:swift.bzl", "swift_library")

swift_library(
    name = "PeerListItemComponent",
    module_name = "PeerListItemComponent",
    srcs = glob([
        "Sources/**/*.swift",
    ]),
    copts = [
        "-warnings-as-errors",
    ],
    deps = [
        "//submodules/Display",
        "//submodules/ComponentFlow",
        "//submodules/FlowgramPresentationData",
        "//submodules/AsyncDisplayKit",
        "//submodules/SSignalKit/SwiftSignalKit",
        "//submodules/AccountContext",
        "//submodules/FlowgramCore",
        "//submodules/Postbox",
        "//submodules/Components/MultilineTextComponent",
        "//submodules/AvatarNode",
        "//submodules/CheckNode",
        "//submodules/FlowgramStringFormatting",
        "//submodules/AppBundle",
        "//submodules/PeerPresenceStatusManager",
        "//submodules/FlowgramUI/Components/EmojiStatusComponent",
        "//submodules/FlowgramUI/Components/EmojiTextAttachmentView",
        "//submodules/ContextUI",
        "//submodules/TextFormat",
        "//submodules/PhotoResources",
        "//submodules/FlowgramUI/Components/ListSectionComponent",
        "//submodules/FlowgramUI/Components/ListItemSwipeOptionContainer",
    ],
    visibility = [
        "//visibility:public",
    ],
)

