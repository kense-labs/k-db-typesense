namespace db_typesense_core;

import std;

inline fn edit_distance(a: const u8[:], b: const u8[:]) -> i64 {
    let m = if a.len < 15 { a.len } else { 15 };
    let n = if b.len < 15 { b.len } else { 15 };
    var prev: i64[16] = [0; 16];
    var curr: i64[16] = [0; 16];
    for j in 0..(n + 1) { prev[j] = j; }
    for i in 1..(m + 1) {
        curr[0] = i;
        for j in 1..(n + 1) {
            let cost = if a[i - 1] == b[j - 1] { 0 } else { 1 };
            let d1 = prev[j] + 1;
            let d2 = curr[j - 1] + 1;
            let d3 = prev[j - 1] + cost;
            var best = if d1 < d2 { d1 } else { d2 };
            if d3 < best { best = d3; }
            curr[j] = best;
        }
        for j in 0..(n + 1) { prev[j] = curr[j]; }
    }
    return prev[n];
}
