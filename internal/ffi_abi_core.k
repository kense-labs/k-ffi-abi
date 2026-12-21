namespace ffi_abi_core;

import std;

inline fn align_stack(bytes: i64, align: i64) -> i64 {
    if bytes == 0 { return 0; }
    return ((bytes + align - 1) / align) * align;
}
