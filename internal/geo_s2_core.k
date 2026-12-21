namespace geo_s2_core;

import std;

inline fn sphere_face(lat_e4: i64, lon_e4: i64) -> i64 {
    if lat_e4 > 450000 { return 2; } // +Z north cap
    if lat_e4 < -450000 { return 5; } // -Z south cap
    if lon_e4 >= -450000 && lon_e4 < 450000 { return 0; } // +X
    if lon_e4 >= 450000 && lon_e4 < 1350000 { return 1; } // +Y
    if lon_e4 >= -1350000 && lon_e4 < -450000 { return 4; } // -Y
    return 3; // -X antimeridian
}

inline fn hilbert_xy2d(n: i64, x0: i64, y0: i64) -> i64 {
    var x = x0;
    var y = y0;
    var d: i64 = 0;
    var s = n / 2;
    while s > 0 {
        let rx = if (x & s) > 0 { 1 } else { 0 };
        let ry = if (y & s) > 0 { 1 } else { 0 };
        d += s * s * ((3 * rx) ^ ry);
        if ry == 0 {
            if rx == 1 {
                x = n - 1 - x;
                y = n - 1 - y;
            }
            let tmp = x;
            x = y;
            y = tmp;
        }
        s = s / 2;
    }
    return d;
}
