# Expand and contract (Problem 10)

Renaming `amount` to `amount_paise` without breaking running pods:

1. **Expand** — `001_expand.sql`: add the new column, nullable. Old code
   keeps working; nothing is removed.
2. **Dual-write** — deploy code that writes both columns, reads the old.
3. **Backfill** — `002_backfill.sql`: copy in small batches, watch lag.
4. **Switch reads** — deploy code that reads the new column. Verify
   payment success rate and reconciliation before continuing.
5. **Contract** — `003_contract.sql` in a *later* release: stop writing
   the old column, then drop it.

At every step the previous application version still works against the
schema, so rollback is a redeploy, not a restore. Run migrations as a
separate controlled pipeline stage (Flyway/Liquibase), never on app boot.
