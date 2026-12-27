# `scripts/dtc/ufdt_apply_overlay` provenance

The file that appeared at `scripts/dtc/ufdt_apply_overlay` is a prebuilt,
statically linked host executable.  Its embedded debug information identifies
the following Android Open Source Project sources:

```
system/libufdt/tests/src/ufdt_overlay_test_app.c
system/libufdt/tests/src/util.c
system/libufdt/ufdt_overlay.c
system/libufdt/ufdt_convert.c
system/libufdt/ufdt_node.c
system/libufdt/ufdt_node_pool.c
system/libufdt/ufdt_prop_dict.c
system/libufdt/sysdeps/libufdt_sysdeps_posix.c
external/dtc/libfdt/...
```

The upstream project is the AOSP `platform/system/libufdt` repository:

- https://android.googlesource.com/platform/system/libufdt/

AOSP marks the libufdt sources and the `ufdt_apply_overlay` test program as
Apache License 2.0 and supplies the corresponding `NOTICE`/license metadata.
The binary in this checkout was built with Android Clang 5.0.300080 and is not
itself source.  It is therefore intentionally not committed.  The source
project can be checked out and rebuilt when this host helper is required;
`scripts/dtc/.gitignore` prevents accidental redistribution of the opaque
prebuilt executable.  `scripts/ensure-ufdt.sh` performs that operation on
demand using shallow clones of the pinned AOSP `android-12.0.0_r1` revisions,
verifies both revisions, and stores the generated host tool under
`$A12_WORK/toolchains/libufdt`, outside the kernel Git tree.
