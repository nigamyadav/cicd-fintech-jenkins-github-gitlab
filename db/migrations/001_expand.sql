-- Expand: additive only, backward compatible with running pods.
ALTER TABLE payments ADD COLUMN amount_paise BIGINT;
CREATE UNIQUE INDEX payments_idempotency_key_uidx ON payments (idempotency_key);
