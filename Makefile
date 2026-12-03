TARGET := iphone:clang:latest:14.0
ARCHS = arm64
include $(THEOS)/makefiles/common.mk

LIBRARY_NAME = FilePickerFix2
FilePickerFix2_FILES = Tweak.x
FilePickerFix2_CFLAGS = -fobjc-arc -Wno-deprecated-declarations -Wno-error
FilePickerFix2_LDFLAGS = -Wl,-not_for_dyld_shared_cache
FilePickerFix2_FRAMEWORKS = UIKit UniformTypeIdentifiers

include $(THEOS_MAKE_PATH)/library.mk
