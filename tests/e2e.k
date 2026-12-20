import std;
import office_formula from "..";

fn main() {
    let s = office_formula::evaluate_formula(0, 10, 20, 30);
    assert(s.ok && s.value == 60);

    let d0 = office_formula::evaluate_formula(4, 10, 0, 0);
    assert(!d0.ok && d0.rc == 2);
    assert(office_formula::formula_diagnostic(d0.rc) == "#DIV/0!");

    let avg = office_formula::evaluate_formula(1, 10, 20, 30);
    assert(avg.ok && avg.value == 20);
    print("E2E OK");
}
