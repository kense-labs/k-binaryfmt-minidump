import std;
import binaryfmt_minidump from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let szs: u8[3] = [4, 5, 8];
    let qts = [3, 7];
    for mag in 0..2 {
        for si in 0..3 {
            for qi in 0..2 {
                let m0: u8 = if mag == 1 { 77 } else { 0 };
                let dsz = szs[si];
                let mdmp: u8[28] = [
                    m0, 68, 77, 80, 1, 0, 0, 0, 12, 0, 0, 0,
                    3, 0, 0, 0, dsz, 0, 0, 0, 24, 0, 0, 0,
                    10, 20, 30, 40,
                ];
                let qt = qts[qi];
                let dsz_i: i64 = dsz;
                let exp = mag == 1 && qt == 3 && 24 + dsz_i <= 28;
                let r = binaryfmt_minidump::read_stream(mdmp[..], qt);
                let post = if exp { r.rc == 0 && r.rva == 24 && r.size == dsz_i } else { r.rc > 0 };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
