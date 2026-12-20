import std;
import scene_fbx from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let vers: i64[3] = [6500, 7400, 7800];
    let axes: i64[2] = [1, 3];
    for vi in 0..3 {
        for ai in 0..2 {
            for mg in 0..2 {
                let v = vers[vi];
                let ax = axes[ai];
                var f = scene_fbx::FbxHeader { magic_ok: mg == 1, version: v, up_axis: ax, unit_scale_milli: 1000, node_count: 3 };
                let res = scene_fbx::import_scene(f);
                let exp = (mg == 1) && (v >= 7100 && v <= 7700) && (ax <= 2);
                let post = if exp {
                    res.rc == 0 && res.node_count == 3 && res.meter_mm == 1000
                } else {
                    res.rc > 0 && res.node_count == 0
                };
                law(idx, exp, res.ok, post);
                idx += 1;
            }
        }
    }
}
