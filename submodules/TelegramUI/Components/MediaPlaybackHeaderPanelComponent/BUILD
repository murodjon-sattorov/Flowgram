load("@build_bazel_rules_swift//swift:swift.bzl", "swift_library")

swift_library(
    name = "MediaPlaybackHeaderPanelComponent",
    module_name = "MediaPlaybackHeaderPanelComponent",
    srcs = glob([
        "Sources/**/*.swift",
    ]),
    copts = [
        "-warnings-as-errors",
    ],
    deps = [
        "//submodules/Display",
        "//submodules/AsyncDisplayKit",
        "//submodules/FlowgramPresentationData",
        "//submodules/AccountContext",
        "//submodules/FlowgramCore",
        "//submodules/Components/ComponentDisplayAdapters",
        "//submodules/FlowgramUIPreferences",
        "//submodules/SSignalKit/SwiftSignalKit",
        "//submodules/MediaPlayer:UniversalMediaPlayer",
        "//submodules/FlowgramStringFormatting",
        "//submodules/ManagedAnimationNode",
        "//submodules/ContextUI",
        "//submodules/FlowgramNotices",
        "//submodules/TooltipUI",
        "//submodules/FlowgramUI/Components/SliderContextItem",
        "//submodules/FlowgramUI/Components/GlobalControlPanelsContext",
        "//submodules/UndoUI",
        "//submodules/OverlayStatusController",
        "//submodules/PresentationDataUtils",
    ],
    visibility = [
        "//visibility:public",
    ],
)
