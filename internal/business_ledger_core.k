namespace business_ledger_core;

import std;

inline fn seen_tx(ids: const i64[:], n: i64, tx_id: i64) -> bool {
    let lim = if n < ids.len { n } else { ids.len };
    for i in 0..lim {
        if ids[i] == tx_id { return true; }
    }
    return false;
}
