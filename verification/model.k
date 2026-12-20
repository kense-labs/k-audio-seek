import std;
import audio_seek from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let tgts: i64[4] = [-10, 0, 500, 1200];
    let srs:  i64[2] = [0, 48000];
    for ti in 0..4 {
        for si in 0..2 {
            let tg = tgts[ti];
            let sr = srs[si];
            var s = audio_seek::SeekSpec { target_ms: tg, duration_ms: 1000, sample_rate: sr, frame_bytes: 4 };
            let res = audio_seek::seek_time(s);
            let exp = (sr > 0) && (tg >= 0 && tg <= 1000);
            let post = if exp {
                res.rc == 0 && (res.byte_offset % 4) == 0 && res.frame_index == (tg * sr) / 1000
            } else {
                res.rc > 0 && res.byte_offset == 0
            };
            law(idx, exp, res.ok, post);
            idx += 1;
        }
    }
}
