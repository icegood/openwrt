#
# Copyright (C) 2006-2020 OpenWrt.org
#
# This is free software, licensed under the GNU General Public License v2.
# See /LICENSE for more information.
#
include $(TOPDIR)/rules.mk

PKG_NAME:=firmware-utils
PKG_RELEASE:=1

PKG_SOURCE_PROTO:=git
PKG_SOURCE_URL=$(ICE_GIT)/firmware-utils.git
PKG_SOURCE_DATE:=2026-02-08
PKG_SOURCE_VERSION:=b8700d1607e4f288c7b11aee5c1650036325015b
PKG_MIRROR_HASH:=14fd7139df06cef63931595996718e2409a16823da6b5457ecfea6c0c956c5dd

include $(INCLUDE_DIR)/host-build.mk
include $(INCLUDE_DIR)/cmake.mk

$(eval $(call HostBuild))
