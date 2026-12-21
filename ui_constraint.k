namespace ui_constraint;

import std;
import .internal.ui_constraint_core;

struct ConstraintSpec {
    viewport_w:  i64 = 100,
    margin_l:    i64 = 8,
    margin_r:    i64 = 8,
    min_w:       i64 = 20,
    max_w:       i64 = 80,
    preferred_w: i64 = 50,
}

struct SolvedBox {
    ok:    bool = false,
    rc:    i64  = 0,
    x:     i64  = 0,
    width: i64  = 0,
}

inline fn constraint_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_constraint_bounds"; }
    if rc == 2 { return "unsatisfiable_constraints"; }
    return "unknown_error";
}

inline fn solve_layout(spec: ConstraintSpec&) -> SolvedBox {
    if spec.viewport_w <= 0 || spec.margin_l < 0 || spec.margin_r < 0 || spec.min_w <= 0 || spec.max_w < spec.min_w {
        return SolvedBox { ok: false, rc: 1, .. };
    }
    let avail = spec.viewport_w - spec.margin_l - spec.margin_r;
    let hi = if avail < spec.max_w { avail } else { spec.max_w };
    let lo = spec.min_w;
    if lo > hi {
        return SolvedBox { ok: false, rc: 2, .. };
    }
    let w = ui_constraint_core::clamp_i64(spec.preferred_w, lo, hi);
    return SolvedBox { ok: true, rc: 0, x: spec.margin_l, width: w };
}
