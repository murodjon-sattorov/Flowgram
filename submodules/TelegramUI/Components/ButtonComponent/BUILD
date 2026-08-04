load("@build_bazel_rules_swift//swift:swift.bzl", "swift_library")

swift_library(
    name = "ButtonComponent",
    module_name = "ButtonComponent",
    srcs = glob([
        "Sources/**/*.swift",
    ]),
    copts = [
        "-warnings-as-errors",
    ],
    deps = [
        "//submodules/Display",
        "//submodules/ComponentFlow",
        "//submodules/FlowgramUI/Components/AnimatedTextComponent",
        "//submodules/ActivityIndicator",
        "//submodules/ShimmerEffect",
        "//submodules/Components/BundleIconComponent",
        "//submodules/FlowgramUI/Components/GlassBackgroundComponent",
        
    ],
    visibility = [
        "//visibility:public",
    ],
)
