import std;
import terminal_grid from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for cols in 0..4 {
        for cw in 1..4 {
            for tw_i in 0..4 {
                let tw = if tw_i == 0 { 0 } else if tw_i == 1 { 8 } else if tw_i == 2 { 16 } else { 40 };
                let need = cols * cw + cols + 1;
                let exp = cols > 0 && tw > 0 && need <= tw;
                let r = terminal_grid::paint_grid(cols, 3, cw, tw);
                let post = if exp {
                    r.rc == 0 && r.total_w == need && r.total_cells == cols * 3
                } else {
                    r.rc > 0 && r.total_cells == 0
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
