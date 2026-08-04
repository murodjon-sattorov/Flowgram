load("@build_bazel_rules_swift//swift:swift.bzl", "swift_library")

swift_library(
    name = "FlowgramUIDeclareEncodables",
    module_name = "FlowgramUIDeclareEncodables",
    srcs = glob([
        "Sources/**/*.swift",
    ]),
    copts = [
        "-warnings-as-errors",
    ],
    deps = [
        "//submodules/FlowgramCore",
        "//submodules/TemporaryCachedPeerDataManager",
        "//submodules/FlowgramUIPreferences",
        "//submodules/FlowgramNotices",
        "//submodules/InstantPageUI",
        "//submodules/AccountContext",
        "//submodules/LocalMediaResources",
        "//submodules/InstantPageCache",
        "//submodules/SettingsUI",
        "//submodules/WallpaperResources",
        "//submodules/MediaResources",
        "//submodules/LocationUI",
        "//submodules/ChatInterfaceState",
        "//submodules/ICloudResources",
    ],
    visibility = [
        "//visibility:public",
    ],
)
