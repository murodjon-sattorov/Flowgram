load("@build_bazel_rules_swift//swift:swift.bzl", "swift_library")

swift_library(
    name = "EmojiStatusSelectionComponent",
    module_name = "EmojiStatusSelectionComponent",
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
        "//submodules/FlowgramNotices",
        "//submodules/FlowgramUI/Components/AnimationCache:AnimationCache",
        "//submodules/FlowgramUI/Components/MultiAnimationRenderer:MultiAnimationRenderer",
        "//submodules/FlowgramUI/Components/EntityKeyboard:EntityKeyboard",
        "//submodules/FlowgramUI/Components/EmojiTextAttachmentView:EmojiTextAttachmentView",
        "//submodules/FlowgramUI/Components/EmojiStatusComponent:EmojiStatusComponent",
        "//submodules/Components/ComponentDisplayAdapters:ComponentDisplayAdapters",
        "//submodules/Components/PagerComponent:PagerComponent",
        "//submodules/Components/MultilineTextComponent:MultilineTextComponent",
        "//submodules/FlowgramPresentationData:FlowgramPresentationData",
        "//submodules/AccountContext:AccountContext",
        "//submodules/lottie-ios:Lottie",
        "//submodules/TextFormat:TextFormat",
        "//submodules/AppBundle:AppBundle",
        "//submodules/GZip:GZip",
        "//submodules/FlowgramStringFormatting:FlowgramStringFormatting",
        "//submodules/PresentationDataUtils:PresentationDataUtils",
        "//submodules/FlowgramUI/Components/ChatTimerScreen",
        "//submodules/Components/SheetComponent",
    ],
    visibility = [
        "//visibility:public",
    ],
)
