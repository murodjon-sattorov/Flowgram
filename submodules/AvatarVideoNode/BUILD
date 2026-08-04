load("@build_bazel_rules_swift//swift:swift.bzl", "swift_library")

swift_library(
    name = "AvatarVideoNode",
    module_name = "AvatarVideoNode",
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
        "//submodules/FlowgramPresentationData:FlowgramPresentationData",
        "//submodules/AnimationUI:AnimationUI",
        "//submodules/AppBundle:AppBundle",
        "//submodules/AccountContext:AccountContext",
        "//submodules/MediaPlayer:UniversalMediaPlayer",
        "//submodules/FlowgramUniversalVideoContent:FlowgramUniversalVideoContent",
        "//submodules/ComponentFlow:ComponentFlow",
        "//submodules/GradientBackground:GradientBackground",
        "//submodules/FlowgramUI/Components/EntityKeyboard:EntityKeyboard",
        "//submodules/FlowgramUI/Components/AnimationCache:AnimationCache",
        "//submodules/FlowgramUI/Components/MultiAnimationRenderer:MultiAnimationRenderer",
        "//submodules/AnimatedStickerNode",
        "//submodules/FlowgramAnimatedStickerNode",
        "//submodules/StickerResources:StickerResources",
    ],
    visibility = [
        "//visibility:public",
    ],
)
