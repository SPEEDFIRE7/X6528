#
# Copyright (C) 2024 The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

# Inherit some common Lineage stuff.
$(call inherit-product, vendor/lineage/config/common_full_phone.mk)

# Inherit from X6528 device
$(call inherit-product, device/infinix/X6528/device.mk)

PRODUCT_DEVICE := X6528
PRODUCT_NAME := lineage_X6528
PRODUCT_BRAND := Infinix
PRODUCT_MODEL := Infinix X6528
PRODUCT_MANUFACTURER := INFINIX

PRODUCT_GMS_CLIENTID_BASE := android-transsion

PRODUCT_BUILD_PROP_OVERRIDES += \
    PRIVATE_BUILD_DESC="X6528-OP-user 13 TP1A.220624.014 585 release-keys" \
    TARGET_DEVICE=Infinix-X6528 \
    PRODUCT_NAME=X6528-OP

BUILD_FINGERPRINT := Infinix/X6528-OP/Infinix-X6528:13/TP1A.220624.014/585:user/release-keys
