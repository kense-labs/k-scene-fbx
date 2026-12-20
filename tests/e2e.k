import std;
import scene_fbx from "..";

fn main() {
    var f = scene_fbx::FbxHeader { magic_ok: true, version: 7400, up_axis: 1, unit_scale_milli: 1000, node_count: 5 };
    let r = scene_fbx::import_scene(f);
    assert(r.ok && r.node_count == 5 && r.meter_mm == 1000);

    var bad = scene_fbx::FbxHeader { magic_ok: true, version: 6500, up_axis: 1, unit_scale_milli: 1000, node_count: 5 };
    let e = scene_fbx::import_scene(bad);
    assert(!e.ok && e.rc == 2);
    assert(scene_fbx::fbx_diagnostic(e.rc) == "unsupported_fbx_version");
    print("E2E OK");
}
