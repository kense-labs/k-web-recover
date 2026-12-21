namespace web_recover_core;
import std;

// Error kind: 1=bad_request, 2=unauthorized, 3=not_found, 4=rate_limited, 5=panic/internal
inline fn map_status(kind: i64) -> i64 {
    if kind == 1 { return 400; }
    if kind == 2 { return 401; }
    if kind == 3 { return 404; }
    if kind == 4 { return 429; }
    if kind == 5 { return 500; }
    return 0;
}

inline fn safe_title(kind: i64) -> const u8[:] {
    if kind == 1 { return "Bad Request"; }
    if kind == 2 { return "Unauthorized"; }
    if kind == 3 { return "Not Found"; }
    if kind == 4 { return "Too Many Requests"; }
    return "Internal Server Error";
}
