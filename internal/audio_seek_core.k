namespace audio_seek_core;

import std;

fn ms_to_frame(ms: i64, sr: i64) -> i64 {
    return (ms * sr) / 1000;
}
