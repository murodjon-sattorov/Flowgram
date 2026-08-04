load("@build_bazel_rules_swift//swift:swift.bzl", "swift_library")

swift_library(
    name = "ChatInputMessageAccessoryPanel",
    module_name = "ChatInputMessageAccessoryPanel",
    srcs = glob([
        "Sources/**/*.swift",
    ]),
    copts = [
        "-warnings-as-errors",
    ],
    deps = [
        "//submodules/FlowgramPresentationData",
        "//submodules/ComponentFlow",
        "//submodules/AccountContext",
        "//submodules/FlowgramCore",
        "//submodules/SSignalKit/SwiftSignalKit",
        "//submodules/FlowgramUI/Components/Chat/ChatInputAccessoryPanel",
        "//submodules/Display",
        "//submodules/FlowgramUI/Components/GlassBackgroundComponent",
        "//submodules/Components/MultilineTextComponent",
        "//submodules/Components/MultilineTextWithEntitiesComponent",
        "//submodules/FlowgramStringFormatting",
        "//submodules/PhotoResources",
        "//submodules/TextFormat",
        "//submodules/FlowgramUI/Components/CompositeTextNode",
        "//submodules/ChatInterfaceState",
    ],
    visibility = [
        "//visibility:public",
    ],
)
