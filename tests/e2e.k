import std;
import binaryfmt_minidump from "..";

fn main() {
    let mdmp: u8[28] = [
        77, 68, 77, 80, 1, 0, 0, 0, 12, 0, 0, 0,
        3, 0, 0, 0, 4, 0, 0, 0, 24, 0, 0, 0,
        10, 20, 30, 40,
    ];
    let r = binaryfmt_minidump::read_stream(mdmp[..], 3);
    assert(r.ok && r.rva == 24 && r.size == 4);

    let oob: u8[28] = [
        77, 68, 77, 80, 1, 0, 0, 0, 12, 0, 0, 0,
        3, 0, 0, 0, 8, 0, 0, 0, 24, 0, 0, 0,
        10, 20, 30, 40,
    ];
    let bad = binaryfmt_minidump::read_stream(oob[..], 3);
    assert(!bad.ok && bad.rc == 2);
    assert(binaryfmt_minidump::minidump_diagnostic(bad.rc) == "minidump stream RVA+size exceeds file bounds");
    assert(binaryfmt_minidump::minidump_diagnostic(99) == "requested minidump stream type not found");
    let bad_m: u8[4] = [0, 0, 0, 0];
    let e1a = binaryfmt_minidump::read_stream(bad_m[..], 3);
    assert(!e1a.ok && e1a.rc == 1);
    let bad_dir: u8[12] = [77, 68, 77, 80, 2, 0, 0, 0, 12, 0, 0, 0];
    let e1b = binaryfmt_minidump::read_stream(bad_dir[..], 3);
    assert(!e1b.ok && e1b.rc == 1);
    let nf = binaryfmt_minidump::read_stream(mdmp[..], 99);
    assert(!nf.ok && nf.rc == 3);
    print("E2E OK");
}
