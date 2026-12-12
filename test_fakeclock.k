namespace test_fakeclock;

import std;

struct Clock { now: i64 = 0, at: i64[64] = [0; 64], sent: bool[64] = [false; 64], n: i64 = 0 }
fn schedule(c: Clock&, delay: i64) -> i64 {
    if delay < 0 || c.n >= 64 || delay > 9223372036854775807 - c.now { return -1; }
    c.at[c.n] = c.now + delay; c.n += 1; return c.n - 1;
}
fn advance_clock(c: Clock&, delta: i64) -> bool {
    if delta < 0 || delta > 9223372036854775807 - c.now { return false; }
    c.now += delta; return true;
}
fn next_due(c: Clock&) -> i64 {
    var id = -1; for i in c.n { if !c.sent[i] && c.at[i] <= c.now && (id < 0 || c.at[i] < c.at[id]) { id = i; } }
    if id >= 0 { c.sent[id] = true; } return id;
}
