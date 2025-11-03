#!/bin/bash
set -e

TEST=s111
LOG=tests.log

run() {
    "$@" | tee -a $LOG
}

make clean
rm -f $LOG

make -j TESTS=$TEST COMPILER=spacemit-clang
make -j TESTS=$TEST COMPILER=clang
# make -j TESTS=$TEST COMPILER=dev-clang
make -j TESTS=$TEST COMPILER=GNU


run echo "SPACEMIT-CLANG NOVEC"
run ./bin/spacemit-clang/tsvc_novec_default
run echo "SPACEMIT-CLANG VEC"
run ./bin/spacemit-clang/tsvc_vec_default

run echo "CLANG NOVEC"
run ./bin/clang/tsvc_novec_default
run echo "CLANG VEC"
run ./bin/clang/tsvc_vec_default

run echo "GNU NOVEC"
run ./bin/GNU/tsvc_novec_default
run echo "GNU VEC"
run ./bin/GNU/tsvc_vec_default

echo "SUCCESS!"
