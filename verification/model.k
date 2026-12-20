import std;
import ffi_abi from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for abi in 0..6 {
        for argc in -1..10 {
            let exp = abi >= 1 && abi <= 4 && argc >= 0;
            let regs = if abi == 1 { 6 } else if abi == 2 { 4 } else { 8 };
            let sh = if abi == 2 { 32 } else { 0 };
            let sp = if argc > regs { argc - regs } else { 0 };
            let raw = sh + sp * 8;
            let want_frame = if raw == 0 { 0 } else { ((raw + 15) / 16) * 16 };
            let r = ffi_abi::describe_abi(abi, argc);
            let post = if exp {
                r.rc == 0 && r.int_regs == regs && r.stack_align == 16 && r.spill_frame == want_frame && r.spill_frame % 16 == 0
            } else {
                r.rc > 0
            };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
