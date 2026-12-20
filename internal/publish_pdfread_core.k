namespace publish_pdfread_core;

import std;

fn find_p(hay: const u8[:], start: i64, needle: const u8[:]) -> i64 {
    if needle.len == 0 || start + needle.len > hay.len { return -1; }
    for i in start..(hay.len - needle.len + 1) {
        var ok = true;
        for j in 0..needle.len {
            if hay[i + j] != needle[j] { ok = false; break; }
        }
        if ok { return i; }
    }
    return -1;
}

fn count_p(doc: const u8[:], pat: const u8[:]) -> i64 {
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
