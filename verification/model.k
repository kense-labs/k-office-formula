import std;
import office_formula from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for op in 0..6 {
        for b_i in 0..3 {
            for a_i in 0..2 {
                let a = if a_i == 0 { 12 } else { 30 };
                let b = if b_i == 0 { 0 } else if b_i == 1 { 3 } else { 6 };
                let exp = op <= 3 || (op == 4 && b != 0);
                let r = office_formula::evaluate_formula(op, a, b, 9);
                let ev = if op == 0 { a + b + 9 }
                    else if op == 1 { (a + b + 9) / 3 }
                    else if op == 2 { let m = if a < b { a } else { b }; if m < 9 { m } else { 9 } }
                    else if op == 3 { let m = if a > b { a } else { b }; if m > 9 { m } else { 9 } }
                    else if op == 4 && b != 0 { a / b }
                    else { 0 };
                let post = if exp {
                    r.rc == 0 && r.value == ev
                } else {
                    r.rc > 0 && r.value == 0
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
