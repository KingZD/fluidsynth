#!/bin/sh

set -e  # 遇错退出

DISABLED_TESTS=(
    preset_pinning
    utf8_open
    sf3_sfont_loading
    sample_cache
    sfont_loading
    preset_sample_loading
    sfont_unloading
    sample_rate_change
    bug_635
)

TEST_SRC_DIR="../test"
OUTPUT_DIR="app/src/main/cpp/tests"
RUNNER_FILE="app/src/main/cpp/run_all_tests.c"

rm -f test-names.txt
mkdir -p "$OUTPUT_DIR"

# 获取所有含 int main(void) 的测试文件
test_files=$(grep -lR "int main(void)" "$TEST_SRC_DIR"/test_*.c 2>/dev/null | sort)

if [ -z "$test_files" ]; then
    echo "No test files found matching pattern." >&2
    exit 1
fi

> test-names.txt

for f in $test_files; do
    # 提取 test_xxx.c 中的 xxx
    base=$(basename "$f" .c)
    testname=$(echo "$base" | sed 's/^test_//')
    echo "$testname" >> test-names.txt

    output_file="$OUTPUT_DIR/test_${testname}.c"
    sed "s/int main(void)/int ${testname}_main(void)/" "$f" > "$output_file"
done

# 生成 runner
> "$RUNNER_FILE"

while IFS= read -r name; do
    echo "int ${name}_main(void);" >> "$RUNNER_FILE"
done < test-names.txt

echo "int run_all_fluidsynth_tests(void) {" >> "$RUNNER_FILE"
echo "    int ret = 0;" >> "$RUNNER_FILE"

while IFS= read -r name; do
    disabled=false
    for d in "${DISABLED_TESTS[@]}"; do
        if [ "$d" = "$name" ]; then
            disabled=true
            break
        fi
    done
    if [ "$disabled" = true ]; then
        echo "    // ret += ${name}_main(); // DISABLED" >> "$RUNNER_FILE"
    else
        echo "    ret += ${name}_main();" >> "$RUNNER_FILE"
    fi
done < test-names.txt

echo "    return ret;" >> "$RUNNER_FILE"
echo "}" >> "$RUNNER_FILE"

echo "Generated tests and runner successfully."