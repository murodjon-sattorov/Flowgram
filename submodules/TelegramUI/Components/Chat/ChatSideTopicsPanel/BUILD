load("@build_bazel_rules_swift//swift:swift.bzl", "swift_library")

swift_library(
    name = "ChatSideTopicsPanel",
    module_name = "ChatSideTopicsPanel",
    srcs = glob([
        "Sources/**/*.swift",
    ]),
    copts = [
        "-warnings-as-errors",
    ],
    deps = [
        "//submodules/SSignalKit/SwiftSignalKit",
        "//submodules/FlowgramCore",
        "//submodules/Display",
        "//submodules/AsyncDisplayKit",
        "//submodules/FlowgramPresentationData",
        "//submodules/ChatPresentationInterfaceState",
        "//submodules/ComponentFlow",
        "//submodules/Components/MultilineTextComponent",
        "//submodules/AccountContext",
        "//submodules/Components/BlurredBackgroundComponent",
        "//submodules/FlowgramUI/Components/EmojiStatusComponent",
        "//submodules/Components/BundleIconComponent",
        "//submodules/AvatarNode",
        "//submodules/ChatListUI",
        "//submodules/ContextUI",
        "//submodules/FlowgramUI/Components/AsyncListComponent",
        "//submodules/FlowgramUI/Components/TextBadgeComponent",
        "//submodules/FlowgramUI/Components/MaskedContainerComponent",
        "//submodules/AppBundle",
        "//submodules/PresentationDataUtils",
        "//submodules/FlowgramUI/Components/GlassBackgroundComponent",
    ],
    visibility = [
        "//visibility:public",
    ],
)
