load("@build_bazel_rules_swift//swift:swift.bzl", "swift_library")

swift_library(
    name = "EmojiTextAttachmentView",
    module_name = "EmojiTextAttachmentView",
    srcs = glob([
        "Sources/**/*.swift",
    ]),
    copts = [
        "-warnings-as-errors",
    ],
    deps = [
        "//submodules/AsyncDisplayKit:AsyncDisplayKit",
        "//submodules/Display:Display",
        "//submodules/SSignalKit/SwiftSignalKit:SwiftSignalKit",
        "//submodules/Postbox:Postbox",
        "//submodules/FlowgramCore:FlowgramCore",
        "//submodules/AnimatedStickerNode:AnimatedStickerNode",
        "//submodules/FlowgramAnimatedStickerNode:FlowgramAnimatedStickerNode",
        "//submodules/YuvConversion:YuvConversion",
        "//submodules/AccountContext:AccountContext",
        "//submodules/FlowgramUI/Components/AnimationCache:AnimationCache",
        "//submodules/FlowgramUI/Components/LottieAnimationCache:LottieAnimationCache",
        "//submodules/FlowgramUI/Components/VideoAnimationCache:VideoAnimationCache",
        "//submodules/FlowgramUI/Components/MultiAnimationRenderer:MultiAnimationRenderer",
        "//submodules/FlowgramUI/Components/DCTMultiAnimationRendererImpl:DCTMultiAnimationRendererImpl",
        "//submodules/ShimmerEffect:ShimmerEffect",
        "//submodules/FlowgramUIPreferences",
        "//submodules/FlowgramUI/Components/Utils/GenerateStickerPlaceholderImage",
        "//submodules/UIKitRuntimeUtils",
        "//submodules/ComponentFlow",
    ],
    visibility = [
        "//visibility:public",
    ],
)
