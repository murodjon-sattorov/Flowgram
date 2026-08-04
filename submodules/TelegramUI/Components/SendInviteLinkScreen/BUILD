load("@build_bazel_rules_swift//swift:swift.bzl", "swift_library")

swift_library(
    name = "SendInviteLinkScreen",
    module_name = "SendInviteLinkScreen",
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
        "//submodules/AppBundle",
        "//submodules/FlowgramStringFormatting",
        "//submodules/PresentationDataUtils",
        "//submodules/Components/ResizableSheetComponent",
        "//submodules/Components/BundleIconComponent",
        "//submodules/FlowgramUI/Components/ButtonComponent",
        "//submodules/FlowgramUI/Components/GlassBarButtonComponent",
        "//submodules/AvatarNode",
        "//submodules/CheckNode",
        "//submodules/Markdown",
        "//submodules/PeerPresenceStatusManager",
        "//submodules/UndoUI",
        "//submodules/AnimatedAvatarSetNode",
        "//submodules/FlowgramUI/Components/Chat/ChatMessagePaymentAlertController",
    ],
    visibility = [
        "//visibility:public",
    ],
)
