#!/system/bin/sh
# Set device props for the lmi family variants.

load_lmi()
{
    resetprop "ro.product.name" "lmi"
    resetprop "ro.product.model" "POCO F2 Pro"
}

load_lmi_cn()
{
    resetprop "ro.product.name" "lmi"
    resetprop "ro.product.model" "Redmi K30 Pro"
}

load_lmipro()
{
    resetprop "ro.product.name" "lmi"
    resetprop "ro.product.model" "Redmi K30 Pro Zoom Edition"
}

variant=$(getprop ro.boot.hwc)
sku=$(getprop ro.boot.product.hardware.sku)
echo "$variant/$sku"

case "$variant:$sku" in
    "CN:pro")
        load_lmipro
        ;;
    "CN:"*)
        load_lmi_cn
        ;;
    *)
        load_lmi
        ;;
esac

exit 0
