# `firmware/valhall-1691526.wa` provenance

`valhall-1691526.wa` is a 440-byte binary workaround blob for the Arm Mali
Valhall dummy-job workaround.  The in-tree Mali driver identifies it as
`DUMMY_JOB_WA_BINARY_NAME` and, when the blob is missing, directs users to the
Arm Mali DDK Valhall Release Notes (part DC-06002) or Arm support.

The file has no source text, SPDX identifier, copyright notice, or grant of
redistribution in this checkout.  Its binary format and the fact that similar
copies appear in vendor firmware packages do not establish a license for this
project.  A third-party package containing the same blob is not, by itself,
proof that we may redistribute it.

For that reason the blob is intentionally not committed.  It is ignored by
`firmware/.gitignore` and must be supplied separately from an authorized
vendor/device firmware package, or replaced only after obtaining explicit
redistribution permission from the rights holder.  The kernel source remains
buildable without committing this opaque firmware; the Mali workaround will
report the firmware as missing on hardware that requires it.

## A125M hardware check

The connected SM-A125M was queried over USB on 2026-12-27.  It reports
`ro.hardware=mt6765` and SurfaceFlinger identifies the active renderer as
`Imagination Technologies, PowerVR Rogue GE8320`.  This is not an Arm Mali
Valhall GPU, so this Valhall workaround is not applicable to the A125M device.
