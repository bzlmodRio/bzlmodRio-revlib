load("@bazel_tools//tools/build_defs/repo:jvm.bzl", "jvm_maven_import_external")

def __setup_bzlmodrio_revlib_java_dependencies(mctx):
    jvm_maven_import_external(
        name = "com_revrobotics_frc_revlib_java",
        artifact = "com.revrobotics.frc:REVLib-java:2027.0.0-beta-1",
        artifact_sha256 = "c0893542993c61d0dd246626a0d9363928197bbabc94636313ec63cee0b5292c",
        server_urls = ["https://maven.revrobotics.com"],
    )

    return mctx.extension_metadata(
        reproducible = True,
    )

setup_bzlmodrio_revlib_java_dependencies = module_extension(
    __setup_bzlmodrio_revlib_java_dependencies,
)
