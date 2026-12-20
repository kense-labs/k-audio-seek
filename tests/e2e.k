import std;
import audio_seek from "..";

fn main() {
    var s = audio_seek::SeekSpec { target_ms: 500, duration_ms: 1000, sample_rate: 48000, frame_bytes: 4 };
    let r = audio_seek::seek_time(s);
    assert(r.ok && r.frame_index == 24000 && r.byte_offset == 96000);

    var over = audio_seek::SeekSpec { target_ms: 1200, duration_ms: 1000, sample_rate: 48000, frame_bytes: 4 };
    let e = audio_seek::seek_time(over);
    assert(!e.ok && e.rc == 2);
    assert(audio_seek::seek_diagnostic(e.rc) == "seek_target_out_of_duration");
    print("E2E OK");
}
