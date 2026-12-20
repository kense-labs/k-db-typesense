import std;
import db_typesense from "..";

fn main() {
    let dict = "search|server|sort|store";
    let r1 = db_typesense::suggest_text(dict, 1, "serch", 1);
    assert(r1.ok && r1.suggestions == 1 && r1.min_dist == 1);
    let r2 = db_typesense::suggest_text(dict, 2, "sort", 0);
    assert(r2.ok && r2.suggestions == 1 && r2.min_dist == 0);

    let bad = db_typesense::suggest_text(dict, 3, "", 1);
    assert(!bad.ok && bad.rc == 1 && bad.req_id == 3);
    assert(db_typesense::typesense_diagnostic(bad.rc) == "invalid query or edit distance threshold");
    print("E2E OK");
}
