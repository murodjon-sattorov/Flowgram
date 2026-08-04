load("@build_bazel_rules_swift//swift:swift.bzl", "swift_library")

swift_library(
    name = "QuickReactionSetupController",
    module_name = "QuickReactionSetupController",
    srcs = glob([
        "Sources/**/*.swift",
    ]),
    copts = [
        "-warnings-as-errors",
    ],
    deps = [
        "//submodules/AccountContext",
        "//submodules/FlowgramUI/Components/AnimationCache",
        "//submodules/AsyncDisplayKit",
        "//submodules/ComponentFlow",
        "//submodules/Display",
        "//submodules/FlowgramUI/Components/EmojiStatusComponent",
        "//submodules/FlowgramUI/Components/EmojiStatusSelectionComponent",
        "//submodules/FlowgramUI/Components/EntityKeyboard",
        "//submodules/ItemListUI",
        "//submodules/Postbox",
        "//submodules/PresentationDataUtils",
        "//submodules/Components/ReactionImageComponent",
        "//submodules/ReactionSelectionNode",
        "//submodules/SSignalKit/SwiftSignalKit",
        "//submodules/FlowgramCore",
        "//submodules/FlowgramPresentationData",
        "//submodules/FlowgramUIPreferences",
        "//submodules/WallpaperBackgroundNode",
        "//submodules/WebPBinding",
    ],
    visibility = [
        "//visibility:public",
    ],
)
