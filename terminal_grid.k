namespace terminal_grid;

import std;
import .internal.terminal_grid_core;

struct GridPaint {
    ok:          bool = false,
    rc:          i64  = 0,
    total_w:     i64  = 0,
    total_cells: i64  = 0,
}

inline fn grid_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_grid_dimensions"; }
    if rc == 2 { return "grid_exceeds_terminal_width"; }
    return "unknown_error";
}

inline fn paint_grid(cols: i64, rows: i64, col_w: i64, term_w: i64) -> GridPaint {
    if cols <= 0 || rows <= 0 || col_w <= 0 || term_w <= 0 {
        return GridPaint { ok: false, rc: 1, .. };
    }
    let needed = terminal_grid_core::grid_width(cols, col_w);
    if needed > term_w {
        return GridPaint { ok: false, rc: 2, total_w: needed, total_cells: 0 };
    }
    return GridPaint { ok: true, rc: 0, total_w: needed, total_cells: cols * rows };
}
