# Contract migrations

One SQL file per contract schema change, named `vN_to_vN+1.sql`. Each file
turns a database at contract schema version N into version N+1 without losing
data. See section 9 of [docs/DATA_CONTRACT.md](../../docs/DATA_CONTRACT.md).

There are no migrations yet: version 1 is the first contract schema.
