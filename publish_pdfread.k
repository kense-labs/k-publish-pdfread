namespace publish_pdfread;

import std;
import .internal.publish_pdfread_core;

struct PdfDoc {
    ok:         bool = false,
    rc:         i64  = 0,
    major_ver:  i64  = 0,
    page_count: i64  = 0,
}

fn pdfread_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_pdf_header"; }
    if rc == 2 { return "missing_pdf_eof_trailer"; }
    return "no_pdf_pages_found";
}

fn open_pages(doc: const u8[:]) -> PdfDoc {
    let v1 = publish_pdfread_core::find_p(doc, 0, "%PDF-1.") == 0;
    let v2 = publish_pdfread_core::find_p(doc, 0, "%PDF-2.") == 0;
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
