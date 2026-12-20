import std;
import business_ledger from "..";

fn main() {
    var led = business_ledger::Ledger { .. };
    let r1 = business_ledger::post_entries(led, 1001, 500, 500);
    assert(r1.ok && led.debit_bal == 500 && led.credit_bal == 500);

    let dup = business_ledger::post_entries(led, 1001, 500, 500);
    assert(!dup.ok && dup.rc == 3 && led.debit_bal == 500);
    assert(business_ledger::ledger_diagnostic(dup.rc) == "duplicate_tx_id_replayed");

    let b1 = business_ledger::post_entries(led, 0, 100, 100);
    assert(!b1.ok && b1.rc == 1);
    let b2 = business_ledger::post_entries(led, 1002, 100, 200);
    assert(!b2.ok && b2.rc == 2);
    for k in 2..17 {
        let rk = business_ledger::post_entries(led, 1000 + k, 10, 10);
        assert(rk.ok);
    }
    let full = business_ledger::post_entries(led, 2000, 10, 10);
    assert(!full.ok && full.rc == 4);
    assert(business_ledger::ledger_diagnostic(0) == "ok");
    assert(business_ledger::ledger_diagnostic(1) == "invalid_tx_id_or_amount");
    assert(business_ledger::ledger_diagnostic(2) == "unbalanced_double_entry");
    assert(business_ledger::ledger_diagnostic(4) == "ledger_journal_full");
    print("E2E OK");
}
