import std;
import ffi_abi from "..";

fn main() {
    let sysv = ffi_abi::describe_abi(1, 8);
    assert(sysv.ok && sysv.int_regs == 6 && sysv.red_zone == 128 && sysv.spill_frame == 16);
    let win = ffi_abi::describe_abi(2, 4);
    assert(win.ok && win.int_regs == 4 && win.red_zone == 0 && win.spill_frame == 32);

    let bad = ffi_abi::describe_abi(9, 2);
    assert(!bad.ok && bad.rc == 1);
    assert(ffi_abi::abi_diagnostic(bad.rc) == "unsupported calling convention id");
    assert(ffi_abi::abi_diagnostic(99) == "negative argument count");
    let rv = ffi_abi::describe_abi(4, 10);
    assert(rv.ok && rv.int_regs == 8 && rv.spill_frame == 16);
    let neg = ffi_abi::describe_abi(1, -1);
    assert(!neg.ok && neg.rc == 2);
    print("E2E OK");
}
