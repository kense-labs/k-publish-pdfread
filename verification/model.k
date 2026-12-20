import std;
import publish_pdfread from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    let docs: const u8[:][16] = [
        "%PDF-1.4 /Type /Page %%EOF",
        "%PDF-1.7 /Type /Page /Type /Page %%EOF",
        "%PDF-2.0 /Type /Page %%EOF",
        "%PDF-1.5 /Type /Page /Type /Page /Type /Page %%EOF",
        "%PDF-1.7 /Type /Page",
        "%PDF-1.7 %%EOF",
        "%PDF-3.0 /Type /Page %%EOF",
        "NOTPDF /Type /Page %%EOF",
        "",
        "%PDF-2.0 /Type /Page /Type /Page %%EOF",
        "%PDF-1.0 /Type /Page %%EOF",
        "%PDF-2.0 %%EOF",
        "x%PDF-1.4 /Type /Page %%EOF",
        "%PDF-1.6 /Type /Page %%EOF",
        "%PDF-1.7 /Type /Page EOF",
        "%PDF-2.1 /Type /Page %%EOF",
    ];
    let exps: const bool[16] = [
        true, true, true, true,
        false, false, false, false, false,
        true, true, false, false, true, false, true,
    ];
    for i in 0..16 {
        let r = publish_pdfread::open_pages(docs[i]);
        let post = if exps[i] { r.rc == 0 && r.page_count >= 1 } else { r.rc > 0 };
        law(i, exps[i], r.ok, post);
    }
}
