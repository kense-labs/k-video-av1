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
    print("E2E OK");
}
