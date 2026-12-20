import std;
import publish_pdfread from "..";

fn main() {
    let doc = "%PDF-1.7\n1 0 obj << /Type /Page >> endobj\n2 0 obj << /Type /Page >> endobj\n%%EOF";
    let r = publish_pdfread::open_pages(doc);
    assert(r.ok && r.major_ver == 1 && r.page_count == 2);

    let bad = publish_pdfread::open_pages("%PDF-1.7\n/Type /Page\n");
    assert(!bad.ok && bad.rc == 2);
    assert(publish_pdfread::pdfread_diagnostic(bad.rc) == "missing_pdf_eof_trailer");
    print("E2E OK");
}
