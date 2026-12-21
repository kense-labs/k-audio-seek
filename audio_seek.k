namespace audio_seek;

import std;
import .internal.audio_seek_core;

struct SeekSpec {
    target_ms:   i64 = 500,
    duration_ms: i64 = 1000,
    sample_rate: i64 = 48000,
    frame_bytes: i64 = 4,
}

struct SeekPosition {
    ok:          bool = false,
    rc:          i64  = 0,
    frame_index: i64  = 0,
    byte_offset: i64  = 0,
}

inline fn seek_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_audio_stream_spec"; }
    if rc == 2 { return "seek_target_out_of_duration"; }
    return "unknown_error";
}

inline fn seek_time(req: SeekSpec&) -> SeekPosition {
    if req.duration_ms < 0 || req.sample_rate <= 0 || req.frame_bytes <= 0 {
        return SeekPosition { ok: false, rc: 1, .. };
    }
    if req.target_ms < 0 || req.target_ms > req.duration_ms {
        return SeekPosition { ok: false, rc: 2, .. };
    }
    let f = audio_seek_core::ms_to_frame(req.target_ms, req.sample_rate);
    return SeekPosition { ok: true, rc: 0, frame_index: f, byte_offset: f * req.frame_bytes };
}
