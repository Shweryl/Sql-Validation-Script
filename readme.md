# Validation Guide: Quick Results Summary

### 1. Checksum Verification (`run_checksum`)
**Goal:** Verify data integrity (IDs, Names, Values).
* **✅ PASS (Right):** `ALL CHECKSUMS PASSED`

* **❌ FAIL (Wrong):** `CHECKSUM MISMATCH FOUND`
    * **Output:** Displays `table_name`, `id`, `d1checksum` (Old), and `d2checksum` (New).


### 2. Row Count Verification (`run_rowcounts`)
**Goal:** Ensure no records were lost.
* **✅ PASS (Right):** `✅ Row counts match`

* **❌ FAIL (Wrong):** `❌ Row count mismatch (diff = X)`
   * **Output:** Displays `Source count` vs `Target count` for each table pair.


### 3. Foreign Key Verification (`run_foreign_tables_check`)
**Goal:** Ensure records (Money, Bonus, Bookings) link correctly to new `customer_id`.
* **✅ PASS (Right):** `✅ All foreign key relationships validated`

* **❌ FAIL (Wrong):** `❌ Foreign key mismatches found`
   * **Output:** Displays `table_name`, `old_user_id`, `old_count`, and `new_count`.
   

---
**Next Step:** If all three sections show **✅ PASS**, you are ready to:
1. Export local SQL dump.
2. Import to Remote DB.