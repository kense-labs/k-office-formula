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
    assert(office_formula::formula_diagnostic(0) == "ok");
    assert(office_formula::formula_diagnostic(1) == "#NAME?");
    assert(office_formula::formula_diagnostic(2) == "#DIV/0!");
    assert(office_formula::formula_diagnostic(99) == "unknown_error");
    let cov_mn = office_formula::evaluate_formula(2, 30, 10, 20);
    assert(cov_mn.ok && cov_mn.value == 10);
    let cov_mx = office_formula::evaluate_formula(3, 10, 30, 20);
    assert(cov_mx.ok && cov_mx.value == 30);
    let cov_dv = office_formula::evaluate_formula(4, 20, 4, 0);
    assert(cov_dv.ok && cov_dv.value == 5);
    let cov_unk = office_formula::evaluate_formula(9, 1, 2, 3);
    assert(!cov_unk.ok && cov_unk.rc == 1);
    print("E2E OK");
}
