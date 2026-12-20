import std;
import publish_pdfread from "..";

fn main() {
    let doc = "%PDF-1.7\n1 0 obj << /Type /Page >> endobj\n2 0 obj << /Type /Page >> endobj\n%%EOF";
    let r = publish_pdfread::open_pages(doc);
    assert(r.ok && r.major_ver == 1 && r.page_count == 2);

    let bad = publish_pdfread::open_pages("%PDF-1.7\n/Type /Page\n");
    assert(!bad.ok && bad.rc == 2);
    assert(publish_pdfread::pdfread_diagnostic(bad.rc) == "missing_pdf_eof_trailer");

    let b1 = publish_pdfread::open_pages("NOTPDF\n%%EOF");
    assert(!b1.ok && b1.rc == 1);
    let b3 = publish_pdfread::open_pages("%PDF-1.7\n%%EOF");
    assert(!b3.ok && b3.rc == 3);
    assert(publish_pdfread::pdfread_diagnostic(0) == "ok");
    assert(publish_pdfread::pdfread_diagnostic(1) == "invalid_pdf_header");
    assert(publish_pdfread::pdfread_diagnostic(3) == "no_pdf_pages_found");
    print("E2E OK");
}
