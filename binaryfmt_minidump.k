namespace binaryfmt_minidump;

import std;
import .internal.binaryfmt_minidump_core;

struct StreamSlice {
    ok:   bool = false,
    rc:   i64  = 0,
    rva:  i64  = 0,
    size: i64  = 0,
}

inline fn minidump_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid Minidump MDMP magic or directory header"; }
    if rc == 2 { return "minidump stream RVA+size exceeds file bounds"; }
    return "requested minidump stream type not found";
}

// Compact MDMP: [0..4]='MDMP', [4..8]=nstreams, [8..12]=dir_rva, each dir entry: [type(4), size(4), rva(4)]
inline fn read_stream(b: const u8[:], want_type: i64) -> StreamSlice {
    if b.len < 12 || b[0] != 77 || b[1] != 68 || b[2] != 77 || b[3] != 80 {
        return StreamSlice { ok: false, rc: 1, .. };
    }
    let n = binaryfmt_minidump_core::u32_le(b, 4);
    let dir_rva = binaryfmt_minidump_core::u32_le(b, 8);
    if n < 0 || !binaryfmt_minidump_core::fits(b.len, dir_rva, n * 12) {
        return StreamSlice { ok: false, rc: 1, .. };
    }
    for i in 0..n {
        let pos = dir_rva + i * 12;
        let stype = binaryfmt_minidump_core::u32_le(b, pos);
        let dsz = binaryfmt_minidump_core::u32_le(b, pos + 4);
        let rva = binaryfmt_minidump_core::u32_le(b, pos + 8);
        if stype == want_type {
            if !binaryfmt_minidump_core::fits(b.len, rva, dsz) {
                return StreamSlice { ok: false, rc: 2, .. };
            }
            return StreamSlice { ok: true, rc: 0, rva: rva, size: dsz };
        }
    }
    return StreamSlice { ok: false, rc: 3, .. };
}
