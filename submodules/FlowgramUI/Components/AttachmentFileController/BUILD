load("@build_bazel_rules_swift//swift:swift.bzl", "swift_library")

swift_library(
    name = "AttachmentFileController",
    module_name = "AttachmentFileController",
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
        "//submodules/Postbox",
        "//submodules/AccountContext",
        "//submodules/FlowgramPresentationData",
        "//submodules/FlowgramStringFormatting",
        "//submodules/FlowgramUIPreferences",
        "//submodules/LegacyComponents",
        "//submodules/SolidRoundedButtonNode",
        "//submodules/PresentationDataUtils",
        "//submodules/UIKitRuntimeUtils",
        "//submodules/ComponentFlow",
        "//submodules/ItemListPeerActionItem",
        "//submodules/ListMessageItem",
        "//submodules/AttachmentUI",
        "//submodules/SearchBarNode",
        "//submodules/MergeLists",
        "//submodules/ChatListSearchItemHeader",
        "//submodules/ItemListUI",
        "//submodules/SearchUI",
        "//submodules/ContextUI",
        "//submodules/AnimatedStickerNode",
        "//submodules/FlowgramAnimatedStickerNode",
        "//submodules/Components/BundleIconComponent",
        "//submodules/FlowgramUI/Components/GlassBarButtonComponent",
        "//submodules/FlowgramUI/Components/GlassBackgroundComponent",
        "//submodules/FlowgramUI/Components/SearchInputPanelComponent",
        "//submodules/FlowgramUI/Components/EdgeEffect",
        "//submodules/FlowgramUI/Components/MediaManager/PeerMessagesMediaPlaylist",
    ],
    visibility = [
        "//visibility:public",
    ],
)

