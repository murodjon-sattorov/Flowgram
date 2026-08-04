load("@build_bazel_rules_swift//swift:swift.bzl", "swift_library")

swift_library(
    name = "NotificationExceptionsScreen",
    module_name = "NotificationExceptionsScreen",
    srcs = glob([
        "Sources/**/*.swift",
    ]),
    copts = [
        "-warnings-as-errors",
    ],
    deps = [
        "//submodules/AsyncDisplayKit:AsyncDisplayKit",
        "//submodules/Display:Display",
        "//submodules/FlowgramCore:FlowgramCore",
        "//submodules/SSignalKit/SwiftSignalKit:SwiftSignalKit",
        "//submodules/ComponentFlow:ComponentFlow",
        "//submodules/FlowgramUI/Components/AnimationCache:AnimationCache",
        "//submodules/FlowgramUI/Components/MultiAnimationRenderer:MultiAnimationRenderer",
        "//submodules/FlowgramUI/Components/EmojiTextAttachmentView:EmojiTextAttachmentView",
        "//submodules/Components/ComponentDisplayAdapters:ComponentDisplayAdapters",
        "//submodules/Components/MultilineTextComponent:MultilineTextComponent",
        "//submodules/FlowgramPresentationData:FlowgramPresentationData",
        "//submodules/AccountContext:AccountContext",
        "//submodules/AppBundle:AppBundle",
        "//submodules/FlowgramStringFormatting:FlowgramStringFormatting",
        "//submodules/PresentationDataUtils:PresentationDataUtils",
        "//submodules/ItemListUI",
        "//submodules/ItemListPeerItem",
        "//submodules/ItemListPeerActionItem",
        "//submodules/NotificationSoundSelectionUI",
        "//submodules/SettingsUI",
    ],
    visibility = [
        "//visibility:public",
    ],
)
