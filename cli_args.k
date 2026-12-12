namespace cli_args;

import std;

struct Args { command: u8[..63] = "", keys: u8[..63][32] = [default<u8[..63]>(); 32], vals: u8[..255][32] = [default<u8[..255]>(); 32], n: i64 = 0, args: u8[..255][64] = [default<u8[..255]>(); 64], count: i64 = 0 }
fn lookup(a: Args&, key: const u8[:]) -> i64 { for i in a.n { if a.keys[i][..] == key { return i; } } return -1; }
fn parse(words: const u8[:][:], out: Args&) -> bool {
    if words.len == 0 || words[0].len == 0 || words[0].len > 63 { return false; }
    var a = Args { command: words[0], .. }; var stop = false; var i = 1;
    while i < words.len {
        let w = words[i]; i += 1;
        if !stop && w == "--" { stop = true; continue; }
        if stop || !starts_with(w, "--") {
            if a.count >= 64 || w.len > 255 { return false; } a.args[a.count] = w; a.count += 1; continue;
        }
        let k, inline_value, has = split_once(w[2..], '=');
        if a.n >= 32 || k.len == 0 || k.len > 63 || lookup(a, k) >= 0 { return false; }
        var value = inline_value; if !has { if i >= words.len || starts_with(words[i], "--") { return false; } value = words[i]; i += 1; }
        if value.len > 255 { return false; } a.keys[a.n] = k; a.vals[a.n] = value; a.n += 1;
    }
    out = a; return true;
}
