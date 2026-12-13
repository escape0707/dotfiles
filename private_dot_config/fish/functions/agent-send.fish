function agent-send
    set -l remote agents-transfer
    set -l client_id 237458734043-3mnki7jq671avgqn03mk1jjp5ah2n69r.apps.googleusercontent.com
    set -l root_id 1FlItZ0Qxv70s5lrJWwRKjjzLukdDcG-e

    for dependency in rclone jq md5sum sha256sum realpath stat od tr
        if not type -q $dependency
            echo "Missing dependency: $dependency" >&2
            return 1
        end
    end

    if test "$argv[1]" = setup
        set -e argv[1]
        argparse headless -- $argv; or return 2
        test (count $argv) -eq 0; or return 2
        set -l remotes (rclone listremotes); or return 1
        if not contains -- "$remote:" $remotes
            read --silent --local --prompt-str 'OAuth Client Secret: ' secret; or return 1
            test -n "$secret"; or return 1
            set -l local_auth true
            set -q _flag_headless; and set local_auth false
            rclone config create $remote drive \
                client_id "$client_id" client_secret "$secret" \
                scope drive.file root_folder_id "$root_id" \
                config_is_local=$local_auth --no-output
            set -l result $status
            set -e secret
            test $result -eq 0; or return $result
        end
        _agent_send_check $client_id $root_id; or return 1
        rclone lsf "$remote:" --max-depth 1 >/dev/null; or return 1
        echo 'Transfer remote ready.'
        return 0
    end

    argparse 'k/keep' -- $argv; or return 2
    if test (count $argv) -ne 1
        echo 'Usage: agent-send [--keep] <file> | agent-send setup [--headless]' >&2
        return 2
    end

    if not test -f "$argv[1]"; or test -L "$argv[1]"
        echo 'Expected a regular file, not a symlink.' >&2
        return 1
    end
    set -l file (realpath -e -- "$argv[1]" | string collect); or return 1
    set -l temp /tmp
    set -q TMPDIR[1]; and set temp "$TMPDIR"
    set temp (realpath -e -- "$temp" | string collect); or return 1
    if not set -q _flag_keep
        if test "$temp" = /; or not string match -rq -- '^'(string escape --style=regex -- "$temp")'/' "$file"
            echo 'Outside system temp directory; use --keep.' >&2
            return 1
        end
    end

    _agent_send_check $client_id $root_id; or return 1
    set -l before (stat --format='%d:%i:%s:%y:%z' -- "$file"); or return 1
    set -l size (stat --format='%s' -- "$file"); or return 1
    set -l md5 (md5sum < "$file"); or return 1
    set -l sha256 (sha256sum < "$file"); or return 1
    set md5 (string sub --length 32 "$md5")
    set sha256 (string sub --length 64 "$sha256")
    set -l unique (od -An -N16 -tx1 /dev/urandom | tr -d ' \n')
    string match -rq '^[0-9a-f]{32}$' -- "$unique"; or return 1
    set -l name "$unique-"(path basename -- "$file")

    rclone copyto "$file" "$remote:$name" --immutable; or return 1
    set -l metadata (rclone lsjson "$remote:" --files-only --hash-type MD5 | string collect)
    test $pipestatus[1] -eq 0; or return 1
    set -l id (printf '%s\n' "$metadata" | jq -er \
        --arg name "$name" --arg md5 "$md5" --argjson size "$size" \
        '[.[] | select(.Name == $name)] | select(length == 1) | .[0] |
         select(.Size == $size and (.Hashes.md5 // .Hashes.MD5) == $md5) |
         .ID | strings | select(test("^[A-Za-z0-9_-]+$"))')
    or begin
        echo 'Remote verification failed; local file retained.' >&2
        return 1
    end

    set -l receipt (printf 'Google Drive: https://drive.google.com/file/d/%s/view\nSHA256: %s\n' "$id" "$sha256" | string collect)
    printf '%s\n' "$receipt"
    if not set -q _flag_keep
        if test "$before" != (stat --format='%d:%i:%s:%y:%z' -- "$file")
            echo 'Local file changed; retained.' >&2
            return 1
        end
        command rm -- "$file"; or return 1
        echo 'Local cleanup: PASS' >&2
    end
    for clipboard in clip.exe wl-copy termux-clipboard-set
        if type -q $clipboard
            printf '%s\n' "$receipt" | $clipboard; and return 0
        end
    end
    echo 'Clipboard unavailable; copy the receipt above.' >&2
    return 0
end

function _agent_send_check --argument-names client_id root_id
    rclone config dump | jq -e --arg client "$client_id" --arg root "$root_id" \
        '.["agents-transfer"] | .type == "drive" and .scope == "drive.file" and
         .client_id == $client and .root_folder_id == $root' >/dev/null
    or begin
        echo 'Transfer remote missing or misconfigured; run agent-send setup.' >&2
        return 1
    end
end
