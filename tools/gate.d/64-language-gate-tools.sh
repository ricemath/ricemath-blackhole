set -eu
mkdir -p target/language-gate-tools/bin
for name in bash dirname readlink; do
    ln -sf "$(command -v "$name")" "target/language-gate-tools/bin/$name"
done
PATH="$PWD/target/language-gate-tools/bin"
export PATH
for entry in 'kotlin kotlinc' 'php php' 'swift swift' 'vb dotnet'; do
    script=${entry%% *}
    tool=${entry#* }
    if output=$(bash "$script/gate.sh" 2>&1); then
        status=0
    else
        status=$?
    fi
    missing_line="MISSING TOOL: $tool"
    found=false
    while IFS= read -r line; do
        if [ "$line" = "$missing_line" ]; then
            found=true
        fi
    done <<EOF_OUTPUT
$output
EOF_OUTPUT
    if [ "$status" -ne 1 ] || [ "$found" != true ]; then
        printf 'language gate tool check failed for %s (status %s):\n%s\n' "$script" "$status" "$output" >&2
        exit 1
    fi
done
for script in kotlin/gate.sh php/gate.sh swift/gate.sh vb/gate.sh; do
    while IFS= read -r line || [ -n "$line" ]; do
        case "$line" in
            *S[K]IPPED*)
                printf 'language gate still contains a skipped check: %s\n' "$script" >&2
                exit 1
                ;;
        esac
    done < "$script"
done
echo 'language gate missing-tool checks passed'
