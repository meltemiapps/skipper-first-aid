#!/usr/bin/env python3
"""Generates SkipperFirstAid.xcodeproj/project.pbxproj (Xcode 16+, synchronized folders; app, unit-test and UI-test targets).

The app target uses a file-system-synchronised group, so any file added under
SkipperFirstAid/ is picked up by Xcode automatically. Re-run only if build settings change.
"""
import os

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
LANGS = ["en", "Base", "el", "es", "it", "fr", "pt-PT", "de", "nl", "pl", "ru", "sr", "da", "sv", "nb", "fi", "ar"]


def oid(n: int) -> str:
    return f"F1A1D0000000000000{n:06X}"


IDS = {k: oid(i + 1) for i, k in enumerate([
    "product", "syncGroup", "frameworks", "mainGroup", "productsGroup", "target",
    "targetConfigList", "sources", "resources", "project", "projectConfigList",
    "projDebug", "projRelease", "tgtDebug", "tgtRelease"])}


def q(v: str) -> str:
    safe = all(c.isalnum() or c in "._/" for c in v) and v != ""
    return v if safe else '"' + v.replace('"', '\\"') + '"'


def settings(d: dict) -> str:
    out = []
    for k, v in d.items():
        if isinstance(v, list):
            items = "".join(f"\t\t\t\t\t{q(x)},\n" for x in v)
            out.append(f"\t\t\t\t{k} = (\n{items}\t\t\t\t);")
        else:
            out.append(f"\t\t\t\t{k} = {q(str(v))};")
    return "\n".join(out)


PROJECT_COMMON = {
    "ALWAYS_SEARCH_USER_PATHS": "NO",
    "ASSETCATALOG_COMPILER_GENERATE_SWIFT_ASSET_SYMBOL_EXTENSIONS": "YES",
    "CLANG_ENABLE_MODULES": "YES",
    "CLANG_ENABLE_OBJC_ARC": "YES",
    "COPY_PHASE_STRIP": "NO",
    "ENABLE_STRICT_OBJC_MSGSEND": "YES",
    "ENABLE_USER_SCRIPT_SANDBOXING": "YES",
    "GCC_C_LANGUAGE_STANDARD": "gnu17",
    "IPHONEOS_DEPLOYMENT_TARGET": "17.0",
    "LOCALIZATION_PREFERS_STRING_CATALOGS": "NO",
    "SDKROOT": "iphoneos",
}
PROJECT_DEBUG = {**PROJECT_COMMON,
    "DEBUG_INFORMATION_FORMAT": "dwarf",
    "ENABLE_TESTABILITY": "YES",
    "GCC_OPTIMIZATION_LEVEL": "0",
    "ONLY_ACTIVE_ARCH": "YES",
    "SWIFT_ACTIVE_COMPILATION_CONDITIONS": "DEBUG $(inherited)",
    "SWIFT_OPTIMIZATION_LEVEL": "-Onone",
}
PROJECT_RELEASE = {**PROJECT_COMMON,
    "DEBUG_INFORMATION_FORMAT": "dwarf-with-dsym",
    "ENABLE_NS_ASSERTIONS": "NO",
    "SWIFT_COMPILATION_MODE": "wholemodule",
    "VALIDATE_PRODUCT": "YES",
}
TARGET = {
    "ASSETCATALOG_COMPILER_APPICON_NAME": "AppIcon",
    "ASSETCATALOG_COMPILER_GLOBAL_ACCENT_COLOR_NAME": "AccentColor",
    "CODE_SIGN_STYLE": "Automatic",
    "CURRENT_PROJECT_VERSION": "10",
    "DEVELOPMENT_TEAM": "6Q7HCLY6C6",
    "ENABLE_PREVIEWS": "YES",
    "GENERATE_INFOPLIST_FILE": "YES",
    "INFOPLIST_KEY_CFBundleDisplayName": "Skipper Aid",
    "INFOPLIST_KEY_ITSAppUsesNonExemptEncryption": "NO",
    "INFOPLIST_KEY_LSApplicationCategoryType": "public.app-category.education",
    "INFOPLIST_KEY_UIApplicationSceneManifest_Generation": "YES",
    "INFOPLIST_KEY_UILaunchScreen_Generation": "YES",
    "INFOPLIST_KEY_UISupportedInterfaceOrientations": "UIInterfaceOrientationPortrait",
    "INFOPLIST_KEY_UISupportedInterfaceOrientations_iPad": "UIInterfaceOrientationPortrait UIInterfaceOrientationPortraitUpsideDown UIInterfaceOrientationLandscapeLeft UIInterfaceOrientationLandscapeRight",
    "INFOPLIST_KEY_UIUserInterfaceStyle": "Dark",
    "IPHONEOS_DEPLOYMENT_TARGET": "17.0",
    "LD_RUNPATH_SEARCH_PATHS": ["$(inherited)", "@executable_path/Frameworks"],
    "MARKETING_VERSION": "1.2",
    "PRODUCT_BUNDLE_IDENTIFIER": "com.meltemiapps.skipperfirstaid",
    "PRODUCT_NAME": "$(TARGET_NAME)",
    "SWIFT_EMIT_LOC_STRINGS": "YES",
    "SWIFT_VERSION": "5.0",
    "TARGETED_DEVICE_FAMILY": "1,2",
}


