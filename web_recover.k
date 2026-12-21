namespace web_recover;
import std;
import .internal.web_recover_core;

struct RecoverResponse {
    ok:               bool = false,
    rc:               i64  = 0,
    status:           i64  = 0,
    redacted:         bool = true,
    context_released: bool = true,
}

inline fn recover_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "unknown_error_kind"; }
    if rc == 2 { return "missing_request_id"; }
    return "unknown_recover_error";
}

inline fn handle_error(
    kind:       i64,
    req_id:     const u8[:],
    detail:     const u8[:],
    debug_mode: bool,
    body_out:   u8[>..]&,
) -> RecoverResponse {
    let st = web_recover_core::map_status(kind);
    if st == 0 {
        return RecoverResponse { ok: false, rc: 1, status: 500, redacted: true, context_released: true };
    }
    if req_id.len == 0 {
        return RecoverResponse { ok: false, rc: 2, status: 500, redacted: true, context_released: true };
    }
    body_out.clear();
    body_out.append("{\"title\":\"");
    body_out.append(web_recover_core::safe_title(kind));
    body_out.append("\",\"request_id\":\"");
    body_out.append(req_id);
    var redacted = true;
    if debug_mode && detail.len > 0 {
        body_out.append("\",\"detail\":\"");
        body_out.append(detail);
        redacted = false;
    }
    body_out.append("\"}");
    return RecoverResponse { ok: true, rc: 0, status: st, redacted: redacted, context_released: true };
}
