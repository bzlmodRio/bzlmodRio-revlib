import os

from bazelrio_gentool.deps.dependency_container import ModuleDependency
from bazelrio_gentool.load_vendordep_dependency import vendordep_dependency
from get_allwpilib_dependencies import get_allwpilib_dependencies


def get_revlib_dependencies(
    use_local_allwpilib=False,
    use_local_opencv=False,
    use_local_ni=False,
    allwpilib_version_override="2027.1-1.0-beta",
    opencv_version_override="2027.4.13.0-4",
):
    SCRIPT_DIR = os.path.dirname(os.path.realpath(__file__))

    allwpilib_dependency = ModuleDependency(
        get_allwpilib_dependencies(
            use_local_opencv=use_local_opencv,
            use_local_ni=use_local_ni,
            opencv_version_override=opencv_version_override,
        ),
        use_local_version=use_local_allwpilib,
        local_rel_folder="../../libraries/bzlmodRio-allwpilib",
        remote_repo="bzlmodRio-allwpilib",
        override_version=allwpilib_version_override,
    )

    group = vendordep_dependency(
        "bzlmodrio-revlib",
        os.path.join(SCRIPT_DIR, f"vendor_dep.json"),
        fail_on_hash_miss=False,
        has_static_libraries=True,
        install_name_lookup={
            "REVLib-cpp": dict(
                artifact_install_name="REVLib",
                deps=[
                    "REVLib-driver",
                    allwpilib_dependency.container.get_cc_dependency("wpilibc-cpp"),
                    allwpilib_dependency.container.get_cc_dependency("drivers-cpp"),
                    allwpilib_dependency.container.get_cc_dependency("fields-cpp"),
                ],
            ),
            "REVLib-driver": dict(
                artifact_install_name="REVLibDriver",
                deps=[
                    allwpilib_dependency.container.get_cc_dependency("wpimath-cpp"),
                    allwpilib_dependency.container.get_cc_dependency("wpiutil-cpp"),
                    allwpilib_dependency.container.get_cc_dependency("hal-cpp"),
                ],
            ),
            "RevLibBackendDriver": dict(
                artifact_install_name="BackendDriver",
                deps=[],
            ),
            "RevLibWpiBackendDriver": dict(
                artifact_install_name="REVLibWpi",
                deps=[],
            ),
        },
    )

    # Unlike the other artifacts, the simlibs are only published as shared libraries
    simlibs = group.get_cc_dependency("REVLib-simlibs")
    simlibs.resources = [r for r in simlibs.resources if not r.endswith("static")]

    group.add_module_dependency(allwpilib_dependency)

    # REVLibDriver dlopen's spark_flex_sim on desktop, so nothing links against it,
    # but it must be available at runtime. It isn't published for the other platforms.
    simlib_deps = {
        "@wpilib_toolchains//constraints/is_systemcore:systemcore": [],
        "@wpilib_toolchains//constraints/is_trixie64:trixie64": [],
        "//conditions:default": ["REVLib-simlibs"],
    }
    jni_deps = [
        "REVLib-driver",
        "RevLibBackendDriver",
        "RevLibWpiBackendDriver",
        "mrclib-cpp",
    ]

    group.add_cc_meta_dependency(
        "revlib-cpp",
        deps=[
            "REVLib-cpp",
            "REVLib-driver",
            "RevLibBackendDriver",
            "RevLibWpiBackendDriver",
            "wpilibc-cpp",
            "drivers-cpp",
            "fields-cpp",
            "mrclib-cpp",
        ],
        platform_deps=simlib_deps,
        jni_deps={
            platform: jni_deps + simlibs for platform, simlibs in simlib_deps.items()
        },
    )

    group.add_java_meta_dependency(
        "revlib-java",
        group_id=f"com.revrobotics.frc",
        deps=["wpilibj-java", "revlib-cpp"],
    )

    return group