# ---- Test targets -------------------------------------------------------------
TEST_COMMON = {
    "CODE_SIGN_STYLE": "Automatic",
    "CURRENT_PROJECT_VERSION": "10",
    "DEVELOPMENT_TEAM": TARGET["DEVELOPMENT_TEAM"],
    "GENERATE_INFOPLIST_FILE": "YES",
    "IPHONEOS_DEPLOYMENT_TARGET": "17.0",
    "MARKETING_VERSION": "1.2",
    "PRODUCT_NAME": "$(TARGET_NAME)",
    "SWIFT_EMIT_LOC_STRINGS": "NO",
    "SWIFT_VERSION": "5.0",
    "TARGETED_DEVICE_FAMILY": "1,2",
}
TESTS = [
    ("SkipperFirstAidTests", "com.apple.product-type.bundle.unit-test", 0x100, {**TEST_COMMON,
        "BUNDLE_LOADER": "$(TEST_HOST)",
        "PRODUCT_BUNDLE_IDENTIFIER": "com.meltemiapps.skipperfirstaid.tests",
        "TEST_HOST": "$(BUILT_PRODUCTS_DIR)/SkipperFirstAid.app/$(BUNDLE_EXECUTABLE_FOLDER_PATH)/SkipperFirstAid"}),
    ("SkipperFirstAidUITests", "com.apple.product-type.bundle.ui-testing", 0x200, {**TEST_COMMON,
        "PRODUCT_BUNDLE_IDENTIFIER": "com.meltemiapps.skipperfirstaid.uitests",
        "TEST_TARGET_NAME": "SkipperFirstAid"}),
]
KEYS = ["product", "syncGroup", "frameworks", "sources", "resources", "target",
        "configList", "debug", "release", "dep", "proxy"]
X = {k: "" for k in ["fileref", "sync", "frameworks", "resources", "sources", "proxy", "dep",
                     "groups", "products", "targets", "attrs", "native", "configs", "lists"]}
