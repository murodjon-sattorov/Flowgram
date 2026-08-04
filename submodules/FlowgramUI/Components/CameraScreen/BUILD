load("@build_bazel_rules_swift//swift:swift.bzl", "swift_library")
load(
    "@build_bazel_rules_apple//apple:resources.bzl",
    "apple_resource_bundle",
    "apple_resource_group",
)
load("//build-system/bazel-utils:plist_fragment.bzl",
    "plist_fragment",
)

filegroup(
    name = "CameraScreenMetalResources",
    srcs = glob([
        "MetalResources/**/*.*",
    ]),
    visibility = ["//visibility:public"],
)

plist_fragment(
    name = "CameraScreenBundleInfoPlist",
    extension = "plist",
    template =
    """
    <key>CFBundleIdentifier</key>
    <string>org.telegram.CameraScreen</string>
    <key>CFBundleDevelopmentRegion</key>
    <string>en</string>
    <key>CFBundleName</key>
    <string>CameraScreen</string>
    """
)

apple_resource_bundle(
    name = "CameraScreenBundle",
    infoplists = [
        ":CameraScreenBundleInfoPlist",
    ],
    resources = [
        ":CameraScreenMetalResources",
    ],
)

swift_library(
    name = "CameraScreen",
    module_name = "CameraScreen",
    srcs = glob([
        "Sources/**/*.swift",
    ]),
    copts = [
        "-warnings-as-errors",
    ],
    data = [
        ":CameraScreenBundle",
    ],
    deps = [
        "//submodules/AsyncDisplayKit",
        "//submodules/Display",
        "//submodules/FlowgramCore",
        "//submodules/MetalEngine",
        "//submodules/SSignalKit/SwiftSignalKit",
        "//submodules/ComponentFlow",
        "//submodules/Components/ViewControllerComponent",
        "//submodules/Components/ComponentDisplayAdapters",
        "//submodules/FlowgramPresentationData",
        "//submodules/AccountContext",
        "//submodules/AppBundle",
        "//submodules/FlowgramStringFormatting",
        "//submodules/PresentationDataUtils",
        "//submodules/LocalMediaResources",
        "//submodules/Camera",
        "//submodules/Components/MultilineTextComponent",
        "//submodules/Components/BlurredBackgroundComponent",
        "//submodules/Components/LottieAnimationComponent:LottieAnimationComponent",
        "//submodules/Components/BundleIconComponent:BundleIconComponent",
        "//submodules/FlowgramUI/Components/ButtonComponent",
        "//submodules/FlowgramUI/Components/LottieComponent",
        "//submodules/TooltipUI",
        "//submodules/FlowgramUI/Components/MediaEditor",
        "//submodules/Components/MetalImageView",
        "//submodules/FlowgramUI/Components/CameraButtonComponent",
        "//submodules/Utils/VolumeButtons",
        "//submodules/FlowgramNotices",
        "//submodules/DeviceAccess",
        "//submodules/FlowgramUI/Components/Utils/RoundedRectWithTailPath",
        "//submodules/FlowgramUI/Components/MediaAssetsContext",
        "//submodules/UndoUI",
        "//submodules/ContextUI",
        "//submodules/AvatarNode",
        "//submodules/ActivityIndicator",
        "//submodules/FlowgramUI/Components/Utils/AnimatableProperty",
        "//submodules/FlowgramUI/Components/GlassBackgroundComponent",
        "//submodules/FlowgramUI/Components/GlassBarButtonComponent",
        "//submodules/FlowgramUI/Components/ShareWithPeersScreen",
        "//submodules/FlowgramUI/Components/PlainButtonComponent",
        "//submodules/FlowgramCallsUI",
        "//submodules/FlowgramUI/Components/Stories/StoryContainerScreen",
        "//submodules/FlowgramUI/Components/ChatEntityKeyboardInputNode",
        "//submodules/FlowgramUI/Components/LiquidLens",
        "//submodules/FlowgramUI/Components/TabSelectionRecognizer",
    ],
    visibility = [
        "//visibility:public",
    ],
)
