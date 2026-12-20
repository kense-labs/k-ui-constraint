import std;
import ui_constraint from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for vw_i in 0..4 {
        for m_i in 0..3 {
            for min_i in 0..2 {
                for pref_i in 0..2 {
                    let vw = if vw_i == 0 { 0 } else if vw_i == 1 { 25 } else if vw_i == 2 { 50 } else { 100 };
                    let m = m_i * 8;
                    let min_w = if min_i == 0 { 16 } else { 32 };
                    let pref = if pref_i == 0 { 10 } else { 70 };
                    var c = ui_constraint::ConstraintSpec { viewport_w: vw, margin_l: m, margin_r: m, min_w: min_w, max_w: 60, preferred_w: pref };
                    let avail = vw - 2 * m;
                    let hi = if avail < 60 { avail } else { 60 };
                    let exp = vw > 0 && min_w <= hi;
                    let r = ui_constraint::solve_layout(c);
                    let post = if exp {
                        r.rc == 0 && r.x == m && r.width >= min_w && r.width <= hi && r.x + r.width <= vw - m
                    } else {
                        r.rc > 0 && r.width == 0
                    };
                    law(idx, exp, r.ok, post);
                    idx += 1;
                }
            }
        }
    }
}
