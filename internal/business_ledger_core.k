namespace business_ledger_core;

import std;

fn seen_tx(ids: const i64[:], n: i64, tx_id: i64) -> bool {
    for i in 0..n {
        if ids[i] == tx_id { return true; }
    }
    return false;
}
