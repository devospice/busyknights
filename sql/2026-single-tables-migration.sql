-- Move to single accounts / transactions / ledger_entries tables, starting with 2026.
--
-- Run this ONCE in Sequel Ace with "Run All Queries", then upload the matching code right away.
-- Don't enter any transactions between running this and uploading the code: anything entered
-- in between goes into the old _26 tables and won't be copied.
--
-- The old accounts_26 / transactions_26 / entries_26 tables are not changed. They stay as a backup.
-- CREATE TABLE ... LIKE copies the column layout and the indexes.
-- INSERT ... SELECT * keeps the original ids, so inventory and other records that point to 2026
-- transactions still match. New ids continue from the highest copied id.

CREATE TABLE `accounts` LIKE `accounts_26`;
CREATE TABLE `transactions` LIKE `transactions_26`;
CREATE TABLE `ledger_entries` LIKE `entries_26`;

INSERT INTO `accounts` SELECT * FROM `accounts_26`;
INSERT INTO `transactions` SELECT * FROM `transactions_26`;
INSERT INTO `ledger_entries` SELECT * FROM `entries_26`;


-- Checks: run each of these separately. Each pair of numbers should match.

SELECT (SELECT COUNT(*) FROM accounts_26) AS old_accounts, (SELECT COUNT(*) FROM accounts) AS new_accounts;

SELECT (SELECT COUNT(*) FROM transactions_26) AS old_transactions, (SELECT COUNT(*) FROM transactions) AS new_transactions;

SELECT (SELECT COUNT(*) FROM entries_26) AS old_entries, (SELECT COUNT(*) FROM ledger_entries) AS new_entries,
       (SELECT SUM(debit) FROM entries_26) AS old_debits, (SELECT SUM(debit) FROM ledger_entries) AS new_debits,
       (SELECT SUM(credit) FROM entries_26) AS old_credits, (SELECT SUM(credit) FROM ledger_entries) AS new_credits;
