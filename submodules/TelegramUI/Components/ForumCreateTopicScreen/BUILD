load("@build_bazel_rules_swift//swift:swift.bzl", "swift_library")

swift_library(
    name = "ForumCreateTopicScreen",
    module_name = "ForumCreateTopicScreen",
    srcs = glob([
        "Sources/**/*.swift",
    ]),
    copts = [
        "-warnings-as-errors",
    ],
    deps = [
        "//submodules/AsyncDisplayKit:AsyncDisplayKit",
        "//submodules/Display:Display",
        "//submodules/Postbox:Postbox",
        "//submodules/FlowgramCore:FlowgramCore",
        "//submodules/SSignalKit/SwiftSignalKit:SwiftSignalKit",
        "//submodules/ComponentFlow:ComponentFlow",
        "//submodules/Components/ViewControllerComponent:ViewControllerComponent",
        "//submodules/FlowgramUI/Components/AnimationCache:AnimationCache",
        "//submodules/FlowgramUI/Components/MultiAnimationRenderer:MultiAnimationRenderer",
        "//submodules/Components/ComponentDisplayAdapters:ComponentDisplayAdapters",
        "//submodules/Components/MultilineTextComponent:MultilineTextComponent",
        "//submodules/FlowgramPresentationData:FlowgramPresentationData",
        "//submodules/AccountContext:AccountContext",
        "//submodules/AppBundle:AppBundle",
        "//submodules/FlowgramStringFormatting:FlowgramStringFormatting",
        "//submodules/PresentationDataUtils:PresentationDataUtils",
        "//submodules/FlowgramUI/Components/EmojiStatusComponent",
        "//submodules/FlowgramUI/Components/EntityKeyboard:EntityKeyboard",
        "//submodules/FlowgramUI/Components/EmojiTextAttachmentView:EmojiTextAttachmentView",
        "//submodules/Components/PagerComponent:PagerComponent",
        "//submodules/PremiumUI",
        "//submodules/ProgressNavigationButtonNode",
        "//submodules/FlowgramUI/Components/SwitchComponent",
    ],
    visibility = [
        "//visibility:public",
    ],
)
