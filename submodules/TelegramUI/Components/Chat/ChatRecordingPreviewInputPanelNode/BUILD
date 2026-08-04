load("@build_bazel_rules_swift//swift:swift.bzl", "swift_library")

swift_library(
    name = "ChatRecordingPreviewInputPanelNode",
    module_name = "ChatRecordingPreviewInputPanelNode",
    srcs = glob([
        "Sources/**/*.swift",
    ]),
    copts = [
        "-warnings-as-errors",
    ],
    deps = [
        "//submodules/AsyncDisplayKit",
        "//submodules/Display",
        "//submodules/FlowgramCore",
        "//submodules/SSignalKit/SwiftSignalKit",
        "//submodules/FlowgramPresentationData",
        "//submodules/MediaPlayer:UniversalMediaPlayer",
        "//submodules/AppBundle",
        "//submodules/ContextUI",
        "//submodules/AnimationUI",
        "//submodules/ManagedAnimationNode",
        "//submodules/ChatPresentationInterfaceState",
        "//submodules/FlowgramUI/Components/ChatSendButtonRadialStatusNode",
        "//submodules/FlowgramUI/Components/AudioWaveformNode",
        "//submodules/FlowgramUI/Components/Chat/ChatInputPanelNode",
        "//submodules/TooltipUI",
        "//submodules/FlowgramNotices",
        "//submodules/ComponentFlow",
        "//submodules/Components/ComponentDisplayAdapters",
        "//submodules/FlowgramUI/Components/MediaScrubberComponent",
        "//submodules/AnimatedCountLabelNode",
        "//submodules/FlowgramUI/Components/Chat/ChatRecordingViewOnceButtonNode",
        "//submodules/FlowgramUI/Components/GlassBackgroundComponent",
    ],
    visibility = [
        "//visibility:public",
    ],
)
