#!/usr/bin/env bash
#
# Detects accidental colorscheme changes by diffing against committed snapshots:
#
# - tests/snapshots/{dark,light}.txt: every highlight group the theme sets
# - tests/snapshots/palette.txt: every palette key, which users reference in their config
#
# After an intentional change, regenerate the snapshots by hand (from the
# repository root) and review the resulting diff before committing it:
#
#   for background in dark light; do nvim --headless --clean --cmd "set rtp+=${PWD}" -l tests/snapshot.lua "${background}" > "tests/snapshots/${background}.txt"; done
#   nvim --headless --clean --cmd "set rtp+=${PWD}" -l tests/palette.lua > tests/snapshots/palette.txt

set -euo pipefail

cd "$(dirname "$0")/.."

status=0
for background in dark light; do
    expected_output_file="tests/snapshots/${background}.txt"
    actual_output="$(nvim --headless --clean --cmd "set rtp+=${PWD}" -l tests/snapshot.lua "${background}")"

    # Command substitution strips all trailing newlines, so don't forget the '\n'.
    if printf '%s\n' "${actual_output}" \
        | diff --unified \
        --label "expected (${expected_output_file}, ${background})" \
        --label "actual (${background})" \
        "${expected_output_file}" - ; then

        echo "OK ${expected_output_file}"
    else
        echo "MISMATCH ${expected_output_file}"
        status=1
    fi
done

# Palette keys are part of the public interface: a removed key, or a key that now holds a different
# color, silently changes the colors of users who override or reference it.
palette_file="tests/snapshots/palette.txt"
actual_palette="$(nvim --headless --clean --cmd "set rtp+=${PWD}" -l tests/palette.lua)"

if printf '%s\n' "${actual_palette}" \
    | diff --unified \
    --label "expected (${palette_file})" \
    --label "actual (palette)" \
    "${palette_file}" - ; then

    echo "OK ${palette_file}"
else
    echo "MISMATCH ${palette_file}"

    # Keys present in the snapshot whose line is no longer in the current palette were removed or changed.
    breaking="$(printf '%s\n' "${actual_palette}" | grep --invert-match --fixed-strings --line-regexp --file=- "${palette_file}" || true)"
    if [ -n "${breaking}" ]; then
        echo "BREAKING: these palette keys were removed or changed value (users may reference them):"
        printf '%s\n' "${breaking}" | sed 's/^/  /'
    else
        echo "Only new palette keys were added; regenerate ${palette_file} to record them."
    fi
    status=1
fi

exit "${status}"
