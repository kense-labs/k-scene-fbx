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
    assert(scene_fbx::fbx_diagnostic(0) == "ok");
    assert(scene_fbx::fbx_diagnostic(1) == "invalid_fbx_magic");
    assert(scene_fbx::fbx_diagnostic(2) == "unsupported_fbx_version");
    assert(scene_fbx::fbx_diagnostic(3) == "invalid_axis_or_scale");
    assert(scene_fbx::fbx_diagnostic(99) == "unknown_error");
    var cov_s_1 = scene_fbx::FbxHeader { magic_ok: false, version: 7400, up_axis: 1, unit_scale_milli: 1000, node_count: 5 };
    let cov_r_1 = scene_fbx::import_scene(cov_s_1);
    assert(!cov_r_1.ok && cov_r_1.rc == 1);
    var cov_s_2 = scene_fbx::FbxHeader { magic_ok: true, version: 7400, up_axis: -1, unit_scale_milli: 1000, node_count: 5 };
    let cov_r_2 = scene_fbx::import_scene(cov_s_2);
    assert(!cov_r_2.ok && cov_r_2.rc == 3);
    print("E2E OK");
}
