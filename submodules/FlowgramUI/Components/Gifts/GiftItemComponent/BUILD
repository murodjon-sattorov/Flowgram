load("@build_bazel_rules_swift//swift:swift.bzl", "swift_library")

swift_library(
    name = "GiftItemComponent",
    module_name = "GiftItemComponent",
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
        "//submodules/ComponentFlow",
        "//submodules/Components/ViewControllerComponent",
        "//submodules/Components/ComponentDisplayAdapters",
        "//submodules/Components/MultilineTextComponent",
        "//submodules/Components/MultilineTextWithEntitiesComponent",
        "//submodules/FlowgramPresentationData",
        "//submodules/AccountContext",
        "//submodules/AppBundle",
        "//submodules/FlowgramStringFormatting",
        "//submodules/PresentationDataUtils",
        "//submodules/TextFormat",
        "//submodules/Markdown",
        "//submodules/AvatarNode",
        "//submodules/CheckNode",
        "//submodules/FlowgramUI/Components/EmojiTextAttachmentView",
        "//submodules/FlowgramUI/Components/Stars/ItemShimmeringLoadingComponent",
        "//submodules/FlowgramUI/Components/PeerInfo/PeerInfoCoverComponent",
        "//submodules/Components/BundleIconComponent",
        "//submodules/FlowgramUI/Components/AnimatedTextComponent"
    ],
    visibility = [
        "//visibility:public",
    ],
)
