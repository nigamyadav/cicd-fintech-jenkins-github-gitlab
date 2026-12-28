-- Contract: LATER release only, after reads switched and verified.
ALTER TABLE payments ALTER COLUMN amount_paise SET NOT NULL;
ALTER TABLE payments DROP COLUMN amount;
