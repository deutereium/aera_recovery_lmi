# AERA Recovery for POCO F2 Pro (lmi)

AERA Recovery (Android 16) device tree for the POCO F2 Pro / Redmi K30 Pro (`lmi` / `lmipro`), with a GitHub Actions build workflow.

## Device

- SoC: Qualcomm SM8250 (kona), Adreno 650
- Architecture: arm64 + arm
- A-only, dynamic partitions
- FBE v2 (fscrypt policy 2), keymaster 4.1
- Kernel: E404 `RE404-POCO_F2-R15.zip`, installed as `prebuilt/kernel`, `prebuilt/dtb/lmi.dtb` and `prebuilt/dtbo.img`
- Recovery WLAN uses the built-in QCA6390 CNSS2 stack with lmi vendor blobs and `/dev/ipa` initialization

## Build

Run the `Build AERA for lmi` workflow manually from the Actions tab. Defaults use the latest E404 R15 non-BPF kernel; override `kernel_zip_url` and `kernel_zip_sha256` for another release.

## Output

- Image: `AERA-R1.0-Alpha-Unofficial-lmi.img`
- Artifact: `AERA-lmi-<run_number>`
- Flash to the recovery partition with fastboot.
