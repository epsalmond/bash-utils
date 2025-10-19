#!/bin/bash
# tree-hash-test

# todo: create the verification files
# run create
# run verify
# run unverify
# manually edit a hash to fail checksum
# unverify 

# set up
TEST_DIR="$HOME/2025/"
BAD_HASH="0000000000000000000000000000000000000000000000000000000000000000"

tree-hash remove_all_hashes "$TEST_DIR" && echo "step 2 success" || 'echo "step 2 failure"; exit 1'
tree-hash create "$TEST_DIR"  "$TEST_DIR" > /dev/null && echo "step 3 success" || 'echo "step 3 failure"; exit 1'

VERIFIED_RESULT=$(tree-hash verify "$TEST_DIR"  "$TEST_DIR") 
echo "$VERIFIED_RESULT" | grep -q verified && echo "step 4 success" || 'echo "step 4 failure"; exit 1'

echo "$VERIFIED_RESULT" | grep -q expected && echo 'echo "step 5 failure"; exit 1' || echo "step 5 success"

echo "$BAD_HASH" > "./2025/01/. a d f g g _DSF8816.RAF.sha256"  && echo "step 6 success" || 'echo "step 6 failure"; exit 1'
BAD_RESULT=$(tree-hash verify "$TEST_DIR"  "$TEST_DIR") 

echo "$BAD_RESULT" | grep -q expected && echo "step 7 success" || echo "step 7 failure"; exit 1

tree-hash unverify "$TEST_DIR"  "$TEST_DIR" > /dev/null && echo "step 8 success" || 'echo "step 8 failure"; exit 1'
