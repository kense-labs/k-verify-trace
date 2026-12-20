import std;
import verify_trace from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for ts in 0..4 {
        for kind in 0..3 {
            for has_b in 0..2 {
                // base=1, last=2 when has_b==1
                var tr = verify_trace::TraceNorm { has_base: has_b == 1, base_ts: 1, last_ts: 2, count: has_b };
                let exp = kind >= 1 && (has_b == 0 || ts >= 2);
                let r = verify_trace::normalize_event(tr, ts, kind);
                let want_rel = if has_b == 0 { 0 } else { ts - 1 };
                let post = if exp {
                    r.rc == 0 && r.rel_ts == want_rel && r.seq == has_b + 1 && tr.last_ts == ts
                } else {
                    r.rc > 0 && tr.count == has_b
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
