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
    print("E2E OK");
}
