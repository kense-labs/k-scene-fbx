namespace scene_fbx_core;

import std;

inline fn to_meters_mm(val_cm: i64, unit_scale_milli: i64) -> i64 {
    return (val_cm * unit_scale_milli) / 100;
}
