namespace industry_calibration_core;

import std;

inline fn lerp_int(x: i64, x0: i64, y0: i64, x1: i64, y1: i64) -> i64 {
    return y0 + ((x - x0) * (y1 - y0)) / (x1 - x0);
}
