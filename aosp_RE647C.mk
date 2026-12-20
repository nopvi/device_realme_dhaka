$(call inherit-product, $(SRC_TARGET_DIR)/product/aosp_base_telephony.mk)
$(call inherit-product, vendor/realme/RE647C/RE647C-vendor.mk)
$(call inherit-product, $(LOCAL_PATH)/device.mk)

PRODUCT_BRAND := realme
PRODUCT_DEVICE := RE647C
PRODUCT_MANUFACTURER := realme
PRODUCT_MODEL := RMX5388
PRODUCT_NAME := aosp_RE647C

PRODUCT_GMS_CLIENTID_BASE := android-realme
BUILD_FINGERPRINT := realme/RMX5388/RE647C:16/BP2A.250605.031.A3/V.R4T2.1785124159:user/release-keys
