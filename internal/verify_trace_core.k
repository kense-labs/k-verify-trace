namespace verify_trace_core;

import std;

inline fn valid_event_kind(k: i64) -> bool {
    return k >= 1 && k <= 4;
}
