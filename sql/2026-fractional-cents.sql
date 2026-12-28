-- Store amounts in fractions of a cent (6 decimal places) and royalty percentages to 4 decimal places.
--
-- Run this with "Run All Queries" BEFORE uploading the matching code. It is safe to run first:
-- the current code keeps working with the wider columns, and every existing value stays exactly the same
-- (12.34 becomes 12.340000).
--
-- Only the single tables (2026 on) change. The old year tables are left as they are.

ALTER TABLE `ledger_entries`
  MODIFY `debit`  DECIMAL(15,6) NOT NULL,
  MODIFY `credit` DECIMAL(15,6) NOT NULL;

ALTER TABLE `accounts`
  MODIFY `starting_balance` DECIMAL(15,6) NOT NULL DEFAULT '0.000000';

-- Royalty setup: 4 decimal places on percentages, so a 3-way split is 33.3333%, not 33.33%.
ALTER TABLE `royalties`
  MODIFY `percent` DECIMAL(10,4) NOT NULL,
  MODIFY `amount`  DECIMAL(15,6) NOT NULL;

ALTER TABLE `pre_allocations`
  MODIFY `percent` DECIMAL(7,4) NOT NULL;


-- Check: run separately. Each should show the new type (decimal(15,6), decimal(10,4), ...).
SELECT TABLE_NAME, COLUMN_NAME, COLUMN_TYPE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = DATABASE()
  AND ((TABLE_NAME = 'ledger_entries' AND COLUMN_NAME IN ('debit', 'credit'))
    OR (TABLE_NAME = 'accounts' AND COLUMN_NAME = 'starting_balance')
    OR (TABLE_NAME = 'royalties' AND COLUMN_NAME IN ('percent', 'amount'))
    OR (TABLE_NAME = 'pre_allocations' AND COLUMN_NAME = 'percent'));
