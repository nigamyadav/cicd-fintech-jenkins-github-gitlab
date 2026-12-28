-- Backfill in small batches; repeat until 0 rows updated. Watch replica lag.
UPDATE payments SET amount_paise = amount * 100
WHERE id IN (SELECT id FROM payments WHERE amount_paise IS NULL LIMIT 1000);
