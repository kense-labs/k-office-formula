namespace office_formula;

import std;
import .internal.office_formula_core;

struct EvalResult {
    ok:    bool = false,
    rc:    i64  = 0,
    value: i64  = 0,
}

inline fn formula_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "#NAME?"; }
    if rc == 2 { return "#DIV/0!"; }
    return "unknown_error";
}

// op: 0=SUM(a,b,c), 1=AVG(a,b,c), 2=MIN(a,b,c), 3=MAX(a,b,c), 4=DIV(a,b)
inline fn evaluate_formula(op: i64, a: i64, b: i64, c: i64) -> EvalResult {
    if op == 0 { return EvalResult { ok: true, rc: 0, value: a + b + c }; }
    if op == 1 { return EvalResult { ok: true, rc: 0, value: (a + b + c) / 3 }; }
    if op == 2 { return EvalResult { ok: true, rc: 0, value: office_formula_core::min3(a, b, c) }; }
    if op == 3 { return EvalResult { ok: true, rc: 0, value: office_formula_core::max3(a, b, c) }; }
    if op == 4 {
        if b == 0 { return EvalResult { ok: false, rc: 2, .. }; }
        return EvalResult { ok: true, rc: 0, value: a / b };
    }
    return EvalResult { ok: false, rc: 1, .. };
}
