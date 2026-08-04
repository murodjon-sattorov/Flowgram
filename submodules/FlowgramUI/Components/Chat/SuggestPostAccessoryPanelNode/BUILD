load("@build_bazel_rules_swift//swift:swift.bzl", "swift_library")

swift_library(
    name = "SuggestPostAccessoryPanelNode",
    module_name = "SuggestPostAccessoryPanelNode",
    srcs = glob([
        "Sources/**/*.swift",
    ]),
    copts = [
        "-warnings-as-errors",
    ],
    deps = [
        "//submodules/AsyncDisplayKit",
        "//submodules/FlowgramCore",
        "//submodules/SSignalKit/SwiftSignalKit",
        "//submodules/Display",
        "//submodules/FlowgramPresentationData",
        "//submodules/FlowgramUIPreferences",
        "//submodules/AccountContext",
        "//submodules/LocalizedPeerData",
        "//submodules/PhotoResources",
        "//submodules/FlowgramStringFormatting",
        "//submodules/TextFormat",
        "//submodules/ChatPresentationInterfaceState",
        "//submodules/FlowgramUI/Components/TextNodeWithEntities",
        "//submodules/FlowgramUI/Components/AnimationCache",
        "//submodules/FlowgramUI/Components/MultiAnimationRenderer",
        "//submodules/FlowgramUI/Components/Chat/AccessoryPanelNode",
        "//submodules/FlowgramUI/Components/CompositeTextNode",
        "//submodules/FlowgramNotices",
    ],
    visibility = [
        "//visibility:public",
    ],
)

