load("@build_bazel_rules_swift//swift:swift.bzl", "swift_library")

swift_library(
    name = "ChatParticipantRightsScreen",
    module_name = "ChatParticipantRightsScreen",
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
        "//submodules/ComponentFlow",
        "//submodules/Components/ViewControllerComponent",
        "//submodules/Components/ComponentDisplayAdapters",
        "//submodules/Components/MultilineTextComponent",
        "//submodules/FlowgramPresentationData",
        "//submodules/AccountContext",
        "//submodules/ItemListUI",
        "//submodules/FlowgramUI/Components/ButtonComponent",
        "//submodules/FlowgramUI/Components/GlassBarButtonComponent",
        "//submodules/Components/SheetComponent",
        "//submodules/PresentationDataUtils",
        "//submodules/Components/BundleIconComponent",
        "//submodules/FlowgramUI/Components/ListSectionComponent",
        "//submodules/FlowgramUI/Components/ListActionItemComponent",
        "//submodules/FlowgramUI/Components/ListTextFieldItemComponent",
        "//submodules/FlowgramUI/Components/ListItemComponentAdaptor",
        "//submodules/ItemListAvatarAndNameInfoItem",
        "//submodules/WallpaperBackgroundNode",
        "//submodules/FlowgramUI/Components/Chat/ChatMessageItemImpl",
        "//submodules/PeerInfoUI",
        "//submodules/UndoUI",
        "//submodules/FlowgramUI/Components/RankChatPreviewItem",
    ],
    visibility = [
        "//visibility:public",
    ],
)
