load("@build_bazel_rules_swift//swift:swift.bzl", "swift_library")

swift_library(
    name = "TextFormat",
    module_name = "TextFormat",
    srcs = glob([
        "Sources/**/*.swift",
    ]),
    copts = [
        "-warnings-as-errors",
    ],
    deps = [
        "//submodules/SSignalKit/SwiftSignalKit",
    	"//submodules/FlowgramCore:FlowgramCore",
        "//submodules/Display:Display",
        "//submodules/FlowgramPresentationData:FlowgramPresentationData",
        "//submodules/Markdown:Markdown",
        "//submodules/Emoji:Emoji",
        "//third-party/libprisma",
    ],
    visibility = [
        "//visibility:public",
    ],
)
