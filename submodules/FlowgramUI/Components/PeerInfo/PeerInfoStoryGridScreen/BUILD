load("@build_bazel_rules_swift//swift:swift.bzl", "swift_library")

swift_library(
    name = "PeerInfoStoryGridScreen",
    module_name = "PeerInfoStoryGridScreen",
    srcs = glob([
        "Sources/**/*.swift",
    ]),
    copts = [
        "-warnings-as-errors",
    ],
    deps = [
        "//submodules/SSignalKit/SwiftSignalKit",
        "//submodules/AsyncDisplayKit",
        "//submodules/FlowgramCore",
        "//submodules/FlowgramPresentationData",
        "//submodules/AccountContext",
        "//submodules/ComponentFlow",
        "//submodules/Components/ComponentDisplayAdapters",
        "//submodules/Components/ViewControllerComponent",
        "//submodules/FlowgramUI/Components/PeerInfo/PeerInfoVisualMediaPaneNode",
        "//submodules/FlowgramUI/Components/ChatListHeaderComponent",
        "//submodules/FlowgramUI/Components/ChatTitleView",
        "//submodules/ContextUI",
        "//submodules/UndoUI",
        "//submodules/FlowgramUI/Components/BottomButtonPanelComponent",
        "//submodules/FlowgramUI/Components/MoreHeaderButton",
        "//submodules/FlowgramUI/Components/MediaEditorScreen",
        "//submodules/SaveToCameraRoll",
        "//submodules/ShareController",
        "//submodules/OpenInExternalAppUI",
        "//submodules/FlowgramUI/Components/SaveProgressScreen",
    ],
    visibility = [
        "//visibility:public",
    ],
)
