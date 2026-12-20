import std;
import business_ledger from "..";

fn main() {
    var led = business_ledger::Ledger { .. };
    let r1 = business_ledger::post_entries(led, 1001, 500, 500);
    assert(r1.ok && led.debit_bal == 500 && led.credit_bal == 500);

    let dup = business_ledger::post_entries(led, 1001, 500, 500);
    assert(!dup.ok && dup.rc == 3 && led.debit_bal == 500);
    assert(business_ledger::ledger_diagnostic(dup.rc) == "duplicate_tx_id_replayed");
    print("E2E OK");
}
