load("@build_bazel_rules_swift//swift:swift.bzl", "swift_library")

swift_library(
    name = "AlertCheckComponent",
    module_name = "AlertCheckComponent",
    srcs = glob([
        "Sources/**/*.swift",
    ]),
    copts = [
        "-warnings-as-errors",
    ],
    deps = [
        "//submodules/AsyncDisplayKit",
        "//submodules/Display",
        "//submodules/ComponentFlow",
        "//submodules/FlowgramPresentationData",
        "//submodules/SSignalKit/SwiftSignalKit",
        "//submodules/TextFormat",
        "//submodules/Markdown",
        "//submodules/FlowgramUI/Components/AlertComponent",
        "//submodules/FlowgramUI/Components/CheckComponent",
        "//submodules/Components/MultilineTextComponent",
        "//submodules/FlowgramUI/Components/PlainButtonComponent",
    ],
    visibility = [
        "//visibility:public",
    ],
)
