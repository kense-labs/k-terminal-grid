import std;
import terminal_grid from "..";

fn main() {
    let r = terminal_grid::paint_grid(3, 4, 6, 40);
    assert(r.ok && r.total_w == 22 && r.total_cells == 12);

    let narrow = terminal_grid::paint_grid(4, 4, 10, 30);
    assert(!narrow.ok && narrow.rc == 2);
    assert(terminal_grid::grid_diagnostic(narrow.rc) == "grid_exceeds_terminal_width");

    let exact = terminal_grid::paint_grid(2, 2, 4, 11);
    assert(exact.ok && exact.total_w == 11);
    assert(terminal_grid::grid_diagnostic(0) == "ok");
    assert(terminal_grid::grid_diagnostic(1) == "invalid_grid_dimensions");
    assert(terminal_grid::grid_diagnostic(2) == "grid_exceeds_terminal_width");
    assert(terminal_grid::grid_diagnostic(99) == "unknown_error");
    let cov_r_1 = terminal_grid::paint_grid(0, 4, 6, 40);
    assert(!cov_r_1.ok && cov_r_1.rc == 1);
    print("E2E OK");
}
