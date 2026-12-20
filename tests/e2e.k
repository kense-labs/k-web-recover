import std;
import web_recover from "..";

fn main() {
    // 01: production redacts panic detail; debug exposes detail
    var body: u8[>..] = [];
    let r1 = web_recover::handle_error(5, "req-42", "stack trace secret", false, body);
    assert(r1.ok && r1.status == 500 && r1.redacted && r1.context_released);
    assert(body[..] == "{\"title\":\"Internal Server Error\",\"request_id\":\"req-42\"}");
    let r2 = web_recover::handle_error(1, "req-43", "bad json", true, body);
    assert(r2.ok && r2.status == 400 && !r2.redacted);

    // 02: diagnostics for invalid kind and empty req_id
    var keep = str("keep");
    let e1 = web_recover::handle_error(99, "req-1", "x", false, keep);
    assert(!e1.ok && e1.rc == 1 && e1.context_released && web_recover::recover_diagnostic(e1.rc) == "unknown_error_kind");
    let e2 = web_recover::handle_error(5, "", "x", false, keep);
    assert(!e2.ok && e2.rc == 2 && web_recover::recover_diagnostic(e2.rc) == "missing_request_id");

    // 03: replay 429 rate limit
    let r3 = web_recover::handle_error(4, "req-99", "", true, body);
    assert(r3.ok && r3.status == 429 && r3.redacted);
    // diagnostic coverage
    assert(web_recover::recover_diagnostic(0) == "ok");
    assert(web_recover::recover_diagnostic(1) == "unknown_error_kind");
    assert(web_recover::recover_diagnostic(2) == "missing_request_id");
    assert(web_recover::recover_diagnostic(99) == "unknown_recover_error");
    assert(web_recover::recover_diagnostic(-1) == "unknown_recover_error");
    print("E2E OK");
}
