load(
    "@build_configuration//:variables.bzl",
    "flowgram_api_id",
    "flowgram_api_hash",
    "flowgram_app_center_id",
    "flowgram_is_internal_build",
    "flowgram_is_appstore_build",
    "flowgram_appstore_id",
    "flowgram_app_specific_url_scheme",
    "flowgram_enable_icloud",
    "flowgram_enable_siri",
)

objc_library(
    name = "BuildConfig",
    module_name = "BuildConfig",
    enable_modules = True,
    srcs = glob([
        "Sources/*.m",
    ]),
    copts = [
        "-Werror",
        "-DAPP_CONFIG_API_ID={}".format(flowgram_api_id),
        "-DAPP_CONFIG_API_HASH=\\\"{}\\\"".format(flowgram_api_hash),
        "-DAPP_CONFIG_APP_CENTER_ID=\\\"{}\\\"".format(flowgram_app_center_id),
        "-DAPP_CONFIG_IS_INTERNAL_BUILD={}".format(flowgram_is_internal_build),
        "-DAPP_CONFIG_IS_APPSTORE_BUILD={}".format(flowgram_is_appstore_build),
        "-DAPP_CONFIG_APPSTORE_ID={}".format(flowgram_appstore_id),
        "-DAPP_SPECIFIC_URL_SCHEME=\\\"{}\\\"".format(flowgram_app_specific_url_scheme),
        "-DAPP_CONFIG_IS_ICLOUD_ENABLED={}".format("true" if flowgram_enable_icloud else "false"),
        "-DAPP_CONFIG_IS_SIRI_ENABLED={}".format("true" if flowgram_enable_siri else "false"),
    ],
    hdrs = glob([
        "PublicHeaders/**/*.h",
    ]),
    includes = [
        "PublicHeaders",
    ],
    deps = [
    ],
    visibility = ["//visibility:public"],
)
