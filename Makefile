TARGET = iphone:clang:16.5:14.0
ARCHS = arm64

export DEBUG = 0
INSTALL_TARGET_PROCESSES = WeChat
PACKAGE_VERSION = 1.1.1
TWEAK_NAME = WCVoiceSearchBeta

WCVoiceSearchBeta_CFLAGS = -fobjc-arc -Oz -Wno-arc-performSelector-leaks
WCVoiceSearchBeta_FILES = Tweak.x
WCVoiceSearchBeta_FRAMEWORKS = Foundation CoreFoundation
WCVoiceSearchBeta_LDFLAGS = -fuse-ld=$(THEOS)/toolchain/linux/iphone/bin/ld -Wl,-no_fixup_chains
WCVoiceSearchBeta_LDFLAGS += -install_name @rpath/WCVoiceSearchBeta.dylib
WCVoiceSearchBeta_LDFLAGS += -Wl,-rpath,@executable_path
WCVoiceSearchBeta_LDFLAGS += -Wl,-rpath,@loader_path
WCVoiceSearchBeta_LDFLAGS += -Wl,-rpath,@executable_path/Frameworks
WCVoiceSearchBeta_LDFLAGS += -Wl,-rpath,@loader_path/Frameworks

include $(THEOS)/makefiles/common.mk
include $(THEOS_MAKE_PATH)/tweak.mk
