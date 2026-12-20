import std;
import geo_s2 from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let lats: const i64[4] = [-800000, 0, 800000, 910000];
    let lons: const i64[2] = [0, 1790000];
    let lvls: const i64[4] = [-1, 0, 15, 16];
    for ai in 0..4 {
        for li in 0..2 {
            for vi in 0..4 {
                let lat = lats[ai];
                let lon = lons[li];
                let lv = lvls[vi];
                let exp = lat >= -900000 && lat <= 900000 && lon >= -1800000 && lon <= 1800000 && lv >= 0 && lv <= 15;
                let r = geo_s2::sphere_index(lat, lon, lv);
                let post = if exp {
                    r.rc == 0 && r.face >= 0 && r.face <= 5 && r.hilbert_pos >= 0 && r.cell_id > 0
                } else {
                    r.rc > 0 && r.cell_id == 0
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
