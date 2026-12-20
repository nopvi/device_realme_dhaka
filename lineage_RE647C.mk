$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)
$(call inherit-product, vendor/lineage/config/common_full_phone.mk)
$(call inherit-product, vendor/realme/RE647C/RE647C-vendor.mk)
$(call inherit-product, $(LOCAL_PATH)/device.mk)

PRODUCT_BRAND := realme
PRODUCT_DEVICE := RE647C
PRODUCT_MANUFACTURER := realme
PRODUCT_MODEL := RMX5388
PRODUCT_NAME := lineage_RE647C

PRODUCT_GMS_CLIENTID_BASE := android-realme
TARGET_VENDOR := realme
TARGET_VENDOR_PRODUCT_NAME := RE647C
BUILD_FINGERPRINT := realme/RMX5388/RE647C:16/BP2A.250605.031.A3/V.R4T2.1785124159:user/release-keys
PRODUCT_BUILD_PROP_OVERRIDES += PRIVATE_BUILD_DESC="ums9230_dhaka-user 13 TP1A.220624.014 4 release-keys"
