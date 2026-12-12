import std;
import cli_args from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    for i in 8 { var a = cli_args::Args { .. }; var w: const u8[:][>..] = []; w.push("run"); if i % 2 == 1 { w.push("--"); } w.push("--k"); if i % 4 >= 2 { w.push("v"); } if i >= 4 { w.push("--k=z"); }
        let ok = cli_args::parse(w, a); law(i, i % 2 == 1 || i == 2, ok, if !ok { a.n == 0 } else { a.n == (if i % 2 == 1 { 0 } else { 1 }) }); }
}
