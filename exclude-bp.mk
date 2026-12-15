# Marvel is a standalone product; keep its private modules out of other builds.
ifneq ($(TARGET_PRODUCT),lineage_marvel)
PRODUCT_SOURCE_ROOT_DIRS += -device/motorola/marvel -vendor/motorola/marvel
endif
