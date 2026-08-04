load("@build_bazel_rules_swift//swift:swift.bzl", "swift_library")

swift_library(
    name = "TranslationLanguagesContextMenuContent",
    module_name = "TranslationLanguagesContextMenuContent",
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
        "//submodules/SSignalKit/SwiftSignalKit",
        "//submodules/FlowgramCore",
        "//submodules/LocalizedPeerData",
        "//submodules/FlowgramStringFormatting",
        "//submodules/TextFormat",
        "//submodules/ContextUI",
    ],
    visibility = [
        "//visibility:public",
    ],
)
