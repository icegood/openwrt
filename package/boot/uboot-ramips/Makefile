include $(TOPDIR)/rules.mk
include $(INCLUDE_DIR)/kernel.mk

PKG_VERSION:=2026.07
PKG_SOURCE_PROTO:=git
PKG_SOURCE_URL:=$(ICE_GIT)/u-boot.git
PKG_SOURCE_VERSION:=master_dir620_revA1
PKG_MIRROR_HASH:=skip

UBOOT_USE_INTREE_DTC:=1

include $(INCLUDE_DIR)/u-boot.mk
include $(INCLUDE_DIR)/package.mk
include $(INCLUDE_DIR)/host-build.mk

define U-Boot/Default
  BUILD_TARGET:=ramips
  BUILD_SUBTARGET:=rt305x
  UBOOT_CONFIG:=dir-620
  BUILD_DEVICES:=dlink_dir-620-a1
endef

define U-Boot/dir-620
  NAME:=D-Link DIR-620 A1 (RT3052, NOR flash)
  BUILD_DEVICES:=
  DEFAULT:=y if (TARGET_ramips_rt305x_DEVICE_dlink_dir-620-a1 && !DIR620_TEST_LAYOUT)
  UBOOT_IMAGE:=u-boot-dir620-flash.bin
  UBOOT_CUSTOMIZE_CONFIG := \
	--disable DIR620_PROFILE_TEST \
	--enable DIR620_PROFILE_PROD
endef

define U-Boot/dir-620-test
  NAME:=D-Link DIR-620 A1 TEST (SPL base 0x50000, firmware base 0x80000)
  BUILD_DEVICES:=
  DEFAULT:=y if (TARGET_ramips_rt305x_DEVICE_dlink_dir-620-a1 && DIR620_TEST_LAYOUT)
  UBOOT_IMAGE:=u-boot-dir620-test-flash.bin
  UBOOT_CUSTOMIZE_CONFIG := \
	--disable DIR620_PROFILE_PROD \
	--enable DIR620_PROFILE_TEST
endef

UBOOT_TARGETS := dir-620 dir-620-test

$(eval $(call BuildPackage/U-Boot))
