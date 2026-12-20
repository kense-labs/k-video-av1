import std;
import video_av1 from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let sbs: i64[3] = [32, 64, 128];
    let tcs: i64[2] = [0, 4];
    for si in 0..3 {
        for ti in 0..2 {
            let sb = sbs[si];
            let tc = tcs[ti];
            var a = video_av1::Av1TileSpec { width: 256, height: 128, tile_cols: tc, tile_rows: 2, sb_size: sb };
            let res = video_av1::decode_tiles(a);
            let exp = (tc > 0) && (sb == 64 || sb == 128);
            let post = if exp {
                res.rc == 0 && res.total_tiles == tc * 2 && res.sb_cols == 256 / sb
            } else {
                res.rc > 0 && res.total_tiles == 0
            };
            law(idx, exp, res.ok, post);
            idx += 1;
        }
    }
}
