namespace publish_pdfread_core;

import std;

inline fn find_p(hay: const u8[:], start: i64, needle: const u8[:]) -> i64 {
    let nlen = needle.len; let hlen = hay.len;
    if nlen == 0 || start < 0 || start + nlen > hlen { return -1; }
    let b0 = needle[0]; let last = hlen - nlen + 1;
    for i in start..last {
        if hay[i] == b0 {
            let sub = hay[i..i + nlen];
            var ok = true;
            for j in 1..nlen { if sub[j] != needle[j] { ok = false; break; } }
            if ok { return i; }
        }
    }
    return -1;
}

inline fn count_p(doc: const u8[:], pat: const u8[:]) -> i64 {
    var cnt: i64 = 0;
    var pos: i64 = 0;
    while pos < doc.len {
        let h = find_p(doc, pos, pat);
        if h < 0 { break; }
        cnt += 1;
        pos = h + pat.len;
    }
    return cnt;
}
