import std;
import db_typesense from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    let dict = "cat|cats|dog";
    var idx: i64 = 0;
    for md in 0..5 {
        for qi in 0..4 {
            var q: const u8[:] = "";
            if qi == 0 { q = ""; }
            else if qi == 1 { q = "cat"; }
            else if qi == 2 { q = "ca"; }
            else { q = "zzz"; }
            let exp = qi > 0 && md <= 3;
            var wc: i64 = 0;
            var wb: i64 = -1;
            if exp {
                if qi == 1 {
                    // dists: cat=0, cats=1, dog=3
                    if md == 0 { wc = 1; wb = 0; }
                    else if md <= 2 { wc = 2; wb = 0; }
                    else { wc = 3; wb = 0; }
                } else if qi == 2 {
                    // dists: cat=1, cats=2, dog=3
                    if md == 0 { wc = 0; wb = -1; }
                    else if md == 1 { wc = 1; wb = 1; }
                    else if md == 2 { wc = 2; wb = 1; }
                    else { wc = 3; wb = 1; }
                } else {
                    // dists: cat=3, cats=4, dog=3
                    if md < 3 { wc = 0; wb = -1; } else { wc = 2; wb = 3; }
                }
            }
            let r = db_typesense::suggest_text(dict, 2, q, md);
            let post = if exp { r.rc == 0 && r.suggestions == wc && r.min_dist == wb } else { r.rc > 0 && r.suggestions == 0 && r.req_id == 2 };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
