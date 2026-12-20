import std;
import web_recover from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let kinds = [0, 1, 2, 3, 4, 5, 6];
    let rids = ["", "r1"];
    for ki in 7 {
        for ri in 2 {
            for dbg_i in 2 {
                var body = str("prev");
                let dbg = dbg_i == 1;
                let r = web_recover::handle_error(kinds[ki], rids[ri], "secret", dbg, body);
                let exp = kinds[ki] >= 1 && kinds[ki] <= 5 && ri == 1;
                let post = if exp {
                    r.rc == 0 && r.context_released && r.redacted == !dbg && body.len > 10
                } else {
                    r.rc != 0 && r.context_released && body[..] == "prev"
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
