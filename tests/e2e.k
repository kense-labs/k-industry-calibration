import std;
import industry_calibration from "..";

fn main() {
    // 4..20 mA (400..2000) -> 0..1000 kPa; 12 mA (1200) -> 500 kPa
    let r = industry_calibration::fit_curve(400, 0, 2000, 1000, 1200);
    assert(r.ok && r.eng_value == 500 && r.slope_e3 == 625);

    let bad = industry_calibration::fit_curve(400, 0, 2000, 1000, 2100);
    assert(!bad.ok && bad.rc == 2);
    assert(industry_calibration::calibration_diagnostic(bad.rc) == "raw_reading_outside_calibrated_span");

    let b1 = industry_calibration::fit_curve(2000, 0, 400, 1000, 1200);
    assert(!b1.ok && b1.rc == 1);
    assert(industry_calibration::calibration_diagnostic(0) == "ok");
    assert(industry_calibration::calibration_diagnostic(1) == "invalid_calibration_points");
    print("E2E OK");
}
