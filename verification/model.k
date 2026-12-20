import std;
import industry_calibration from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let x1s:  const i64[2] = [100, 500];
    let raws: const i64[8] = [50, 100, 200, 300, 400, 500, 550, 600];
    for xi in 0..2 {
        for ri in 0..8 {
            let exp = x1s[xi] > 100 && raws[ri] >= 100 && raws[ri] <= x1s[xi];
            let r = industry_calibration::fit_curve(100, 0, x1s[xi], 400, raws[ri]);
            let post = if exp { r.rc == 0 && r.eng_value == raws[ri] - 100 } else { r.rc > 0 };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
