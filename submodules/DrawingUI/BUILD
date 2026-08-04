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
    name = "DrawingUIMetalResources",
    srcs = glob([
        "MetalResources/**/*.*",
    ]),
    visibility = ["//visibility:public"],
)

plist_fragment(
    name = "DrawingUIBundleInfoPlist",
    extension = "plist",
    template =
    """
    <key>CFBundleIdentifier</key>
    <string>org.telegram.DrawingUI</string>
    <key>CFBundleDevelopmentRegion</key>
    <string>en</string>
    <key>CFBundleName</key>
    <string>PremiumUI</string>
    """
)

apple_resource_bundle(
    name = "DrawingUIBundle",
    infoplists = [
        ":DrawingUIBundleInfoPlist",
    ],
    resources = [
        ":DrawingUIMetalResources",
    ],
)

filegroup(
    name = "DrawingUIResources",
    srcs = glob([
        "Resources/**/*",
    ], exclude = ["Resources/**/.*"]),
    visibility = ["//visibility:public"],
)

swift_library(
    name = "DrawingUI",
    module_name = "DrawingUI",
    srcs = glob([
		"Sources/**/*.swift",
    ]),
    copts = [
        "-warnings-as-errors",
    ],
    data = [
        ":DrawingUIBundle",
    ],
    deps = [
        "//submodules/SSignalKit/SwiftSignalKit:SwiftSignalKit",
        "//submodules/AsyncDisplayKit:AsyncDisplayKit",
        "//submodules/Display:Display",
        "//submodules/FlowgramCore:FlowgramCore",
        "//submodules/FlowgramPresentationData:FlowgramPresentationData",
        "//submodules/LegacyComponents:LegacyComponents",
        "//submodules/AccountContext:AccountContext",
        "//submodules/LegacyUI:LegacyUI",
        "//submodules/AppBundle:AppBundle",
        "//submodules/FlowgramStringFormatting:FlowgramStringFormatting",
        "//submodules/SegmentedControlNode:SegmentedControlNode",
        "//submodules/FlowgramUIPreferences:FlowgramUIPreferences",
        "//submodules/PresentationDataUtils:PresentationDataUtils",
        "//submodules/HexColor:HexColor",
        "//submodules/ContextUI:ContextUI",
        "//submodules/Components/ComponentDisplayAdapters:ComponentDisplayAdapters",
        "//submodules/Components/LottieAnimationComponent:LottieAnimationComponent",
        "//submodules/Components/ViewControllerComponent:ViewControllerComponent",
        "//submodules/Components/SheetComponent:SheetComponent",
        "//submodules/Components/MultilineTextComponent:MultilineTextComponent",
        "//submodules/Components/BlurredBackgroundComponent:BlurredBackgroundComponent",
        "//submodules/AnimatedStickerNode:AnimatedStickerNode",
        "//submodules/FlowgramAnimatedStickerNode:FlowgramAnimatedStickerNode",
        "//submodules/StickerResources:StickerResources",
        "//submodules/ImageBlur:ImageBlur",
        "//submodules/TextFormat:TextFormat",
        "//submodules/FlowgramUI/Components/EmojiTextAttachmentView:EmojiTextAttachmentView",
        "//submodules/FlowgramUI/Components/ChatEntityKeyboardInputNode:ChatEntityKeyboardInputNode",
        "//submodules/FeaturedStickersScreen:FeaturedStickersScreen",
        "//submodules/FlowgramNotices:FlowgramNotices",
        "//submodules/FastBlur:FastBlur",
        "//submodules/FlowgramUI/Components/MediaEditor",
        "//submodules/ChatPresentationInterfaceState:ChatPresentationInterfaceState",
        "//submodules/FlowgramUI/Components/LottieComponent",
        "//submodules/FlowgramUI/Components/LottieComponentResourceContent",
        "//submodules/ImageTransparency",
        "//submodules/MediaPlayer:UniversalMediaPlayer",
        "//submodules/FlowgramUniversalVideoContent",
        "//submodules/FlowgramUI/Components/CameraButtonComponent",
        "//submodules/ReactionSelectionNode",
        "//submodules/FlowgramUI/Components/EntityKeyboard",
        "//submodules/Camera",
        "//submodules/FlowgramUI/Components/DustEffect",
        "//submodules/FlowgramUI/Components/DynamicCornerRadiusView",
        "//submodules/FlowgramUI/Components/StickerPickerScreen",
        "//submodules/FlowgramUI/Components/MediaEditor/ImageObjectSeparation",
        "//submodules/FlowgramUI/Components/SegmentControlComponent",
        "//submodules/FlowgramUI/Components/GlassBarButtonComponent",
        "//submodules/FlowgramUI/Components/LiquidLens",
        "//submodules/FlowgramUI/Components/TabSelectionRecognizer",
        "//submodules/FlowgramUI/Components/GlassControls",
    ],
    visibility = [
        "//visibility:public",
    ],
)
