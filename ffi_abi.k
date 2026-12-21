namespace ffi_abi;

import std;
import .internal.ffi_abi_core;

struct AbiSpec {
    ok:          bool = false,
    rc:          i64  = 0,
    int_regs:    i64  = 0,
    float_regs:  i64  = 0,
    stack_align: i64  = 0,
    red_zone:    i64  = 0,
    spill_frame: i64  = 0,
}

inline fn abi_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "unsupported calling convention id"; }
    return "negative argument count";
}

// abi_id: 1=SysV-AMD64, 2=Win64, 3=AAPCS64, 4=RISCV64
inline fn describe_abi(abi_id: i64, arg_count: i64) -> AbiSpec {
    if arg_count < 0 {
        return AbiSpec { ok: false, rc: 2, .. };
    }
    var spec_int_regs: i64 = 0;
    var flt:           i64 = 0;
    var align:         i64 = 16;
    var rz:            i64 = 0;
    var shadow:        i64 = 0;
    if abi_id == 1 {
        spec_int_regs = 6; flt = 8; rz = 128;
    } else if abi_id == 2 {
        spec_int_regs = 4; flt = 4; shadow = 32;
    } else if abi_id == 3 {
        spec_int_regs = 8; flt = 8;
    } else if abi_id == 4 {
        spec_int_regs = 8; flt = 8;
    } else {
        return AbiSpec { ok: false, rc: 1, .. };
    }
    let spill = if arg_count > spec_int_regs { arg_count - spec_int_regs } else { 0 };
    let frame = ffi_abi_core::align_stack(shadow + spill * 8, align);
    return AbiSpec { ok: true, rc: 0, int_regs: spec_int_regs, float_regs: flt, stack_align: align, red_zone: rz, spill_frame: frame };
}
