load("@build_bazel_rules_swift//swift:swift.bzl", "swift_library")

swift_library(
    name = "ListComposePollOptionComponent",
    module_name = "ListComposePollOptionComponent",
    srcs = glob([
        "Sources/**/*.swift",
    ]),
    copts = [
        "-warnings-as-errors",
    ],
    deps = [
        "//submodules/Display",
        "//submodules/FlowgramPresentationData",
        "//submodules/ComponentFlow",
        "//submodules/FlowgramCore",
        "//submodules/Components/MultilineTextComponent",
        "//submodules/FlowgramUI/Components/SliderComponent",
        "//submodules/FlowgramUI/Components/ListSectionComponent",
        "//submodules/FlowgramUI/Components/TextFieldComponent",
        "//submodules/FlowgramUI/Components/LottieComponent",
        "//submodules/FlowgramUI/Components/PlainButtonComponent",
        "//submodules/FlowgramUI/Components/EmojiTextAttachmentView",
        "//submodules/Components/BundleIconComponent",
        "//submodules/CheckNode",
        "//submodules/AccountContext",
        "//submodules/TextFormat",
        "//submodules/PresentationDataUtils",
        "//submodules/PhotoResources",
        "//submodules/LocationResources",
        "//submodules/RadialStatusNode",
    ],
    visibility = [
        "//visibility:public",
    ],
)
