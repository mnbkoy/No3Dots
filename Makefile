THEOS_PACKAGE_SCHEME = rootless
TARGET := iphone:clang:latest:15.0
INSTALL_TARGET_PROCESSES = SpringBoard

include $(THEOS)/makefiles/common.mk

TWEAK_NAME = No3Dots

No3Dots_FILES = Tweak.x
No3Dots_CFLAGS = -fobjc-arc

include $(THEOS_MAKE_PATH)/tweak.mk
