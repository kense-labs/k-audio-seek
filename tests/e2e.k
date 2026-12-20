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
    assert(audio_seek::seek_diagnostic(0) == "ok");
    assert(audio_seek::seek_diagnostic(1) == "invalid_audio_stream_spec");
    assert(audio_seek::seek_diagnostic(2) == "seek_target_out_of_duration");
    assert(audio_seek::seek_diagnostic(99) == "unknown_error");
    var cov_s_1 = audio_seek::SeekSpec { target_ms: 500, duration_ms: -1, sample_rate: 48000, frame_bytes: 4 };
    let cov_r_1 = audio_seek::seek_time(cov_s_1);
    assert(!cov_r_1.ok && cov_r_1.rc == 1);
    print("E2E OK");
}
