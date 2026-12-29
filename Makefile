# Makefile
TARGET := iphone:clang:latest:15.0
ARCHS = arm64
THEOS_PACKAGE_SCHEME = rootless
DEBUG = 0
FINALPACKAGE = 1
FOR_RELEASE = 1
IGNORE_WARNINGS = 1

THEOS ?= $(HOME)/theos

include $(THEOS)/makefiles/common.mk

TWEAK_NAME = metalchams

metalchams_FILES = Tweak.mm
metalchams_FRAMEWORKS = UIKit Foundation Metal MetalKit
metalchams_CFLAGS = -fobjc-arc -fmodules -Wno-deprecated-declarations -Wno-unused-variable -w -fvisibility=hidden

include $(THEOS_MAKE_PATH)/tweak.mk
