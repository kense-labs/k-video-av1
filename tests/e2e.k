import std;
import video_av1 from "..";

fn main() {
    var s = video_av1::Av1TileSpec { width: 256, height: 128, tile_cols: 2, tile_rows: 2, sb_size: 128 };
    let r = video_av1::decode_tiles(s);
    assert(r.ok && r.total_tiles == 4 && r.sb_cols == 2);

    var bad = video_av1::Av1TileSpec { width: 256, height: 128, tile_cols: 2, tile_rows: 2, sb_size: 32 };
    let e = video_av1::decode_tiles(bad);
    assert(!e.ok && e.rc == 3);
    assert(video_av1::av1_diagnostic(e.rc) == "invalid_superblock_size");
    assert(video_av1::av1_diagnostic(0) == "ok");
    assert(video_av1::av1_diagnostic(1) == "invalid_frame_dimensions");
    assert(video_av1::av1_diagnostic(2) == "invalid_tile_grid");
    assert(video_av1::av1_diagnostic(3) == "invalid_superblock_size");
    assert(video_av1::av1_diagnostic(99) == "unknown_error");
    var cov_s_1 = video_av1::Av1TileSpec { width: 0, height: 128, tile_cols: 2, tile_rows: 2, sb_size: 128 };
    let cov_r_1 = video_av1::decode_tiles(cov_s_1);
    assert(!cov_r_1.ok && cov_r_1.rc == 1);
    var cov_s_2 = video_av1::Av1TileSpec { width: 256, height: 128, tile_cols: 0, tile_rows: 2, sb_size: 128 };
    let cov_r_2 = video_av1::decode_tiles(cov_s_2);
    assert(!cov_r_2.ok && cov_r_2.rc == 2);
    print("E2E OK");
}
