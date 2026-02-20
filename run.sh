#!/bin/bash

# -------------------------------
# Define your source and target DB
# -------------------------------
SOURCE_DB="FAMOUS_LIVE"
TARGET_DB="BUS_VII_LIVE"




run_checksum(){
    SQL_TEMPLATE="checksum.sql.template"

    SQL_FILE="checksum.sql"

    # Replace placeholders
    sed "s/{{SOURCE_DB}}/$SOURCE_DB/g; s/{{TARGET_DB}}/$TARGET_DB/g" "$SQL_TEMPLATE" > "$SQL_FILE"

    # Run the SQL file via MySQL
    # RESULT=$(mysql < "$SQL_FILE")
    RESULT=$(mysql -u root < "$SQL_FILE") # your db user

    # Count rows returned
    COUNT=$(echo "$RESULT" | wc -l)

    echo "========================================"
    echo "🔍 CHECKSUM VERIFICATION RESULT"
    echo "========================================"

    if [ "$COUNT" -gt 0 ]; then
        echo "CHECKSUM MISMATCH FOUND" 
        echo "$RESULT" | awk ' 
        /^table_name/ { 
        print "========================================"    
        } 
        { print } 
        '     
    else
        echo "ALL CHECKSUMS PASSED"
        echo "----------------------------------------"
        exit 0
    fi
}


run_rowcounts() {
    echo "========================================"
    echo "📊 ROW COUNT VERIFICATION RESULT"
    echo "========================================"

    while read -r src_tbl tgt_tbl; do
        # skip empty lines or comments
        [ -z "$src_tbl" ] && continue
        [[ "$src_tbl" =~ ^# ]] && continue

        SRC_COUNT=$(mysql -u root -N -s -e "SELECT COUNT(*) FROM $SOURCE_DB.$src_tbl;")
        TGT_COUNT=$(mysql -u root -N -s -e "SELECT COUNT(*) FROM $TARGET_DB.$tgt_tbl;")

        echo "Source table: $src_tbl | Target table: $tgt_tbl"
        echo "Source count: $SRC_COUNT | Target count: $TGT_COUNT"

        if [ "$SRC_COUNT" -eq "$TGT_COUNT" ]; then
            echo "✅ Row counts match"
        else
            echo "❌ Row count mismatch (diff = $((SRC_COUNT - TGT_COUNT)))"
        fi
        echo "----------------------------------------"
    done < table_map.conf
}

run_foreign_tables_check() {
    SQL_TEMPLATE="foreign_tables.sql.template"

    SQL_FILE="foreign_tables.sql"

    # Replace placeholders
    sed "s/{{SOURCE_DB}}/$SOURCE_DB/g; s/{{TARGET_DB}}/$TARGET_DB/g" "$SQL_TEMPLATE" > "$SQL_FILE"

    # Run the SQL file via MySQL
    # RESULT=$(mysql < "$SQL_FILE")
    RESULT=$(mysql -u root < "$SQL_FILE")

    # Count rows returned
    COUNT=$(echo "$RESULT" | wc -l)

    echo "========================================"
    echo "🔍 CHECKSUM VERIFICATION RESULT"
    echo "========================================"

    if [ "$COUNT" -gt 0 ]; then
        echo "❌ Foreign key mismatches found" 
        echo "$RESULT" | awk ' 
        /^table_name/ { 
        print "========================================"    
        } 
        { print } 
        '     
    else 
        echo "✅ All foreign key relationships validated" 
    fi 
        echo "========================================"
}

run_checksum 
run_rowcounts
run_foreign_tables_check

