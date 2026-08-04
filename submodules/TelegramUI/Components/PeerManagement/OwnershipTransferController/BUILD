load("@build_bazel_rules_swift//swift:swift.bzl", "swift_library")

swift_library(
    name = "OwnershipTransferController",
    module_name = "OwnershipTransferController",
    srcs = glob([
        "Sources/**/*.swift",
    ]),
    copts = [
        "-warnings-as-errors",
    ],
    deps = [
        "//submodules/SSignalKit/SwiftSignalKit",
        "//submodules/Display",
        "//submodules/FlowgramCore",
        "//submodules/FlowgramPresentationData",
        "//submodules/PresentationDataUtils",
        "//submodules/AccountContext",
        "//submodules/TextFormat",
        "//submodules/PasswordSetupUI",
        "//submodules/Markdown",
        "//submodules/ActivityIndicator",
        "//submodules/FlowgramUI/Components/PeerManagement/OldChannelsController",
        "//submodules/FlowgramUI/Components/AlertComponent",
        "//submodules/FlowgramUI/Components/AlertComponent/AlertInputFieldComponent",
    ],
    visibility = [
        "//visibility:public",
    ],
)
