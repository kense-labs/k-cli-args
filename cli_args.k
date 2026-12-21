namespace cli_args;

import std;

struct Args { command: u8[..63] = "", keys: u8[..63][32] = [default<u8[..63]>(); 32], vals: u8[..255][32] = [default<u8[..255]>(); 32], n: i64 = 0, args: u8[..255][64] = [default<u8[..255]>(); 64], count: i64 = 0 }
inline fn lookup(a: Args&, key: const u8[:]) -> i64 { for i in a.n { if a.keys[i & 31][..] == key { return i; } } return -1; }
inline fn parse(words: const u8[:][:], out: Args&) -> bool {
    if words.len == 0 || words[0].len == 0 || words[0].len > 63 { return false; }
    let empty_s = words[0][0..0];
    var ks: const u8[:][32] = [empty_s; 32]; var vs: const u8[:][32] = [empty_s; 32]; var ps: const u8[:][64] = [empty_s; 64];
    var n = 0; var count = 0; var stop = false; var i = 1;
    while i < words.len {
        let w = words[i]; i += 1;
        if !stop && w == "--" { stop = true; continue; }
        if stop || !starts_with(w, "--") {
            if count >= 64 || w.len > 255 { return false; } ps[count & 63] = w; count += 1; continue;
        }
        let k, inline_value, has = split_once(w[2..], '=');
        if n >= 32 || k.len == 0 || k.len > 63 { return false; }
        for j in n { if ks[j & 31] == k { return false; } }
        var value = inline_value; if !has { if i >= words.len || starts_with(words[i], "--") { return false; } value = words[i]; i += 1; }
        if value.len > 255 { return false; } ks[n & 31] = k; vs[n & 31] = value; n += 1;
    }
    out.command = words[0]; out.n = n; out.count = count;
    for j in n { let jj = j & 31; out.keys[jj] = ks[jj]; out.vals[jj] = vs[jj]; }
    for j in count { let jj = j & 63; out.args[jj] = ps[jj]; }
    return true;
}