TAB = "\t"
for name, ptype, base, st in TESTS:
    t = {k: oid(base + i + 1) for i, k in enumerate(KEYS)}
    def phase(kind, isa):
        return (f"\t\t{t[kind]} /* {kind.capitalize()} */ = {{\n\t\t\tisa = {isa};\n\t\t\tbuildActionMask = 2147483647;\n"
                f"\t\t\tfiles = (\n\t\t\t);\n\t\t\trunOnlyForDeploymentPostprocessing = 0;\n\t\t}};\n")
    X["fileref"] += (f"\t\t{t['product']} /* {name}.xctest */ = {{isa = PBXFileReference; explicitFileType = wrapper.cfbundle; "
                     f"includeInIndex = 0; path = {name}.xctest; sourceTree = BUILT_PRODUCTS_DIR; }};\n")
    X["sync"] += (f"\t\t{t['syncGroup']} /* {name} */ = {{\n\t\t\tisa = PBXFileSystemSynchronizedRootGroup;\n"
                  f"\t\t\tpath = {name};\n\t\t\tsourceTree = \"<group>\";\n\t\t}};\n")
    X["frameworks"] += phase("frameworks", "PBXFrameworksBuildPhase")
    X["resources"] += phase("resources", "PBXResourcesBuildPhase")
    X["sources"] += phase("sources", "PBXSourcesBuildPhase")
    X["proxy"] += (f"\t\t{t['proxy']} /* PBXContainerItemProxy */ = {{\n\t\t\tisa = PBXContainerItemProxy;\n"
                   f"\t\t\tcontainerPortal = {IDS['project']} /* Project object */;\n\t\t\tproxyType = 1;\n"
                   f"\t\t\tremoteGlobalIDString = {IDS['target']};\n\t\t\tremoteInfo = SkipperFirstAid;\n\t\t}};\n")
    X["dep"] += (f"\t\t{t['dep']} /* PBXTargetDependency */ = {{\n\t\t\tisa = PBXTargetDependency;\n"
                 f"\t\t\ttarget = {IDS['target']} /* SkipperFirstAid */;\n\t\t\ttargetProxy = {t['proxy']} /* PBXContainerItemProxy */;\n\t\t}};\n")
    X["groups"] += f"\t\t\t\t{t['syncGroup']} /* {name} */,\n"
    X["products"] += f"\t\t\t\t{t['product']} /* {name}.xctest */,\n"
    X["targets"] += f"\t\t\t\t{t['target']} /* {name} */,\n"
    X["attrs"] += (f"\t\t\t\t\t{t['target']} = {{\n\t\t\t\t\t\tCreatedOnToolsVersion = 16.0;\n"
                   f"\t\t\t\t\t\tTestTargetID = {IDS['target']};\n\t\t\t\t\t}};\n")
    X["native"] += (f"\t\t{t['target']} /* {name} */ = {{\n\t\t\tisa = PBXNativeTarget;\n"
                    f"\t\t\tbuildConfigurationList = {t['configList']} /* Build configuration list for PBXNativeTarget \"{name}\" */;\n"
                    f"\t\t\tbuildPhases = (\n\t\t\t\t{t['sources']} /* Sources */,\n\t\t\t\t{t['frameworks']} /* Frameworks */,\n"
                    f"\t\t\t\t{t['resources']} /* Resources */,\n\t\t\t);\n\t\t\tbuildRules = (\n\t\t\t);\n"
                    f"\t\t\tdependencies = (\n\t\t\t\t{t['dep']} /* PBXTargetDependency */,\n\t\t\t);\n"
                    f"\t\t\tfileSystemSynchronizedGroups = (\n\t\t\t\t{t['syncGroup']} /* {name} */,\n\t\t\t);\n"
                    f"\t\t\tname = {name};\n\t\t\tpackageProductDependencies = (\n\t\t\t);\n\t\t\tproductName = {name};\n"
                    f"\t\t\tproductReference = {t['product']} /* {name}.xctest */;\n\t\t\tproductType = \"{ptype}\";\n\t\t}};\n")
    for cfg in ("Debug", "Release"):
        X["configs"] += (f"\t\t{t[cfg.lower()]} /* {cfg} */ = {{\n\t\t\tisa = XCBuildConfiguration;\n"
                         f"\t\t\tbuildSettings = {{\n{settings(st)}\n\t\t\t}};\n\t\t\tname = {cfg};\n\t\t}};\n")
    X["lists"] += (f"\t\t{t['configList']} /* Build configuration list for PBXNativeTarget \"{name}\" */ = {{\n"
                   f"\t\t\tisa = XCConfigurationList;\n\t\t\tbuildConfigurations = (\n\t\t\t\t{t['debug']} /* Debug */,\n"
                   f"\t\t\t\t{t['release']} /* Release */,\n\t\t\t);\n\t\t\tdefaultConfigurationIsVisible = 0;\n"
                   f"\t\t\tdefaultConfigurationName = Release;\n\t\t}};\n")

I = IDS
regions = "".join(f"\t\t\t\t{q(l)},\n" for l in LANGS)

