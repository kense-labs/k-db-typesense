namespace db_typesense;

import std;
import .internal.db_typesense_core;

struct SuggestReply {
    ok:          bool = false,
    rc:          i64  = 0,
    req_id:      i64  = 0,
    suggestions: i64  = 0,
    min_dist:    i64  = -1,
}

inline fn typesense_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "invalid query or edit distance threshold";
}

inline fn suggest_text(dict: const u8[:], req_id: i64, query: const u8[:], max_dist: i64) -> SuggestReply {
    if req_id <= 0 || query.len == 0 || max_dist < 0 || max_dist > 3 {
        return SuggestReply { ok: false, rc: 1, req_id: req_id, suggestions: 0, min_dist: -1 };
    }
    var cnt:   i64 = 0;
    var best:  i64 = 999;
    var start: i64 = 0;
    for i in 0..(dict.len + 1) {
        if i == dict.len || dict[i] == 124 {
            if i > start {
                let dist = db_typesense_core::edit_distance(query, dict[start..i]);
                if dist <= max_dist {
                    cnt += 1;
                    if dist < best { best = dist; }
                }
            }
            start = i + 1;
        }
    }
    return SuggestReply { ok: true, rc: 0, req_id: req_id, suggestions: cnt, min_dist: if cnt > 0 { best } else { -1 } };
}
