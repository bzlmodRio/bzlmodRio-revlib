load("@bazel_tools//tools/build_defs/repo:http.bzl", "http_archive")
load("@bazel_tools//tools/build_defs/repo:utils.bzl", "maybe")

cc_library_headers = """cc_library(
    name = "headers",
    hdrs = glob(["**"]),
    includes = ["."],
    visibility = ["//visibility:public"],
)

filegroup(
    name = "header_files",
    srcs = glob(["**"]),
    visibility = ["//visibility:public"],
)
"""

cc_library_sources = """filegroup(
     name = "sources",
     srcs = glob(["**"]),
     visibility = ["//visibility:public"],
 )
 """

def __setup_bzlmodrio_revlib_cpp_dependencies(mctx):
    maybe(
        http_archive,
        "bazelrio_com_revrobotics_frc_revlib-cpp_headers",
        url = "https://maven.revrobotics.com/com/revrobotics/frc/REVLib-cpp/2027.0.0-beta-1/REVLib-cpp-2027.0.0-beta-1-headers.zip",
        sha256 = "cce07d96cfc480d5bf56fe587c02fa44f63943667c353e733548cf74c6284457",
        build_file_content = cc_library_headers,
    )
    maybe(
        http_archive,
        "bazelrio_com_revrobotics_frc_revlib-cpp_windowsx86-64",
        url = "https://maven.revrobotics.com/com/revrobotics/frc/REVLib-cpp/2027.0.0-beta-1/REVLib-cpp-2027.0.0-beta-1-windowsx86-64.zip",
        sha256 = "13db8036313aa7bf6b381a13b4f4d73ccb196852abe360db0402d9b39af2f495",
        build_file = "@bzlmodrio-revlib//private/cpp/REVLib-cpp:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_revrobotics_frc_revlib-cpp_windowsx86-64static",
        url = "https://maven.revrobotics.com/com/revrobotics/frc/REVLib-cpp/2027.0.0-beta-1/REVLib-cpp-2027.0.0-beta-1-windowsx86-64static.zip",
        sha256 = "1014ddb240613630335f90426611afd2125a10014cb16f8c533dfc80b97022ac",
        build_file = "@bzlmodrio-revlib//private/cpp/REVLib-cpp:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_revrobotics_frc_revlib-cpp_windowsarm64",
        url = "https://maven.revrobotics.com/com/revrobotics/frc/REVLib-cpp/2027.0.0-beta-1/REVLib-cpp-2027.0.0-beta-1-windowsarm64.zip",
        sha256 = "d8b3caf6b9cb8c147a3238d42c1e57b5a2bb0dc06e5b59395e945b73a06ab84b",
        build_file = "@bzlmodrio-revlib//private/cpp/REVLib-cpp:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_revrobotics_frc_revlib-cpp_windowsarm64static",
        url = "https://maven.revrobotics.com/com/revrobotics/frc/REVLib-cpp/2027.0.0-beta-1/REVLib-cpp-2027.0.0-beta-1-windowsarm64static.zip",
        sha256 = "f9de2af79ed99af366a56658ab209284919a06065209643aa5a5d346918658bc",
        build_file = "@bzlmodrio-revlib//private/cpp/REVLib-cpp:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_revrobotics_frc_revlib-cpp_linuxarm64",
        url = "https://maven.revrobotics.com/com/revrobotics/frc/REVLib-cpp/2027.0.0-beta-1/REVLib-cpp-2027.0.0-beta-1-linuxarm64.zip",
        sha256 = "c47bc614bd4e462c3ba063f5e759d125342dd5fae81cb08f99fe2c85a78caa21",
        build_file = "@bzlmodrio-revlib//private/cpp/REVLib-cpp:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_revrobotics_frc_revlib-cpp_linuxarm64static",
        url = "https://maven.revrobotics.com/com/revrobotics/frc/REVLib-cpp/2027.0.0-beta-1/REVLib-cpp-2027.0.0-beta-1-linuxarm64static.zip",
        sha256 = "e601e50a4241a68fe77b1ee1d8d6fb97a19854c2f481640a993bfa49bd12f5c1",
        build_file = "@bzlmodrio-revlib//private/cpp/REVLib-cpp:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_revrobotics_frc_revlib-cpp_linuxx86-64",
        url = "https://maven.revrobotics.com/com/revrobotics/frc/REVLib-cpp/2027.0.0-beta-1/REVLib-cpp-2027.0.0-beta-1-linuxx86-64.zip",
        sha256 = "1dfedc9c3f538da8b1f8952b67dd1ed2fe67efa6d664742e47ff6842e1756e02",
        build_file = "@bzlmodrio-revlib//private/cpp/REVLib-cpp:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_revrobotics_frc_revlib-cpp_linuxx86-64static",
        url = "https://maven.revrobotics.com/com/revrobotics/frc/REVLib-cpp/2027.0.0-beta-1/REVLib-cpp-2027.0.0-beta-1-linuxx86-64static.zip",
        sha256 = "aa22f4d379c9bb1403e05f6e3a5d729eaab55856c0a4cb46c0fdd890069b3f63",
        build_file = "@bzlmodrio-revlib//private/cpp/REVLib-cpp:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_revrobotics_frc_revlib-cpp_linuxsystemcore",
        url = "https://maven.revrobotics.com/com/revrobotics/frc/REVLib-cpp/2027.0.0-beta-1/REVLib-cpp-2027.0.0-beta-1-linuxsystemcore.zip",
        sha256 = "0421aca1832f9cf583ef4f7a6b098f60068721adea9d5dfc1eb7e4ebfcabe5c3",
        build_file = "@bzlmodrio-revlib//private/cpp/REVLib-cpp:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_revrobotics_frc_revlib-cpp_linuxsystemcorestatic",
        url = "https://maven.revrobotics.com/com/revrobotics/frc/REVLib-cpp/2027.0.0-beta-1/REVLib-cpp-2027.0.0-beta-1-linuxsystemcorestatic.zip",
        sha256 = "efcbfd76a8e7c1efeaec1a0ebe9d227954b291355c627d52d7d8f20227ad1490",
        build_file = "@bzlmodrio-revlib//private/cpp/REVLib-cpp:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_revrobotics_frc_revlib-cpp_osxuniversal",
        url = "https://maven.revrobotics.com/com/revrobotics/frc/REVLib-cpp/2027.0.0-beta-1/REVLib-cpp-2027.0.0-beta-1-osxuniversal.zip",
        sha256 = "b8f1869c650eb0b34ea04dffb9bdffcf8110bff6032e2300cbe0c15a031f95d3",
        build_file = "@bzlmodrio-revlib//private/cpp/REVLib-cpp:shared.BUILD.bazel",
        patch_cmds = [
            "install_name_tool -id @rpath/libREVLib.dylib osx/universal/shared/libREVLib.dylib",
            "install_name_tool -change libREVLibDriver.dylib @rpath/libREVLibDriver.dylib osx/universal/shared/libREVLib.dylib",
            "install_name_tool -change libdatalog.dylib @rpath/libdatalog.dylib osx/universal/shared/libREVLib.dylib",
            "install_name_tool -change libdrivers.dylib @rpath/libdrivers.dylib osx/universal/shared/libREVLib.dylib",
            "install_name_tool -change libfields.dylib @rpath/libfields.dylib osx/universal/shared/libREVLib.dylib",
            "install_name_tool -change libntcore.dylib @rpath/libntcore.dylib osx/universal/shared/libREVLib.dylib",
            "install_name_tool -change libtelemetry.dylib @rpath/libtelemetry.dylib osx/universal/shared/libREVLib.dylib",
            "install_name_tool -change libtunables.dylib @rpath/libtunables.dylib osx/universal/shared/libREVLib.dylib",
            "install_name_tool -change libwpiHal.dylib @rpath/libwpiHal.dylib osx/universal/shared/libREVLib.dylib",
            "install_name_tool -change libwpilibc.dylib @rpath/libwpilibc.dylib osx/universal/shared/libREVLib.dylib",
            "install_name_tool -change libwpimath.dylib @rpath/libwpimath.dylib osx/universal/shared/libREVLib.dylib",
            "install_name_tool -change libwpinet.dylib @rpath/libwpinet.dylib osx/universal/shared/libREVLib.dylib",
            "install_name_tool -change libwpiutil.dylib @rpath/libwpiutil.dylib osx/universal/shared/libREVLib.dylib",
        ],
    )
    maybe(
        http_archive,
        "bazelrio_com_revrobotics_frc_revlib-cpp_osxuniversalstatic",
        url = "https://maven.revrobotics.com/com/revrobotics/frc/REVLib-cpp/2027.0.0-beta-1/REVLib-cpp-2027.0.0-beta-1-osxuniversalstatic.zip",
        sha256 = "fb2bb270a8d49f16d3bd430151dc3d52f004f45c862ae6856dd08816b1472e87",
        build_file = "@bzlmodrio-revlib//private/cpp/REVLib-cpp:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_revrobotics_frc_revlib-driver_headers",
        url = "https://maven.revrobotics.com/com/revrobotics/frc/REVLib-driver/2027.0.0-beta-1/REVLib-driver-2027.0.0-beta-1-headers.zip",
        sha256 = "608d3b5836be0d9e692df53e17b830b2244f5bf0edf0e3809f73557f651fe126",
        build_file_content = cc_library_headers,
    )
    maybe(
        http_archive,
        "bazelrio_com_revrobotics_frc_revlib-driver_windowsx86-64",
        url = "https://maven.revrobotics.com/com/revrobotics/frc/REVLib-driver/2027.0.0-beta-1/REVLib-driver-2027.0.0-beta-1-windowsx86-64.zip",
        sha256 = "1b7bb1b5c3855bb3c2b81eb5bab5a330527581c64bd5eb6f687e2fb91aec5cda",
        build_file = "@bzlmodrio-revlib//private/cpp/REVLib-driver:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_revrobotics_frc_revlib-driver_windowsx86-64static",
        url = "https://maven.revrobotics.com/com/revrobotics/frc/REVLib-driver/2027.0.0-beta-1/REVLib-driver-2027.0.0-beta-1-windowsx86-64static.zip",
        sha256 = "7e93bd860ae9a3a1bd69ac9e0ca2da0f30e66a1f8a2c6b82c86583e2be11874b",
        build_file = "@bzlmodrio-revlib//private/cpp/REVLib-driver:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_revrobotics_frc_revlib-driver_windowsarm64",
        url = "https://maven.revrobotics.com/com/revrobotics/frc/REVLib-driver/2027.0.0-beta-1/REVLib-driver-2027.0.0-beta-1-windowsarm64.zip",
        sha256 = "5bc9db0760a04dad604bf600d97d64248f7db0c4e21450e354b7c7f4d23e00f8",
        build_file = "@bzlmodrio-revlib//private/cpp/REVLib-driver:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_revrobotics_frc_revlib-driver_windowsarm64static",
        url = "https://maven.revrobotics.com/com/revrobotics/frc/REVLib-driver/2027.0.0-beta-1/REVLib-driver-2027.0.0-beta-1-windowsarm64static.zip",
        sha256 = "ca908cb185e22fdca44b5018c738380b3020b8fa4f7d21c359642683487f433f",
        build_file = "@bzlmodrio-revlib//private/cpp/REVLib-driver:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_revrobotics_frc_revlib-driver_linuxarm64",
        url = "https://maven.revrobotics.com/com/revrobotics/frc/REVLib-driver/2027.0.0-beta-1/REVLib-driver-2027.0.0-beta-1-linuxarm64.zip",
        sha256 = "01a20e80915e0fda361fe411d79e6a88b5e0e32215c4f2defc75ae022330d48a",
        build_file = "@bzlmodrio-revlib//private/cpp/REVLib-driver:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_revrobotics_frc_revlib-driver_linuxarm64static",
        url = "https://maven.revrobotics.com/com/revrobotics/frc/REVLib-driver/2027.0.0-beta-1/REVLib-driver-2027.0.0-beta-1-linuxarm64static.zip",
        sha256 = "90eb797b6e0fb382abc5b6e69244e8753798a9e4325aec96b173cbb2f61cb9e4",
        build_file = "@bzlmodrio-revlib//private/cpp/REVLib-driver:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_revrobotics_frc_revlib-driver_linuxx86-64",
        url = "https://maven.revrobotics.com/com/revrobotics/frc/REVLib-driver/2027.0.0-beta-1/REVLib-driver-2027.0.0-beta-1-linuxx86-64.zip",
        sha256 = "5e9e980699990f781babf66fede507965e83e0f0e7769500467e76524b02baec",
        build_file = "@bzlmodrio-revlib//private/cpp/REVLib-driver:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_revrobotics_frc_revlib-driver_linuxx86-64static",
        url = "https://maven.revrobotics.com/com/revrobotics/frc/REVLib-driver/2027.0.0-beta-1/REVLib-driver-2027.0.0-beta-1-linuxx86-64static.zip",
        sha256 = "fe0cf734e71bf38ac87e3c2785fa451802ca4048f159452b990de27a82e1bdcc",
        build_file = "@bzlmodrio-revlib//private/cpp/REVLib-driver:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_revrobotics_frc_revlib-driver_linuxsystemcore",
        url = "https://maven.revrobotics.com/com/revrobotics/frc/REVLib-driver/2027.0.0-beta-1/REVLib-driver-2027.0.0-beta-1-linuxsystemcore.zip",
        sha256 = "d11b1dd7eedc748ae8a5bd8895a969ca3f28923a07c33247f8504a1742f77066",
        build_file = "@bzlmodrio-revlib//private/cpp/REVLib-driver:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_revrobotics_frc_revlib-driver_linuxsystemcorestatic",
        url = "https://maven.revrobotics.com/com/revrobotics/frc/REVLib-driver/2027.0.0-beta-1/REVLib-driver-2027.0.0-beta-1-linuxsystemcorestatic.zip",
        sha256 = "4905254b0d97a7e33f5720d170464f5eceaf4108525011f6ebad966677424725",
        build_file = "@bzlmodrio-revlib//private/cpp/REVLib-driver:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_revrobotics_frc_revlib-driver_osxuniversal",
        url = "https://maven.revrobotics.com/com/revrobotics/frc/REVLib-driver/2027.0.0-beta-1/REVLib-driver-2027.0.0-beta-1-osxuniversal.zip",
        sha256 = "ed8aa2d7dd6388225485d89b2e08577f346b48afd9b30f05e5604bf5b7679487",
        build_file = "@bzlmodrio-revlib//private/cpp/REVLib-driver:shared.BUILD.bazel",
        patch_cmds = [
            "install_name_tool -id @rpath/libREVLibDriver.dylib osx/universal/shared/libREVLibDriver.dylib",
            "install_name_tool -change libdatalog.dylib @rpath/libdatalog.dylib osx/universal/shared/libREVLibDriver.dylib",
            "install_name_tool -change libntcore.dylib @rpath/libntcore.dylib osx/universal/shared/libREVLibDriver.dylib",
            "install_name_tool -change libtelemetry.dylib @rpath/libtelemetry.dylib osx/universal/shared/libREVLibDriver.dylib",
            "install_name_tool -change libtunables.dylib @rpath/libtunables.dylib osx/universal/shared/libREVLibDriver.dylib",
            "install_name_tool -change libwpiHal.dylib @rpath/libwpiHal.dylib osx/universal/shared/libREVLibDriver.dylib",
            "install_name_tool -change libwpimath.dylib @rpath/libwpimath.dylib osx/universal/shared/libREVLibDriver.dylib",
            "install_name_tool -change libwpinet.dylib @rpath/libwpinet.dylib osx/universal/shared/libREVLibDriver.dylib",
            "install_name_tool -change libwpiutil.dylib @rpath/libwpiutil.dylib osx/universal/shared/libREVLibDriver.dylib",
        ],
    )
    maybe(
        http_archive,
        "bazelrio_com_revrobotics_frc_revlib-driver_osxuniversalstatic",
        url = "https://maven.revrobotics.com/com/revrobotics/frc/REVLib-driver/2027.0.0-beta-1/REVLib-driver-2027.0.0-beta-1-osxuniversalstatic.zip",
        sha256 = "ed7a2313d7411aae179ae27d1933842820149bf12448d9d55cff32b20d3f7329",
        build_file = "@bzlmodrio-revlib//private/cpp/REVLib-driver:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_revrobotics_frc_revlib-simlibs_windowsx86-64",
        url = "https://maven.revrobotics.com/com/revrobotics/frc/REVLib-simlibs/2027.0.0-beta-1/REVLib-simlibs-2027.0.0-beta-1-windowsx86-64.zip",
        sha256 = "8a67f6aaece995f40dd5023b1918331557dcff3fb11a0f7717fe2b4a1e5ac573",
        build_file = "@bzlmodrio-revlib//private/cpp/REVLib-simlibs:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_revrobotics_frc_revlib-simlibs_windowsarm64",
        url = "https://maven.revrobotics.com/com/revrobotics/frc/REVLib-simlibs/2027.0.0-beta-1/REVLib-simlibs-2027.0.0-beta-1-windowsarm64.zip",
        sha256 = "c3d904c5e4f8c5af82adafc1517d421e95f3e4f19920bfc2673f38554e42478a",
        build_file = "@bzlmodrio-revlib//private/cpp/REVLib-simlibs:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_revrobotics_frc_revlib-simlibs_linuxx86-64",
        url = "https://maven.revrobotics.com/com/revrobotics/frc/REVLib-simlibs/2027.0.0-beta-1/REVLib-simlibs-2027.0.0-beta-1-linuxx86-64.zip",
        sha256 = "94725ed73722164b47d6ea2c2536bf337364fa2690021ccbbc93a59f33a158a4",
        build_file = "@bzlmodrio-revlib//private/cpp/REVLib-simlibs:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_revrobotics_frc_revlib-simlibs_osxuniversal",
        url = "https://maven.revrobotics.com/com/revrobotics/frc/REVLib-simlibs/2027.0.0-beta-1/REVLib-simlibs-2027.0.0-beta-1-osxuniversal.zip",
        sha256 = "cb25b629496a84374a692c70845af164fd2ffae34ee8aef6a0d9fa0cba561122",
        build_file = "@bzlmodrio-revlib//private/cpp/REVLib-simlibs:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_revrobotics_frc_revlibbackenddriver_windowsx86-64",
        url = "https://maven.revrobotics.com/com/revrobotics/frc/RevLibBackendDriver/2027.0.0-beta-1/RevLibBackendDriver-2027.0.0-beta-1-windowsx86-64.zip",
        sha256 = "8db52964dc97592daa9899955bc53f82d4a852c3dff0bb80d4c6e0c0f7d39cfb",
        build_file = "@bzlmodrio-revlib//private/cpp/RevLibBackendDriver:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_revrobotics_frc_revlibbackenddriver_windowsx86-64static",
        url = "https://maven.revrobotics.com/com/revrobotics/frc/RevLibBackendDriver/2027.0.0-beta-1/RevLibBackendDriver-2027.0.0-beta-1-windowsx86-64static.zip",
        sha256 = "7c4dea3b5fd283acbc930269d0f04f0ecd110d2d50eb0ceeb12b94d7eec25d28",
        build_file = "@bzlmodrio-revlib//private/cpp/RevLibBackendDriver:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_revrobotics_frc_revlibbackenddriver_windowsarm64",
        url = "https://maven.revrobotics.com/com/revrobotics/frc/RevLibBackendDriver/2027.0.0-beta-1/RevLibBackendDriver-2027.0.0-beta-1-windowsarm64.zip",
        sha256 = "8492f3df8671d6d1f8689619a31e96467974c1d58c4b59e54e9829a7a01df173",
        build_file = "@bzlmodrio-revlib//private/cpp/RevLibBackendDriver:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_revrobotics_frc_revlibbackenddriver_windowsarm64static",
        url = "https://maven.revrobotics.com/com/revrobotics/frc/RevLibBackendDriver/2027.0.0-beta-1/RevLibBackendDriver-2027.0.0-beta-1-windowsarm64static.zip",
        sha256 = "5a3a75bbe76b3629879667a1c9b4f171e3cf00f6a8a93b2b9904014b71b46300",
        build_file = "@bzlmodrio-revlib//private/cpp/RevLibBackendDriver:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_revrobotics_frc_revlibbackenddriver_linuxarm64",
        url = "https://maven.revrobotics.com/com/revrobotics/frc/RevLibBackendDriver/2027.0.0-beta-1/RevLibBackendDriver-2027.0.0-beta-1-linuxarm64.zip",
        sha256 = "68dc6f1c7bfd7dbaa57f61e47fd7fa58b896690dbc91d236e9a24c61616aba5f",
        build_file = "@bzlmodrio-revlib//private/cpp/RevLibBackendDriver:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_revrobotics_frc_revlibbackenddriver_linuxarm64static",
        url = "https://maven.revrobotics.com/com/revrobotics/frc/RevLibBackendDriver/2027.0.0-beta-1/RevLibBackendDriver-2027.0.0-beta-1-linuxarm64static.zip",
        sha256 = "db6264b32a2d99e7445ee8562e6752cabb63f69269df87c720bd5584dd83b4d9",
        build_file = "@bzlmodrio-revlib//private/cpp/RevLibBackendDriver:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_revrobotics_frc_revlibbackenddriver_linuxx86-64",
        url = "https://maven.revrobotics.com/com/revrobotics/frc/RevLibBackendDriver/2027.0.0-beta-1/RevLibBackendDriver-2027.0.0-beta-1-linuxx86-64.zip",
        sha256 = "2842b183374846fa57d6837ecf5a6f278a7d65bead7ddc225f954e490099ea1b",
        build_file = "@bzlmodrio-revlib//private/cpp/RevLibBackendDriver:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_revrobotics_frc_revlibbackenddriver_linuxx86-64static",
        url = "https://maven.revrobotics.com/com/revrobotics/frc/RevLibBackendDriver/2027.0.0-beta-1/RevLibBackendDriver-2027.0.0-beta-1-linuxx86-64static.zip",
        sha256 = "6b568604daa026cefc702925069bdffd367e9464018173e86af0a49a0d62a6e1",
        build_file = "@bzlmodrio-revlib//private/cpp/RevLibBackendDriver:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_revrobotics_frc_revlibbackenddriver_linuxsystemcore",
        url = "https://maven.revrobotics.com/com/revrobotics/frc/RevLibBackendDriver/2027.0.0-beta-1/RevLibBackendDriver-2027.0.0-beta-1-linuxsystemcore.zip",
        sha256 = "7b3468cec37f8b9a85ffb136967859b5c2b09c965be7092c11dca0d6c2df7a73",
        build_file = "@bzlmodrio-revlib//private/cpp/RevLibBackendDriver:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_revrobotics_frc_revlibbackenddriver_linuxsystemcorestatic",
        url = "https://maven.revrobotics.com/com/revrobotics/frc/RevLibBackendDriver/2027.0.0-beta-1/RevLibBackendDriver-2027.0.0-beta-1-linuxsystemcorestatic.zip",
        sha256 = "1fb58cced09760d10c5b702c06121427490a3848b383b202d2617e1c628e0387",
        build_file = "@bzlmodrio-revlib//private/cpp/RevLibBackendDriver:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_revrobotics_frc_revlibbackenddriver_osxuniversal",
        url = "https://maven.revrobotics.com/com/revrobotics/frc/RevLibBackendDriver/2027.0.0-beta-1/RevLibBackendDriver-2027.0.0-beta-1-osxuniversal.zip",
        sha256 = "f8f600650cffac6a9d35be915687d94f983ea85724ed3f303a9916087da65211",
        build_file = "@bzlmodrio-revlib//private/cpp/RevLibBackendDriver:shared.BUILD.bazel",
        patch_cmds = [
            "install_name_tool -id @rpath/libBackendDriver.dylib osx/universal/shared/libBackendDriver.dylib",
        ],
    )
    maybe(
        http_archive,
        "bazelrio_com_revrobotics_frc_revlibbackenddriver_osxuniversalstatic",
        url = "https://maven.revrobotics.com/com/revrobotics/frc/RevLibBackendDriver/2027.0.0-beta-1/RevLibBackendDriver-2027.0.0-beta-1-osxuniversalstatic.zip",
        sha256 = "f52d131c3eca7e6fb6bb0140c67e9f517a82c9cb9ff31658454c7b00668607f4",
        build_file = "@bzlmodrio-revlib//private/cpp/RevLibBackendDriver:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_revrobotics_frc_revlibwpibackenddriver_windowsx86-64",
        url = "https://maven.revrobotics.com/com/revrobotics/frc/RevLibWpiBackendDriver/2027.0.0-beta-1/RevLibWpiBackendDriver-2027.0.0-beta-1-windowsx86-64.zip",
        sha256 = "dae5e3f5d3a94083b450070a4fd82dd4e75bb5365bd21982081a3dc94c383999",
        build_file = "@bzlmodrio-revlib//private/cpp/RevLibWpiBackendDriver:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_revrobotics_frc_revlibwpibackenddriver_windowsx86-64static",
        url = "https://maven.revrobotics.com/com/revrobotics/frc/RevLibWpiBackendDriver/2027.0.0-beta-1/RevLibWpiBackendDriver-2027.0.0-beta-1-windowsx86-64static.zip",
        sha256 = "c3ce19fe5132a81df7aadba1fb445e732e6a2158d415766de7bea0347e5bdfad",
        build_file = "@bzlmodrio-revlib//private/cpp/RevLibWpiBackendDriver:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_revrobotics_frc_revlibwpibackenddriver_windowsarm64",
        url = "https://maven.revrobotics.com/com/revrobotics/frc/RevLibWpiBackendDriver/2027.0.0-beta-1/RevLibWpiBackendDriver-2027.0.0-beta-1-windowsarm64.zip",
        sha256 = "263ba220a9e47c13d44b86949f714323e4cb13979b7ff1088dbd06195cf82e37",
        build_file = "@bzlmodrio-revlib//private/cpp/RevLibWpiBackendDriver:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_revrobotics_frc_revlibwpibackenddriver_windowsarm64static",
        url = "https://maven.revrobotics.com/com/revrobotics/frc/RevLibWpiBackendDriver/2027.0.0-beta-1/RevLibWpiBackendDriver-2027.0.0-beta-1-windowsarm64static.zip",
        sha256 = "17b88a24088882f307f90df04fb9bc4a61a36c2c6663cd35fff8027c7b044396",
        build_file = "@bzlmodrio-revlib//private/cpp/RevLibWpiBackendDriver:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_revrobotics_frc_revlibwpibackenddriver_linuxarm64",
        url = "https://maven.revrobotics.com/com/revrobotics/frc/RevLibWpiBackendDriver/2027.0.0-beta-1/RevLibWpiBackendDriver-2027.0.0-beta-1-linuxarm64.zip",
        sha256 = "692f63f3eea04317d3f5f87b46a2093a8d208922f279ad0f36bfabfa5075d5f3",
        build_file = "@bzlmodrio-revlib//private/cpp/RevLibWpiBackendDriver:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_revrobotics_frc_revlibwpibackenddriver_linuxarm64static",
        url = "https://maven.revrobotics.com/com/revrobotics/frc/RevLibWpiBackendDriver/2027.0.0-beta-1/RevLibWpiBackendDriver-2027.0.0-beta-1-linuxarm64static.zip",
        sha256 = "6c574455be193adf9dc5dfc74d06c3e3e4ac043af6cdbcc69102a3094c3f52ee",
        build_file = "@bzlmodrio-revlib//private/cpp/RevLibWpiBackendDriver:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_revrobotics_frc_revlibwpibackenddriver_linuxx86-64",
        url = "https://maven.revrobotics.com/com/revrobotics/frc/RevLibWpiBackendDriver/2027.0.0-beta-1/RevLibWpiBackendDriver-2027.0.0-beta-1-linuxx86-64.zip",
        sha256 = "94a0e40f298956781b430cad7128e6b8f774507fed7ca16a4b9f1092705d6e49",
        build_file = "@bzlmodrio-revlib//private/cpp/RevLibWpiBackendDriver:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_revrobotics_frc_revlibwpibackenddriver_linuxx86-64static",
        url = "https://maven.revrobotics.com/com/revrobotics/frc/RevLibWpiBackendDriver/2027.0.0-beta-1/RevLibWpiBackendDriver-2027.0.0-beta-1-linuxx86-64static.zip",
        sha256 = "2d1ee6026279f2f93f191de2058f45ddc701b487cd590774f89538ed0865cd71",
        build_file = "@bzlmodrio-revlib//private/cpp/RevLibWpiBackendDriver:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_revrobotics_frc_revlibwpibackenddriver_linuxsystemcore",
        url = "https://maven.revrobotics.com/com/revrobotics/frc/RevLibWpiBackendDriver/2027.0.0-beta-1/RevLibWpiBackendDriver-2027.0.0-beta-1-linuxsystemcore.zip",
        sha256 = "fa08527223aa99b2858214e8b5e287b6e5dafa654100baa6766431ccd49fc706",
        build_file = "@bzlmodrio-revlib//private/cpp/RevLibWpiBackendDriver:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_revrobotics_frc_revlibwpibackenddriver_linuxsystemcorestatic",
        url = "https://maven.revrobotics.com/com/revrobotics/frc/RevLibWpiBackendDriver/2027.0.0-beta-1/RevLibWpiBackendDriver-2027.0.0-beta-1-linuxsystemcorestatic.zip",
        sha256 = "f0540ba996b53cca448773e11cbfe2d7bc0540a4020ebcd8530aee91a747c6db",
        build_file = "@bzlmodrio-revlib//private/cpp/RevLibWpiBackendDriver:static.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_revrobotics_frc_revlibwpibackenddriver_osxuniversal",
        url = "https://maven.revrobotics.com/com/revrobotics/frc/RevLibWpiBackendDriver/2027.0.0-beta-1/RevLibWpiBackendDriver-2027.0.0-beta-1-osxuniversal.zip",
        sha256 = "5ff41e7f15e464e4c6f2fdd48a36eb7f97ba0e74d48b5820c20a60d1157f6d19",
        build_file = "@bzlmodrio-revlib//private/cpp/RevLibWpiBackendDriver:shared.BUILD.bazel",
        patch_cmds = [
            "install_name_tool -id @rpath/libREVLibWpi.dylib osx/universal/shared/libREVLibWpi.dylib",
        ],
    )
    maybe(
        http_archive,
        "bazelrio_com_revrobotics_frc_revlibwpibackenddriver_osxuniversalstatic",
        url = "https://maven.revrobotics.com/com/revrobotics/frc/RevLibWpiBackendDriver/2027.0.0-beta-1/RevLibWpiBackendDriver-2027.0.0-beta-1-osxuniversalstatic.zip",
        sha256 = "c0954bfbfb0738d71356b9038e1f6e434586b7aa347ca2df672f1ad0633ae65d",
        build_file = "@bzlmodrio-revlib//private/cpp/RevLibWpiBackendDriver:static.BUILD.bazel",
    )

    return mctx.extension_metadata(
        reproducible = True,
    )

deps = module_extension(
    __setup_bzlmodrio_revlib_cpp_dependencies,
)
