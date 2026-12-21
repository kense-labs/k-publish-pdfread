namespace publish_pdfread;

import std;
import .internal.publish_pdfread_core;

struct PdfDoc {
    ok:         bool = false,
    rc:         i64  = 0,
    major_ver:  i64  = 0,
    page_count: i64  = 0,
}

inline fn pdfread_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_pdf_header"; }
    if rc == 2 { return "missing_pdf_eof_trailer"; }
    return "no_pdf_pages_found";
}

inline fn open_pages(doc: const u8[:]) -> PdfDoc {
    let hdr = doc.len >= 7 && doc[0] == 37 && doc[1] == 80 && doc[2] == 68 && doc[3] == 70 && doc[4] == 45 && doc[6] == 46;
    let v1 = hdr && doc[5] == 49;
    let v2 = hdr && doc[5] == 50;
    if !v1 && !v2 {
        return PdfDoc { ok: false, rc: 1, .. };
    }
    if publish_pdfread_core::find_p(doc, 0, "%%EOF") < 0 {
        return PdfDoc { ok: false, rc: 2, .. };
    }
    let pages = publish_pdfread_core::count_p(doc, "/Type /Page");
    if pages <= 0 {
        return PdfDoc { ok: false, rc: 3, .. };
    }
    return PdfDoc { ok: true, rc: 0, major_ver: if v2 { 2 } else { 1 }, page_count: pages };
}
