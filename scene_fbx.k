namespace scene_fbx;

import std;
import .internal.scene_fbx_core;

struct FbxHeader {
    magic_ok:         bool = true,
    version:          i64  = 7400,
    up_axis:          i64  = 1,
    unit_scale_milli: i64  = 10,
    node_count:       i64  = 4,
}

struct FbxScene {
    ok:         bool = false,
    rc:         i64  = 0,
    node_count: i64  = 0,
    meter_mm:   i64  = 0,
}

inline fn fbx_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_fbx_magic"; }
    if rc == 2 { return "unsupported_fbx_version"; }
    if rc == 3 { return "invalid_axis_or_scale"; }
    return "unknown_error";
}

inline fn import_scene(req: FbxHeader&) -> FbxScene {
    if !req.magic_ok {
        return FbxScene { ok: false, rc: 1, .. };
    }
    if req.version < 7100 || req.version > 7700 {
        return FbxScene { ok: false, rc: 2, .. };
    }
    if req.up_axis < 0 || req.up_axis > 2 || req.unit_scale_milli <= 0 || req.node_count < 0 {
        return FbxScene { ok: false, rc: 3, .. };
    }
    return FbxScene {
        ok:         true,
        rc:         0,
        node_count: req.node_count,
        meter_mm:   scene_fbx_core::to_meters_mm(100, req.unit_scale_milli),
    };
}
