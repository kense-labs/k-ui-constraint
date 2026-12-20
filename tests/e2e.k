import std;
import ui_constraint from "..";

fn main() {
    var c = ui_constraint::ConstraintSpec { viewport_w: 100, margin_l: 10, margin_r: 10, min_w: 20, max_w: 60, preferred_w: 75 };
    let r = ui_constraint::solve_layout(c);
    assert(r.ok && r.rc == 0 && r.x == 10 && r.width == 60);

    var bad = ui_constraint::ConstraintSpec { viewport_w: 30, margin_l: 10, margin_r: 10, min_w: 20, max_w: 60, preferred_w: 25 };
    let e = ui_constraint::solve_layout(bad);
    assert(!e.ok && e.rc == 2);
    assert(ui_constraint::constraint_diagnostic(e.rc) == "unsatisfiable_constraints");

    var iso = ui_constraint::ConstraintSpec { viewport_w: 80, margin_l: 4, margin_r: 4, min_w: 10, max_w: 50, preferred_w: 5 };
    let r2 = ui_constraint::solve_layout(iso);
    assert(r2.ok && r2.width == 10 && r2.x == 4);
    print("E2E OK");
}
