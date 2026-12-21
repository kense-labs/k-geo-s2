namespace geo_s2;

import std;
import .internal.geo_s2_core;

struct S2Cell {
    ok:          bool = false,
    rc:          i64  = 0,
    face:        i64  = 0,
    level:       i64  = 0,
    hilbert_pos: i64  = 0,
    cell_id:     i64  = 0,
}

inline fn s2_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_wgs84_coordinate"; }
    return "s2_level_out_of_range";
}

inline fn sphere_index(lat_e4: i64, lon_e4: i64, level: i64) -> S2Cell {
    if lat_e4 < -900000 || lat_e4 > 900000 || lon_e4 < -1800000 || lon_e4 > 1800000 {
        return S2Cell { ok: false, rc: 1, .. };
    }
    if level < 0 || level > 15 {
        return S2Cell { ok: false, rc: 2, .. };
    }
    let face = geo_s2_core::sphere_face(lat_e4, lon_e4);
    var grid: i64 = 1;
    let eff = if level > 8 { 8 } else { level };
    for i in 0..eff { grid = grid * 2; }
    let gx = ((lon_e4 + 1800000) * grid) / 3600001;
    let gy = ((lat_e4 + 900000) * grid) / 1800001;
    let h = geo_s2_core::hilbert_xy2d(grid, gx, gy);
    let cid = (face + 1) * 100000000 + level * 1000000 + h;
    return S2Cell { ok: true, rc: 0, face: face, level: level, hilbert_pos: h, cell_id: cid };
}
