load("@build_bazel_rules_swift//swift:swift.bzl", "swift_library")

swift_library(
    name = "LiveLocationHeaderPanelComponent",
    module_name = "LiveLocationHeaderPanelComponent",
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
        "//submodules/ComponentFlow",
        "//submodules/FlowgramUI/Components/GlobalControlPanelsContext",
        "//submodules/PresentationDataUtils",
        "//submodules/TextFormat",
        "//submodules/Markdown",
        "//submodules/LocalizedPeerData",
        "//submodules/LiveLocationTimerNode",
        "//submodules/AvatarNode",
    ],
    visibility = [
        "//visibility:public",
    ],
)
