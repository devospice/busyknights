-- Move the "cleared" flag from transactions to entries, so each entry of a transaction can clear on its own
-- (for example, one artist's check out of a batch of check payments).
--
-- Run this with "Run All Queries" BEFORE uploading the matching code. The current code keeps working after it runs.
--
-- Existing cleared marks are copied: every entry of a cleared transaction starts out cleared.
-- The old transactions.cleared column is left in place, unused, as a record of the old marks.
-- It can be dropped later.

-- Single tables (2026 on)
ALTER TABLE `ledger_entries` ADD COLUMN `cleared` TINYINT(1) NOT NULL DEFAULT 0 AFTER `entry_num`;
UPDATE `ledger_entries` e JOIN `transactions` t ON t.id = e.`transaction` SET e.cleared = t.cleared;

-- 2025 had cleared marks too
ALTER TABLE `entries_25` ADD COLUMN `cleared` TINYINT(1) NOT NULL DEFAULT 0 AFTER `entry_num`;
UPDATE `entries_25` e JOIN `transactions_25` t ON t.id = e.`transaction` SET e.cleared = t.cleared;

-- 2019 - 2024 had no cleared marks; add the column so those years can be marked too
ALTER TABLE `entries_19` ADD COLUMN `cleared` TINYINT(1) NOT NULL DEFAULT 0 AFTER `entry_num`;
ALTER TABLE `entries_20` ADD COLUMN `cleared` TINYINT(1) NOT NULL DEFAULT 0 AFTER `entry_num`;
ALTER TABLE `entries_21` ADD COLUMN `cleared` TINYINT(1) NOT NULL DEFAULT 0 AFTER `entry_num`;
ALTER TABLE `entries_22` ADD COLUMN `cleared` TINYINT(1) NOT NULL DEFAULT 0 AFTER `entry_num`;
ALTER TABLE `entries_23` ADD COLUMN `cleared` TINYINT(1) NOT NULL DEFAULT 0 AFTER `entry_num`;
ALTER TABLE `entries_24` ADD COLUMN `cleared` TINYINT(1) NOT NULL DEFAULT 0 AFTER `entry_num`;


-- Check: run separately. The two numbers in each row should match.
SELECT
  (SELECT COUNT(*) FROM ledger_entries e JOIN transactions t ON t.id = e.`transaction` WHERE t.cleared = 1) AS entries_of_cleared_transactions_2026,
  (SELECT COUNT(*) FROM ledger_entries WHERE cleared = 1) AS cleared_entries_2026,
  (SELECT COUNT(*) FROM entries_25 e JOIN transactions_25 t ON t.id = e.`transaction` WHERE t.cleared = 1) AS entries_of_cleared_transactions_2025,
  (SELECT COUNT(*) FROM entries_25 WHERE cleared = 1) AS cleared_entries_2025;
