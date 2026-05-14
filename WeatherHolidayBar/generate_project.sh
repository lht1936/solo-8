#!/bin/bash
# WeatherHolidayBar - macOS 菜单栏天气和节假日应用
# 项目生成脚本

set -e

PROJECT_NAME="WeatherHolidayBar"
BUNDLE_ID="com.weatherholidaybar"
MACOS_VERSION="14.0"

echo "正在生成 Xcode 项目..."

mkdir -p "${PROJECT_NAME}.xcodeproj"

cat > "${PROJECT_NAME}.xcodeproj/project.pbxproj" << 'PBXEOF'
// !$*UTF8*$!
{
	archiveVersion = 1;
	classes = {
	};
	objectVersion = 56;
	objects = {
		089C165CFE840E0CC02AAC07 /* Project object */ = {
			isa = PBXProject;
			attributes = {
				LastSwiftUpdateCheck = 1500;
				LastUpgradeCheck = 1500;
			};
			buildConfigurationList = 1DEB922208733DC00010E9CD /* Build configuration list for PBXProject "WeatherHolidayBar" */;
			compatibilityVersion = "Xcode 14.0";
			developmentRegion = en;
			hasScannedForEncodings = 0;
			knownRegions = (
				en,
				Base,
			);
			mainGroup = 089C165DFE840E0CC02AAC07;
			productRefGroup = 089C1668FE840E0CC02AAC07 /* Products */;
			projectDirPath = "";
			projectRoot = "";
			targets = (
				8D1107260486CEB800E47090 /* WeatherHolidayBar */,
			);
		};
		089C165DFE840E0CC02AAC07 = {
			isa = PBXGroup;
			children = (
				08FB7793FE84155DC02AAC07 /* WeatherHolidayBar */,
				089C1668FE840E0CC02AAC07 /* Products */,
			);
			sourceTree = "<group>";
		};
		089C1668FE840E0CC02AAC07 /* Products */ = {
			isa = PBXGroup;
			children = (
				8D1107270486CEB800E47090 /* WeatherHolidayBar.app */,
			);
			name = Products;
			sourceTree = "<group>";
		};
		08FB7793FE84155DC02AAC07 /* WeatherHolidayBar */ = {
			isa = PBXGroup;
			children = (
				08FB7799FE84155DC02AAC07 /* main.swift */,
				08FB7794FE84155DC02AAC07 /* AppDelegate.swift */,
				08FB7795FE84155DC02AAC07 /* ContentView.swift */,
				08FB7796FE84155DC02AAC07 /* WeatherManager.swift */,
				08FB7797FE84155DC02AAC07 /* HolidayManager.swift */,
				08FB7798FE84155DC02AAC07 /* Info.plist */,
			);
			path = WeatherHolidayBar;
			sourceTree = "<group>";
		};
		08FB7799FE84155DC02AAC07 /* main.swift */ = {isa = PBXFileReference; fileEncoding = 4; lastKnownFileType = sourcecode.swift; path = main.swift; sourceTree = "<group>"; };
		08FB7794FE84155DC02AAC07 /* AppDelegate.swift */ = {isa = PBXFileReference; fileEncoding = 4; lastKnownFileType = sourcecode.swift; path = AppDelegate.swift; sourceTree = "<group>"; };
		08FB7795FE84155DC02AAC07 /* ContentView.swift */ = {isa = PBXFileReference; fileEncoding = 4; lastKnownFileType = sourcecode.swift; path = ContentView.swift; sourceTree = "<group>"; };
		08FB7796FE84155DC02AAC07 /* WeatherManager.swift */ = {isa = PBXFileReference; fileEncoding = 4; lastKnownFileType = sourcecode.swift; path = WeatherManager.swift; sourceTree = "<group>"; };
		08FB7797FE84155DC02AAC07 /* HolidayManager.swift */ = {isa = PBXFileReference; fileEncoding = 4; lastKnownFileType = sourcecode.swift; path = HolidayManager.swift; sourceTree = "<group>"; };
		08FB7798FE84155DC02AAC07 /* Info.plist */ = {isa = PBXFileReference; fileEncoding = 4; lastKnownFileType = text.plist.xml; path = Info.plist; sourceTree = "<group>"; };
		8D1107260486CEB800E47090 /* WeatherHolidayBar */ = {
			isa = PBXNativeTarget;
			buildConfigurationList = C01FCF4E08A954540052EA46 /* Build configuration list for PBXNativeTarget "WeatherHolidayBar" */;
			buildPhases = (
				8D11072C0486CEB800E47090 /* Sources */,
				8D11072D0486CEB800E47090 /* Frameworks */,
				8D11072E0486CEB800E47090 /* Resources */,
			);
			buildRules = (
			);
			dependencies = (
			);
			name = WeatherHolidayBar;
			productName = WeatherHolidayBar;
			productReference = 8D1107270486CEB800E47090 /* WeatherHolidayBar.app */;
			productType = "com.apple.product-type.application";
		};
		8D1107270486CEB800E47090 /* WeatherHolidayBar.app */ = {isa = PBXFileReference; explicitFileType = wrapper.application; includeInIndex = 0; path = WeatherHolidayBar.app; sourceTree = BUILT_PRODUCTS_DIR; };
		8D11072C0486CEB800E47090 /* Sources */ = {
			isa = PBXSourcesBuildPhase;
			buildActionMask = 2147483647;
			files = (
				08FB77A9FE84155DC02AAC07 /* main.swift in Sources */,
				08FB77A4FE84155DC02AAC07 /* AppDelegate.swift in Sources */,
				08FB77A5FE84155DC02AAC07 /* ContentView.swift in Sources */,
				08FB77A6FE84155DC02AAC07 /* WeatherManager.swift in Sources */,
				08FB77A7FE84155DC02AAC07 /* HolidayManager.swift in Sources */,
			);
			runOnlyForDeploymentPostprocessing = 0;
		};
		8D11072D0486CEB800E47090 /* Frameworks */ = {
			isa = PBXFrameworksBuildPhase;
			buildActionMask = 2147483647;
			files = (
			);
			runOnlyForDeploymentPostprocessing = 0;
		};
		8D11072E0486CEB800E47090 /* Resources */ = {
			isa = PBXResourcesBuildPhase;
			buildActionMask = 2147483647;
			files = (
				08FB77A8FE84155DC02AAC07 /* Info.plist in Resources */,
			);
			runOnlyForDeploymentPostprocessing = 0;
		};
		08FB77A9FE84155DC02AAC07 /* main.swift in Sources */ = {isa = PBXBuildFile; fileRef = 08FB7799FE84155DC02AAC07 /* main.swift */; };
		08FB77A4FE84155DC02AAC07 /* AppDelegate.swift in Sources */ = {isa = PBXBuildFile; fileRef = 08FB7794FE84155DC02AAC07 /* AppDelegate.swift */; };
		08FB77A5FE84155DC02AAC07 /* ContentView.swift in Sources */ = {isa = PBXBuildFile; fileRef = 08FB7795FE84155DC02AAC07 /* ContentView.swift */; };
		08FB77A6FE84155DC02AAC07 /* WeatherManager.swift in Sources */ = {isa = PBXBuildFile; fileRef = 08FB7796FE84155DC02AAC07 /* WeatherManager.swift */; };
		08FB77A7FE84155DC02AAC07 /* HolidayManager.swift in Sources */ = {isa = PBXBuildFile; fileRef = 08FB7797FE84155DC02AAC07 /* HolidayManager.swift */; };
		08FB77A8FE84155DC02AAC07 /* Info.plist in Resources */ = {isa = PBXBuildFile; fileRef = 08FB7798FE84155DC02AAC07 /* Info.plist */; };
		C01FCF4F08A954540052EA46 /* Debug */ = {
			isa = XCBuildConfiguration;
			buildSettings = {
				ASSETCATALOG_COMPILER_APPICON_NAME = AppIcon;
				CLANG_ENABLE_MODULES = YES;
				INFOPLIST_FILE = WeatherHolidayBar/Info.plist;
				LD_RUNPATH_SEARCH_PATHS = (
					"$(inherited)",
					"@executable_path/../Frameworks",
				);
				MACOSX_DEPLOYMENT_TARGET = 14.0;
				PRODUCT_BUNDLE_IDENTIFIER = com.weatherholidaybar;
				PRODUCT_NAME = "$(TARGET_NAME)";
				SWIFT_VERSION = 5.0;
			};
			name = Debug;
		};
		C01FCF5008A954540052EA46 /* Release */ = {
			isa = XCBuildConfiguration;
			buildSettings = {
				ASSETCATALOG_COMPILER_APPICON_NAME = AppIcon;
				CLANG_ENABLE_MODULES = YES;
				INFOPLIST_FILE = WeatherHolidayBar/Info.plist;
				LD_RUNPATH_SEARCH_PATHS = (
					"$(inherited)",
					"@executable_path/../Frameworks",
				);
				MACOSX_DEPLOYMENT_TARGET = 14.0;
				PRODUCT_BUNDLE_IDENTIFIER = com.weatherholidaybar;
				PRODUCT_NAME = "$(TARGET_NAME)";
				SWIFT_VERSION = 5.0;
			};
			name = Release;
		};
		C01FCF4E08A954540052EA46 /* Build configuration list for PBXNativeTarget "WeatherHolidayBar" */ = {
			isa = XCConfigurationList;
			buildConfigurations = (
				C01FCF4F08A954540052EA46 /* Debug */,
				C01FCF5008A954540052EA46 /* Release */,
			);
			defaultConfigurationIsVisible = 0;
			defaultConfigurationName = Release;
		};
		1DEB922308733DC00010E9CD /* Debug */ = {
			isa = XCBuildConfiguration;
			buildSettings = {
				ALWAYS_SEARCH_USER_PATHS = NO;
				CLANG_ANALYZER_NONNULL = YES;
				CLANG_ANALYZER_NUMBER_OBJECT_CONVERSION = YES_AGGRESSIVE;
				CLANG_CXX_LANGUAGE_STANDARD = "gnu++20";
				CLANG_ENABLE_MODULES = YES;
				CLANG_ENABLE_OBJC_ARC = YES;
				CLANG_ENABLE_OBJC_WEAK = YES;
				CLANG_WARN_BLOCK_CAPTURE_AUTORELEASING = YES;
				CLANG_WARN_BOOL_CONVERSION = YES;
				CLANG_WARN_COMMA = YES;
				CLANG_WARN_CONSTANT_CONVERSION = YES;
				CLANG_WARN_DEPRECATED_OBJC_IMPLEMENTATIONS = YES;
				CLANG_WARN_DIRECT_OBJC_ISA_USAGE = YES_ERROR;
				CLANG_WARN_DOCUMENTATION_COMMENTS = YES;
				CLANG_WARN_EMPTY_BODY = YES;
				CLANG_WARN_ENUM_CONVERSION = YES;
				CLANG_WARN_INFINITE_RECURSION = YES;
				CLANG_WARN_INT_CONVERSION = YES;
				CLANG_WARN_NON_LITERAL_NULL_CONVERSION = YES;
				CLANG_WARN_OBJC_IMPLICIT_RETAIN_SELF = YES;
				CLANG_WARN_OBJC_LITERAL_CONVERSION = YES;
				CLANG_WARN_OBJC_ROOT_CLASS = YES_ERROR;
				CLANG_WARN_QUOTED_INCLUDE_IN_FRAMEWORK_HEADER = YES;
				CLANG_WARN_RANGE_LOOP_ANALYSIS = YES;
				CLANG_WARN_STRICT_PROTOTYPES = YES;
				CLANG_WARN_SUSPICIOUS_MOVE = YES;
				CLANG_WARN_UNGUARDED_AVAILABILITY = YES_AGGRESSIVE;
				CLANG_WARN_UNREACHABLE_CODE = YES;
				CLANG_WARN__DUPLICATE_METHOD_MATCH = YES;
				COPY_PHASE_STRIP = NO;
				DEBUG_INFORMATION_FORMAT = dwarf;
				ENABLE_STRICT_OBJC_MSGSEND = YES;
				ENABLE_TESTABILITY = YES;
				GCC_C_LANGUAGE_STANDARD = gnu17;
				GCC_DYNAMIC_NO_PIC = NO;
				GCC_NO_COMMON_BLOCKS = YES;
				GCC_OPTIMIZATION_LEVEL = 0;
				GCC_PREPROCESSOR_DEFINITIONS = (
					"DEBUG=1",
					"$(inherited)",
				);
				GCC_WARN_64_TO_32_BIT_CONVERSION = YES;
				GCC_WARN_ABOUT_RETURN_TYPE = YES_ERROR;
				GCC_WARN_UNDECLARED_SELECTOR = YES;
				GCC_WARN_UNINITIALIZED_AUTOS = YES_AGGRESSIVE;
				GCC_WARN_UNUSED_FUNCTION = YES;
				GCC_WARN_UNUSED_VARIABLE = YES;
				MACOSX_DEPLOYMENT_TARGET = 14.0;
				MTL_ENABLE_DEBUG_INFO = INCLUDE_SOURCE;
				MTL_FAST_MATH = YES;
				ONLY_ACTIVE_ARCH = YES;
				SDKROOT = macosx;
				SWIFT_ACTIVE_COMPILATION_CONDITIONS = DEBUG;
				SWIFT_OPTIMIZATION_LEVEL = "-Onone";
			};
			name = Debug;
		};
		1DEB922408733DC00010E9CD /* Release */ = {
			isa = XCBuildConfiguration;
			buildSettings = {
				ALWAYS_SEARCH_USER_PATHS = NO;
				CLANG_ANALYZER_NONNULL = YES;
				CLANG_ANALYZER_NUMBER_OBJECT_CONVERSION = YES_AGGRESSIVE;
				CLANG_CXX_LANGUAGE_STANDARD = "gnu++20";
				CLANG_ENABLE_MODULES = YES;
				CLANG_ENABLE_OBJC_ARC = YES;
				CLANG_ENABLE_OBJC_WEAK = YES;
				CLANG_WARN_BLOCK_CAPTURE_AUTORELEASING = YES;
				CLANG_WARN_BOOL_CONVERSION = YES;
				CLANG_WARN_COMMA = YES;
				CLANG_WARN_CONSTANT_CONVERSION = YES;
				CLANG_WARN_DEPRECATED_OBJC_IMPLEMENTATIONS = YES;
				CLANG_WARN_DIRECT_OBJC_ISA_USAGE = YES_ERROR;
				CLANG_WARN_DOCUMENTATION_COMMENTS = YES;
				CLANG_WARN_EMPTY_BODY = YES;
				CLANG_WARN_ENUM_CONVERSION = YES;
				CLANG_WARN_INFINITE_RECURSION = YES;
				CLANG_WARN_INT_CONVERSION = YES;
				CLANG_WARN_NON_LITERAL_NULL_CONVERSION = YES;
				CLANG_WARN_OBJC_IMPLICIT_RETAIN_SELF = YES;
				CLANG_WARN_OBJC_LITERAL_CONVERSION = YES;
				CLANG_WARN_OBJC_ROOT_CLASS = YES_ERROR;
				CLANG_WARN_QUOTED_INCLUDE_IN_FRAMEWORK_HEADER = YES;
				CLANG_WARN_RANGE_LOOP_ANALYSIS = YES;
				CLANG_WARN_STRICT_PROTOTYPES = YES;
				CLANG_WARN_SUSPICIOUS_MOVE = YES;
				CLANG_WARN_UNGUARDED_AVAILABILITY = YES_AGGRESSIVE;
				CLANG_WARN_UNREACHABLE_CODE = YES;
				CLANG_WARN__DUPLICATE_METHOD_MATCH = YES;
				COPY_PHASE_STRIP = NO;
				DEBUG_INFORMATION_FORMAT = "dwarf-with-dsym";
				ENABLE_NS_ASSERTIONS = NO;
				ENABLE_STRICT_OBJC_MSGSEND = YES;
				GCC_C_LANGUAGE_STANDARD = gnu17;
				GCC_NO_COMMON_BLOCKS = YES;
				GCC_WARN_64_TO_32_BIT_CONVERSION = YES;
				GCC_WARN_ABOUT_RETURN_TYPE = YES_ERROR;
				GCC_WARN_UNDECLARED_SELECTOR = YES;
				GCC_WARN_UNINITIALIZED_AUTOS = YES_AGGRESSIVE;
				GCC_WARN_UNUSED_FUNCTION = YES;
				GCC_WARN_UNUSED_VARIABLE = YES;
				MACOSX_DEPLOYMENT_TARGET = 14.0;
				MTL_ENABLE_DEBUG_INFO = NO;
				MTL_FAST_MATH = YES;
				SDKROOT = macosx;
				SWIFT_COMPILATION_MODE = wholemodule;
				SWIFT_OPTIMIZATION_LEVEL = "-O";
			};
			name = Release;
		};
		1DEB922208733DC00010E9CD /* Build configuration list for PBXProject "WeatherHolidayBar" */ = {
			isa = XCConfigurationList;
			buildConfigurations = (
				1DEB922308733DC00010E9CD /* Debug */,
				1DEB922408733DC00010E9CD /* Release */,
			);
			defaultConfigurationIsVisible = 0;
			defaultConfigurationName = Release;
		};
	};
	rootObject = 089C165CFE840E0CC02AAC07;
}
PBXEOF

echo "Xcode project generated successfully!"
echo "Open WeatherHolidayBar.xcodeproj in Xcode to build and run."
