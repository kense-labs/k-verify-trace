import std;
import verify_trace from "..";

fn main() {
    var tr = verify_trace::TraceNorm { .. };
    let e1 = verify_trace::normalize_event(tr, 1000, 1);
    assert(e1.ok && e1.rel_ts == 0 && e1.seq == 1);
    let e2 = verify_trace::normalize_event(tr, 1025, 2);
    assert(e2.ok && e2.rel_ts == 25 && e2.seq == 2);

    let rev = verify_trace::normalize_event(tr, 1010, 2);
    assert(!rev.ok && rev.rc == 2 && tr.count == 2);
    assert(verify_trace::trace_diagnostic(rev.rc) == "non_monotonic_timestamp");
    assert(verify_trace::trace_diagnostic(99) == "unknown_error");
    let e1 = verify_trace::normalize_event(tr, -1, 1);
    assert(!e1.ok && e1.rc == 1);
    print("E2E OK");
}
