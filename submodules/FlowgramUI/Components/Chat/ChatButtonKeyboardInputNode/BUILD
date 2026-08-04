load("@build_bazel_rules_swift//swift:swift.bzl", "swift_library")

swift_library(
    name = "ChatButtonKeyboardInputNode",
    module_name = "ChatButtonKeyboardInputNode",
    srcs = glob([
        "Sources/**/*.swift",
    ]),
    copts = [
        "-warnings-as-errors",
    ],
    deps = [
        "//submodules/Display",
        "//submodules/AsyncDisplayKit",
        "//submodules/FlowgramCore",
        "//submodules/SSignalKit/SwiftSignalKit",
        "//submodules/FlowgramPresentationData",
        "//submodules/AccountContext",
        "//submodules/ChatPresentationInterfaceState",
        "//submodules/WallpaperBackgroundNode",
        "//submodules/FlowgramUI/Components/ChatControllerInteraction",
        "//submodules/FlowgramUI/Components/ChatInputNode",
        "//submodules/ComponentFlow",
        "//submodules/Components/ComponentDisplayAdapters",
        "//submodules/FlowgramUI/Components/GlassBackgroundComponent",
        "//submodules/FlowgramUI/Components/EmojiStatusComponent",
    ],
    visibility = [
        "//visibility:public",
    ],
)
