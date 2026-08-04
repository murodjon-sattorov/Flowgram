load("@build_bazel_rules_swift//swift:swift.bzl", "swift_library")

swift_library(
    name = "ChatMessageSuggestedPostInfoNode",
    module_name = "ChatMessageSuggestedPostInfoNode",
    srcs = glob([
        "Sources/**/*.swift",
    ]),
    copts = [
        "-warnings-as-errors",
    ],
    deps = [
        "//submodules/AsyncDisplayKit",
        "//submodules/Display",
        "//submodules/SSignalKit/SwiftSignalKit",
        "//submodules/FlowgramCore",
        "//submodules/FlowgramPresentationData",
        "//submodules/FlowgramUIPreferences",
        "//submodules/TextFormat",
        "//submodules/AccountContext",
        "//submodules/WallpaperBackgroundNode",
        "//submodules/FlowgramUI/Components/Chat/ChatMessageItem",
        "//submodules/FlowgramStringFormatting",
        "//submodules/Markdown",
    ],
    visibility = [
        "//visibility:public",
    ],
)
