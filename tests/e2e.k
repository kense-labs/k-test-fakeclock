import std;
import test_fakeclock from "..";

fn main() {
    var c = test_fakeclock::Clock { .. }; test_fakeclock::schedule(c, 9); test_fakeclock::schedule(c, 4); test_fakeclock::schedule(c, 4);
    assert(test_fakeclock::advance_clock(c, 10) && test_fakeclock::next_due(c) == 1 && test_fakeclock::next_due(c) == 2 && test_fakeclock::next_due(c) == 0 && !test_fakeclock::advance_clock(c, -1) && c.now == 10);
    print("E2E OK");
}
