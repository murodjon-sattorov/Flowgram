load("@build_bazel_rules_swift//swift:swift.bzl", "swift_library")

swift_library(
    name = "ContextControllerImpl",
    module_name = "ContextControllerImpl",
    srcs = glob([
        "Sources/**/*.swift",
    ]),
    copts = [
        "-warnings-as-errors",
    ],
    deps = [
        "//submodules/AccountContext",
        "//submodules/FlowgramUI/Components/AnimationCache",
        "//submodules/AnimationUI",
        "//submodules/AppBundle",
        "//submodules/AsyncDisplayKit",
        "//submodules/Components/ComponentDisplayAdapters",
        "//submodules/ComponentFlow",
        "//submodules/ContextUI",
        "//submodules/Display",
        "//submodules/FlowgramUI/Components/EmojiStatusComponent",
        "//submodules/FlowgramUI/Components/EntityKeyboard",
        "//submodules/FlowgramUI/Components/GlassBackgroundComponent",
        "//submodules/FlowgramUI/Components/LottieComponent",
        "//submodules/Markdown",
        "//submodules/FlowgramUI/Components/MultiAnimationRenderer",
        "//submodules/ReactionSelectionNode",
        "//submodules/SSignalKit/SwiftSignalKit",
        "//submodules/FlowgramCore",
        "//submodules/FlowgramPresentationData",
        "//submodules/TextFormat",
        "//submodules/FlowgramUI/Components/TextNodeWithEntities",
        "//submodules/TextSelectionNode",
        "//submodules/UIKitRuntimeUtils",
        "//submodules/UndoUI",
        "//submodules/FlowgramUI/Components/LensTransition",
        "//submodules/Components/BalancedTextComponent",
    ],
    visibility = [
        "//visibility:public",
    ],
)