pbx = f"""// !$*UTF8*$!
{{
	archiveVersion = 1;
	classes = {{
	}};
	objectVersion = 77;
	objects = {{

/* Begin PBXFileReference section */
		{I['product']} /* SkipperFirstAid.app */ = {{isa = PBXFileReference; explicitFileType = wrapper.application; includeInIndex = 0; path = SkipperFirstAid.app; sourceTree = BUILT_PRODUCTS_DIR; }};
{X['fileref']}/* End PBXFileReference section */

/* Begin PBXFileSystemSynchronizedRootGroup section */
		{I['syncGroup']} /* SkipperFirstAid */ = {{
			isa = PBXFileSystemSynchronizedRootGroup;
			path = SkipperFirstAid;
			sourceTree = "<group>";
		}};
{X['sync']}/* End PBXFileSystemSynchronizedRootGroup section */

/* Begin PBXFrameworksBuildPhase section */
		{I['frameworks']} /* Frameworks */ = {{
			isa = PBXFrameworksBuildPhase;
			buildActionMask = 2147483647;
			files = (
			);
			runOnlyForDeploymentPostprocessing = 0;
		}};
{X['frameworks']}/* End PBXFrameworksBuildPhase section */

/* Begin PBXGroup section */
		{I['mainGroup']} = {{
			isa = PBXGroup;
			children = (
				{I['syncGroup']} /* SkipperFirstAid */,
{X['groups']}				{I['productsGroup']} /* Products */,
			);
			sourceTree = "<group>";
		}};
		{I['productsGroup']} /* Products */ = {{
			isa = PBXGroup;
			children = (
				{I['product']} /* SkipperFirstAid.app */,
{X['products']}			);
			name = Products;
			sourceTree = "<group>";
		}};
/* End PBXGroup section */

/* Begin PBXNativeTarget section */
		{I['target']} /* SkipperFirstAid */ = {{
			isa = PBXNativeTarget;
			buildConfigurationList = {I['targetConfigList']} /* Build configuration list for PBXNativeTarget "SkipperFirstAid" */;
			buildPhases = (
				{I['sources']} /* Sources */,
				{I['frameworks']} /* Frameworks */,
				{I['resources']} /* Resources */,
			);
			buildRules = (
			);
			dependencies = (
			);
			fileSystemSynchronizedGroups = (
				{I['syncGroup']} /* SkipperFirstAid */,
			);
			name = SkipperFirstAid;
			packageProductDependencies = (
			);
			productName = SkipperFirstAid;
			productReference = {I['product']} /* SkipperFirstAid.app */;
			productType = "com.apple.product-type.application";
		}};
{X['native']}/* End PBXNativeTarget section */

/* Begin PBXProject section */
		{I['project']} /* Project object */ = {{
			isa = PBXProject;
			attributes = {{
				BuildIndependentTargetsInParallel = 1;
				LastSwiftUpdateCheck = 1600;
				LastUpgradeCheck = 1600;
				TargetAttributes = {{
					{I['target']} = {{
						CreatedOnToolsVersion = 16.0;
					}};
{X['attrs']}				}};
			}};
			buildConfigurationList = {I['projectConfigList']} /* Build configuration list for PBXProject "SkipperFirstAid" */;
			developmentRegion = en;
			hasScannedForEncodings = 0;
			knownRegions = (
{regions}			);
			mainGroup = {I['mainGroup']};
			minimizedProjectReferenceProxies = 1;
			preferredProjectObjectVersion = 77;
			productRefGroup = {I['productsGroup']} /* Products */;
			projectDirPath = "";
			projectRoot = "";
			targets = (
				{I['target']} /* SkipperFirstAid */,
{X['targets']}			);
		}};
/* End PBXProject section */

/* Begin PBXResourcesBuildPhase section */
		{I['resources']} /* Resources */ = {{
			isa = PBXResourcesBuildPhase;
			buildActionMask = 2147483647;
			files = (
			);
			runOnlyForDeploymentPostprocessing = 0;
		}};
{X['resources']}/* End PBXResourcesBuildPhase section */

/* Begin PBXSourcesBuildPhase section */
		{I['sources']} /* Sources */ = {{
			isa = PBXSourcesBuildPhase;
			buildActionMask = 2147483647;
			files = (
			);
			runOnlyForDeploymentPostprocessing = 0;
		}};
{X['sources']}/* End PBXSourcesBuildPhase section */

/* Begin PBXContainerItemProxy section */
{X['proxy']}/* End PBXContainerItemProxy section */

/* Begin PBXTargetDependency section */
{X['dep']}/* End PBXTargetDependency section */

/* Begin XCBuildConfiguration section */
		{I['projDebug']} /* Debug */ = {{
			isa = XCBuildConfiguration;
			buildSettings = {{
{settings(PROJECT_DEBUG)}
			}};
			name = Debug;
		}};
		{I['projRelease']} /* Release */ = {{
			isa = XCBuildConfiguration;
			buildSettings = {{
{settings(PROJECT_RELEASE)}
			}};
			name = Release;
		}};
		{I['tgtDebug']} /* Debug */ = {{
			isa = XCBuildConfiguration;
			buildSettings = {{
{settings(TARGET)}
			}};
			name = Debug;
		}};
		{I['tgtRelease']} /* Release */ = {{
			isa = XCBuildConfiguration;
			buildSettings = {{
{settings(TARGET)}
			}};
			name = Release;
		}};
{X['configs']}/* End XCBuildConfiguration section */

/* Begin XCConfigurationList section */
		{I['projectConfigList']} /* Build configuration list for PBXProject "SkipperFirstAid" */ = {{
			isa = XCConfigurationList;
			buildConfigurations = (
				{I['projDebug']} /* Debug */,
				{I['projRelease']} /* Release */,
			);
			defaultConfigurationIsVisible = 0;
			defaultConfigurationName = Release;
		}};
		{I['targetConfigList']} /* Build configuration list for PBXNativeTarget "SkipperFirstAid" */ = {{
			isa = XCConfigurationList;
			buildConfigurations = (
				{I['tgtDebug']} /* Debug */,
				{I['tgtRelease']} /* Release */,
			);
			defaultConfigurationIsVisible = 0;
			defaultConfigurationName = Release;
		}};
{X['lists']}/* End XCConfigurationList section */
	}};
	rootObject = {I['project']} /* Project object */;
}}
"""

path = os.path.join(ROOT, "SkipperFirstAid.xcodeproj", "project.pbxproj")
os.makedirs(os.path.dirname(path), exist_ok=True)
with open(path, "w") as f:
    f.write(pbx)
print("wrote", path)
