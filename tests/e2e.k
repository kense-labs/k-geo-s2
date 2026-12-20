import std;
import geo_s2 from "..";

fn main() {
    let n = geo_s2::sphere_index(800000, 0, 4);
    assert(n.ok && n.face == 2 && n.level == 4 && n.cell_id > 0);

    let bad = geo_s2::sphere_index(0, 0, 16);
    assert(!bad.ok && bad.rc == 2);
    assert(geo_s2::s2_diagnostic(bad.rc) == "s2_level_out_of_range");

    let am = geo_s2::sphere_index(0, 1790000, 4);
    assert(am.ok && am.face == 3 && am.cell_id != n.cell_id);
    print("E2E OK");
}
