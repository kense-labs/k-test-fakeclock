import std;
import test_fakeclock from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    for i in 256 { var c = test_fakeclock::Clock { .. }; test_fakeclock::schedule(c, i / 16); test_fakeclock::advance_clock(c, i % 16); let id = test_fakeclock::next_due(c);
        law(i, i % 16 >= i / 16, id == 0, test_fakeclock::next_due(c) == -1 && c.now == i % 16 && c.sent[0] == (id == 0)); }
}
