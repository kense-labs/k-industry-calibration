namespace industry_calibration;

import std;
import .internal.industry_calibration_core;

struct CalibratedValue {
    ok:        bool = false,
    rc:        i64  = 0,
    eng_value: i64  = 0,
    slope_e3:  i64  = 0,
}

inline fn calibration_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_calibration_points"; }
    return "raw_reading_outside_calibrated_span";
}

inline fn fit_curve(x0: i64, y0: i64, x1: i64, y1: i64, raw: i64) -> CalibratedValue {
    if x0 >= x1 {
        return CalibratedValue { ok: false, rc: 1, .. };
    }
    if raw < x0 || raw > x1 {
        return CalibratedValue { ok: false, rc: 2, .. };
    }
    let eng = industry_calibration_core::lerp_int(raw, x0, y0, x1, y1);
    let slope = ((y1 - y0) * 1000) / (x1 - x0);
    return CalibratedValue { ok: true, rc: 0, eng_value: eng, slope_e3: slope };
}
