namespace terminal_grid_core;

inline fn grid_width(cols: i64, col_w: i64) -> i64 {
    return cols * col_w + cols + 1;
}
