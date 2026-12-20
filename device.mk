# Device configuration for RE647C
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

PRODUCT_CHARACTERISTICS := default
PRODUCT_AAPT_CONFIG := normal large xlarge
PRODUCT_AAPT_PREF_CONFIG := xxhdpi

DEVICE_PACKAGE_OVERLAYS += $(LOCAL_PATH)/overlay

PRODUCT_PROPERTY_OVERRIDES += \
    ro.product.board=ums9230_dhaka \
    ro.board.platform=ums9230 \
    ro.boot.hardware=ums9230_dhaka

PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/manifest.xml:vendor/etc/vintf/manifest.xml \
    $(LOCAL_PATH)/compatibility_matrix.xml:vendor/etc/vintf/compatibility_matrix.xml \
    $(LOCAL_PATH)/manifest_odm.xml:odm/etc/vintf/manifest.xml \
    $(LOCAL_PATH)/selinux/vendor/plat_pub_versioned.cil:vendor/etc/selinux/plat_pub_versioned.cil \
    $(LOCAL_PATH)/selinux/vendor/plat_sepolicy_vers.txt:vendor/etc/selinux/plat_sepolicy_vers.txt \
    $(LOCAL_PATH)/selinux/vendor/selinux_denial_metadata:vendor/etc/selinux/selinux_denial_metadata \
    $(LOCAL_PATH)/selinux/vendor/vendor_file_contexts:vendor/etc/selinux/vendor_file_contexts \
    $(LOCAL_PATH)/selinux/vendor/vendor_hwservice_contexts:vendor/etc/selinux/vendor_hwservice_contexts \
    $(LOCAL_PATH)/selinux/vendor/vendor_mac_permissions.xml:vendor/etc/selinux/vendor_mac_permissions.xml \
    $(LOCAL_PATH)/selinux/vendor/vendor_property_contexts:vendor/etc/selinux/vendor_property_contexts \
    $(LOCAL_PATH)/selinux/vendor/vendor_seapp_contexts:vendor/etc/selinux/vendor_seapp_contexts \
    $(LOCAL_PATH)/selinux/vendor/vendor_sepolicy.cil:vendor/etc/selinux/vendor_sepolicy.cil \
    $(LOCAL_PATH)/selinux/vendor/vendor_service_contexts:vendor/etc/selinux/vendor_service_contexts \
    $(LOCAL_PATH)/selinux/vendor/vndservice_contexts:vendor/etc/selinux/vndservice_contexts \
    $(LOCAL_PATH)/selinux/odm/odm_file_contexts:odm/etc/selinux/odm_file_contexts \
    $(LOCAL_PATH)/selinux/odm/odm_hwservice_contexts:odm/etc/selinux/odm_hwservice_contexts \
    $(LOCAL_PATH)/selinux/odm/odm_mac_permissions.xml:odm/etc/selinux/odm_mac_permissions.xml \
    $(LOCAL_PATH)/selinux/odm/odm_property_contexts:odm/etc/selinux/odm_property_contexts \
    $(LOCAL_PATH)/selinux/odm/odm_seapp_contexts:odm/etc/selinux/odm_seapp_contexts \
    $(LOCAL_PATH)/selinux/odm/odm_sepolicy.cil:odm/etc/selinux/odm_sepolicy.cil \
    $(LOCAL_PATH)/selinux/odm/precompiled_sepolicy:odm/etc/selinux/precompiled_sepolicy \
    $(LOCAL_PATH)/selinux/odm/precompiled_sepolicy.plat_sepolicy_and_mapping.sha256:odm/etc/selinux/precompiled_sepolicy.plat_sepolicy_and_mapping.sha256 \
    $(LOCAL_PATH)/selinux/odm/precompiled_sepolicy.product_sepolicy_and_mapping.sha256:odm/etc/selinux/precompiled_sepolicy.product_sepolicy_and_mapping.sha256 \
    $(LOCAL_PATH)/selinux/odm/precompiled_sepolicy.system_ext_sepolicy_and_mapping.sha256:odm/etc/selinux/precompiled_sepolicy.system_ext_sepolicy_and_mapping.sha256 \
    $(LOCAL_PATH)/audio/audio_policy_configuration.xml:vendor/etc/audio_policy_configuration.xml \
    $(LOCAL_PATH)/audio/primary_audio_policy_configuration.xml:vendor/etc/primary_audio_policy_configuration.xml \
    $(LOCAL_PATH)/audio/audio_policy_volumes.xml:vendor/etc/audio_policy_volumes.xml \
    $(LOCAL_PATH)/audio/audio_policy_engine_configuration.xml:vendor/etc/audio_policy_engine_configuration.xml \
    $(LOCAL_PATH)/audio/audio_platform_config.xml:vendor/etc/audio_platform_config.xml \
    $(LOCAL_PATH)/audio/bluetooth_audio_policy_configuration.xml:vendor/etc/bluetooth_audio_policy_configuration.xml \
    $(LOCAL_PATH)/audio/media_codecs.xml:vendor/etc/media_codecs.xml \
    $(LOCAL_PATH)/audio/media_codecs_performance.xml:vendor/etc/media_codecs_performance.xml \
    $(LOCAL_PATH)/audio/media_profiles_v1.xml:vendor/etc/media_profiles_v1.xml \
    $(LOCAL_PATH)/power/power_adpf_config.xml:vendor/etc/power_adpf_config.xml \
    $(LOCAL_PATH)/power/power_scene_config.xml:vendor/etc/power_scene_config.xml \
    $(LOCAL_PATH)/power/task_profiles.json:vendor/etc/task_profiles.json \
    $(LOCAL_PATH)/wifi/wifi/wpa_supplicant_overlay.conf:vendor/etc/wifi/wpa_supplicant_overlay.conf \
    $(LOCAL_PATH)/wifi/wifi/p2p_supplicant_overlay.conf:vendor/etc/wifi/p2p_supplicant_overlay.conf \
    $(LOCAL_PATH)/wifi/wifi/vendor_hals/unisoc_wifi_hal_arm64.xml:vendor/etc/wifi/vendor_hals/unisoc_wifi_hal_arm64.xml \
    $(LOCAL_PATH)/bluetooth/bluetooth_audio_policy_configuration_disable_offload.xml:vendor/etc/bluetooth_audio_policy_configuration_disable_offload.xml \
    $(LOCAL_PATH)/display/displayconfig/display_id_4619827259835644672.xml:vendor/etc/displayconfig/display_id_4619827259835644672.xml \
    $(LOCAL_PATH)/rootdir/etc/fstab.ums9230_dhaka:root/fstab.ums9230_dhaka \
    $(LOCAL_PATH)/rootdir/etc/fstab.ums9230_dhaka:first_stage_ramdisk/fstab.ums9230_dhaka \
    $(LOCAL_PATH)/rootdir/etc/ueventd.ums9230_dhaka.rc:root/ueventd.ums9230_dhaka.rc \
    $(LOCAL_PATH)/rootdir/etc/init.recovery.common.rc:root/init.recovery.common.rc

