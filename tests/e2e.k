import std;
import cli_args from "..";

fn main() {
    var a = cli_args::Args { .. }; let words = ["run", "--name", "demo", "--", "-x"]; assert(cli_args::parse(words[..], a) && a.vals[0][..] == "demo" && a.args[0][..] == "-x");
    let bad = ["run", "--name"]; assert(!cli_args::parse(bad[..], a) && a.count == 1);
    print("E2E OK");
}
