namespace verify_trace;

import std;
import .internal.verify_trace_core;

struct TraceNorm {
    has_base: bool = false,
    base_ts:  i64  = 0,
    last_ts:  i64  = 0,
    count:    i64  = 0,
}

struct NormEvent {
    ok:     bool = false,
    rc:     i64  = 0,
    rel_ts: i64  = 0,
    seq:    i64  = 0,
}

inline fn trace_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_event_kind_or_ts"; }
    if rc == 2 { return "non_monotonic_timestamp"; }
    return "unknown_error";
}

inline fn normalize_event(tr: TraceNorm&, ts: i64, kind: i64) -> NormEvent {
    if ts < 0 || !verify_trace_core::valid_event_kind(kind) {
        return NormEvent { ok: false, rc: 1, .. };
    }
    if !tr.has_base {
        tr.has_base = true;
        tr.base_ts = ts;
        tr.last_ts = ts;
        tr.count = 1;
        return NormEvent { ok: true, rc: 0, rel_ts: 0, seq: 1 };
    }
    if ts < tr.last_ts {
        return NormEvent { ok: false, rc: 2, .. };
    }
    tr.last_ts = ts;
    tr.count += 1;
    return NormEvent { ok: true, rc: 0, rel_ts: ts - tr.base_ts, seq: tr.count };
}
