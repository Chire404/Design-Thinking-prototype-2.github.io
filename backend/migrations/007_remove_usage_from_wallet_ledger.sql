-- Prototype 2.13:
-- 1. Remove gate scan USAGE records from wallet_transactions (Sổ cái giao dịch);
--    gate scan events are stored exclusively in scan_logs & usage_transactions (Nhật ký cổng quét).
DELETE FROM wallet_transactions
WHERE transaction_type = 'USAGE';

-- 2. Allow imported CSV scan logs to preserve passenger name & vehicle plate even if user_id is unlinked
ALTER TABLE scan_logs ADD COLUMN imported_user_name TEXT NOT NULL DEFAULT '';
ALTER TABLE scan_logs ADD COLUMN imported_vehicle_plate TEXT NOT NULL DEFAULT '';
