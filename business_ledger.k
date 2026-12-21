namespace business_ledger;

import std;
import .internal.business_ledger_core;

struct Ledger {
    tx_count:   i64     = 0,
    tx_ids:     i64[16] = [0; 16],
    debit_bal:  i64     = 0,
    credit_bal: i64     = 0,
}

struct PostResult {
    ok:         bool = false,
    rc:         i64  = 0,
    debit_bal:  i64  = 0,
    credit_bal: i64  = 0,
}

inline fn ledger_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_tx_id_or_amount"; }
    if rc == 2 { return "unbalanced_double_entry"; }
    if rc == 3 { return "duplicate_tx_id_replayed"; }
    return "ledger_journal_full";
}

inline fn post_entries(led: Ledger&, tx_id: i64, debit: i64, credit: i64) -> PostResult {
    if tx_id <= 0 || debit <= 0 || credit <= 0 {
        return PostResult { ok: false, rc: 1, debit_bal: led.debit_bal, credit_bal: led.credit_bal };
    }
    if debit != credit {
        return PostResult { ok: false, rc: 2, debit_bal: led.debit_bal, credit_bal: led.credit_bal };
    }
    if business_ledger_core::seen_tx(led.tx_ids[..], led.tx_count, tx_id) {
        return PostResult { ok: false, rc: 3, debit_bal: led.debit_bal, credit_bal: led.credit_bal };
    }
    if led.tx_count >= 16 {
        return PostResult { ok: false, rc: 4, debit_bal: led.debit_bal, credit_bal: led.credit_bal };
    }
    led.tx_ids[led.tx_count & 15] = tx_id;
    led.tx_count += 1;
    led.debit_bal += debit;
    led.credit_bal += credit;
    return PostResult { ok: true, rc: 0, debit_bal: led.debit_bal, credit_bal: led.credit_bal };
}
