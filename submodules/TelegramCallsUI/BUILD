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
    name = "FlowgramCallsUIMetalResources",
    srcs = glob([
        "Resources/**/*.metal",
    ]),
    visibility = ["//visibility:public"],
)

plist_fragment(
    name = "FlowgramCallsUIBundleInfoPlist",
    extension = "plist",
    template =
    """
    <key>CFBundleIdentifier</key>
    <string>org.telegram.TelegramCallsUI</string>
    <key>CFBundleDevelopmentRegion</key>
    <string>en</string>
    <key>CFBundleName</key>
    <string>FlowgramCallsUI</string>
    """
)

apple_resource_bundle(
    name = "FlowgramCallsUIBundle",
    infoplists = [
        ":FlowgramCallsUIBundleInfoPlist",
    ],
    resources = [
        ":FlowgramCallsUIMetalResources",
    ],
)

swift_library(
    name = "FlowgramCallsUI",
    module_name = "FlowgramCallsUI",
    srcs = glob([
        "Sources/**/*.swift",
    ]),
    copts = [
        "-warnings-as-errors",
    ],
    data = [
        ":FlowgramCallsUIBundle",
    ],
    deps = [
        "//submodules/SSignalKit/SSignalKit",
    	"//submodules/SSignalKit/SwiftSignalKit:SwiftSignalKit",
        "//submodules/Display:Display",
        "//submodules/FlowgramPresentationData:FlowgramPresentationData",
        "//submodules/FlowgramUIPreferences:FlowgramUIPreferences",
        "//submodules/PhotoResources:PhotoResources",
        "//submodules/FlowgramNotices:FlowgramNotices",
        "//submodules/MediaPlayer:UniversalMediaPlayer",
        "//submodules/DeviceAccess:DeviceAccess",
        "//submodules/FlowgramAudio:FlowgramAudio",
        "//submodules/FlowgramVoip:FlowgramVoip",
        "//submodules/ItemListUI:ItemListUI",
        "//submodules/OverlayStatusController:OverlayStatusController",
        "//submodules/AppBundle:AppBundle",
        "//submodules/PresentationDataUtils:PresentationDataUtils",
        "//submodules/FlowgramCallsUI/CallsEmoji:CallsEmoji",
        "//submodules/SemanticStatusNode:SemanticStatusNode",
        "//submodules/TooltipUI:TooltipUI",
        "//submodules/ItemListPeerItem:ItemListPeerItem",
        "//submodules/MergeLists:MergeLists",
        "//submodules/RadialStatusNode:RadialStatusNode",
        "//submodules/ContextUI:ContextUI",
        "//submodules/ShareController:ShareController",
        "//submodules/LegacyComponents:LegacyComponents",
        "//submodules/DeleteChatPeerActionSheetItem:DeleteChatPeerActionSheetItem",
        "//submodules/AnimationUI:AnimationUI",
        "//submodules/UndoUI:UndoUI",
        "//submodules/AudioBlob:AudioBlob",
        "//submodules/AnimatedAvatarSetNode:AnimatedAvatarSetNode",
        "//submodules/AlertUI:AlertUI",
        "//submodules/DirectionalPanGesture:DirectionalPanGesture",
        "//submodules/AnimatedCountLabelNode:AnimatedCountLabelNode",
        "//submodules/DeviceProximity:DeviceProximity",
        "//submodules/ManagedAnimationNode:ManagedAnimationNode",
        "//submodules/TemporaryCachedPeerDataManager:TemporaryCachedPeerDataManager",
        "//submodules/PeerInfoAvatarListNode:PeerInfoAvatarListNode",
        "//submodules/MapResourceToAvatarSizes:MapResourceToAvatarSizes",
        "//submodules/TextFormat:TextFormat",
        "//submodules/Markdown:Markdown",
        "//submodules/ChatTitleActivityNode:ChatTitleActivityNode",
        "//third-party/LibYuvBinding",
        "//submodules/ComponentFlow:ComponentFlow",
        "//submodules/Components/LottieAnimationComponent:LottieAnimationComponent",
        "//submodules/Components/ActivityIndicatorComponent:ActivityIndicatorComponent",
        "//submodules/Components/ViewControllerComponent:ViewControllerComponent",
        "//submodules/Components/BundleIconComponent:BundleIconComponent",
        "//submodules/Components/MultilineTextComponent:MultilineTextComponent",
        "//submodules/Components/UndoPanelComponent:UndoPanelComponent",
        "//submodules/Components/HierarchyTrackingLayer:HierarchyTrackingLayer",
        "//submodules/PeerInfoUI/CreateExternalMediaStreamScreen:CreateExternalMediaStreamScreen",
        "//submodules/PhoneNumberFormat:PhoneNumberFormat",
        "//submodules/FlowgramUI/Components/Calls/CallScreen",
        "//submodules/Components/ComponentDisplayAdapters",
        "//submodules/TinyThumbnail",
        "//submodules/ImageBlur",
        "//submodules/MetalEngine",
        "//submodules/FlowgramUI/Components/Calls/VoiceChatActionButton",
        "//submodules/FlowgramUI/Components/PlainButtonComponent",
        "//submodules/FlowgramUI/Components/LottieComponent",
        "//submodules/FlowgramUI/Components/Stories/PeerListItemComponent",
        "//submodules/FlowgramUI/Components/BackButtonComponent",
        "//submodules/Components/BlurredBackgroundComponent",
        "//submodules/DirectMediaImageCache",
        "//submodules/FastBlur",
        "//submodules/InviteLinksUI",
        "//third-party/td:TdBinding",
        "//submodules/FlowgramUI/Components/AnimatedTextComponent",
        "//submodules/FlowgramUI/Components/GlassBackgroundComponent",
        "//submodules/ChatPresentationInterfaceState",
        "//submodules/FlowgramUI/Components/MessageInputPanelComponent",
        "//submodules/FlowgramUI/Components/TextFieldComponent",
        "//submodules/ReactionSelectionNode",
        "//submodules/FlowgramUI/Components/EntityKeyboard",
        "//submodules/FlowgramUI/Components/EdgeEffect",
        "//submodules/PremiumUI",
        "//submodules/FlowgramUI/Components/Calls/VideoChatMicButtonComponent",
        "//submodules/FlowgramUI/Components/AlertComponent",
        "//submodules/FlowgramUI/Components/AlertComponent/AlertInputFieldComponent",
        "//submodules/FlowgramUI/Components/GlassControls",
    ],
    visibility = [
        "//visibility:public",
    ],
)
