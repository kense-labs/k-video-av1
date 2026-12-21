namespace video_av1;

import std;
import .internal.video_av1_core;

struct Av1TileSpec {
    width:     i64 = 1920,
    height:    i64 = 1080,
    tile_cols: i64 = 2,
    tile_rows: i64 = 2,
    sb_size:   i64 = 128,
}

struct Av1TilePlan {
    ok:          bool = false,
    rc:          i64  = 0,
    total_tiles: i64  = 0,
    sb_cols:     i64  = 0,
}

inline fn av1_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_frame_dimensions"; }
    if rc == 2 { return "invalid_tile_grid"; }
    if rc == 3 { return "invalid_superblock_size"; }
    return "unknown_error";
}

inline fn decode_tiles(req: Av1TileSpec&) -> Av1TilePlan {
    if req.width <= 0 || req.height <= 0 || req.width > 16384 || req.height > 16384 {
        return Av1TilePlan { ok: false, rc: 1, .. };
    }
    if req.tile_cols <= 0 || req.tile_cols > 64 || req.tile_rows <= 0 || req.tile_rows > 64 {
        return Av1TilePlan { ok: false, rc: 2, .. };
    }
    if req.sb_size != 64 && req.sb_size != 128 {
        return Av1TilePlan { ok: false, rc: 3, .. };
    }
    let sb_cols = (req.width + req.sb_size - 1) / req.sb_size;
    return Av1TilePlan { ok: true, rc: 0, total_tiles: video_av1_core::tile_total(req.tile_cols, req.tile_rows), sb_cols: sb_cols };
}
