import std;
import business_ledger from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let txids: const i64[4] = [0, 10, 20, 30];
    let debs:  const i64[2] = [100, 150];
    let creds: const i64[2] = [100, 200];
    for ti in 0..4 {
        for di in 0..2 {
            for ci in 0..2 {
                var led = business_ledger::Ledger { .. };
                business_ledger::post_entries(led, 10, 50, 50);
                let exp = txids[ti] > 0 && txids[ti] != 10 && debs[di] == creds[ci];
                let r = business_ledger::post_entries(led, txids[ti], debs[di], creds[ci]);
                let post = if exp {
                    r.rc == 0 && led.debit_bal == 50 + debs[di] && led.debit_bal == led.credit_bal
                } else {
                    r.rc > 0 && led.debit_bal == 50 && led.credit_bal == 50
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
