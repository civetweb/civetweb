#!/bin/sh

make clean
rm -f civetweb_fuzz?

# The TEST_FUZZ define is baked into the compiled objects.  Remove them
# before every target, otherwise make reuses the previous target's
# objects and two "different" fuzzers come out byte-identical.
FUZZ_TEST_OBJECTS="out/src/civetweb.o out/fuzztest/fuzzmain.o out/fuzztest/fuzzmain.c.o"

make TEST_FUZZ=1
mv civetweb civetweb_fuzz1

rm -f $FUZZ_TEST_OBJECTS
make TEST_FUZZ=2
mv civetweb civetweb_fuzz2

rm -f $FUZZ_TEST_OBJECTS
make TEST_FUZZ=3
mv civetweb civetweb_fuzz3

if [ -d fuzztest/seeds_response ]; then
	(cd fuzztest && zip -rq $OUT/civetweb_fuzz3_seed_corpus.zip seeds_response)
fi
if [ -f fuzztest/response.dict ]; then
	cp fuzztest/response.dict $OUT/civetweb_fuzz3.dict
fi

echo ""
echo "====================="
echo "== Build completed =="
echo "====================="
echo ""

ls -halt civetweb*
md5sum civetweb_fuzz*

echo ""
echo "====================="
echo ""
