function ro --description 'Run a command in a read-only filesystem sandbox'
    if not set -q argv[1]
        echo 'Usage: ro <command> [args...]' >&2
        return 2
    end

    switch (uname -s)
        case Linux
            command bwrap --ro-bind / / --dev /dev --tmpfs /tmp $argv
        case Darwin
            command sandbox-exec -p '(version 1)(allow default)(deny file-write*)(allow file-write* (literal "/dev/null"))' $argv
        case '*'
            echo 'ro: unsupported operating system' >&2
            return 2
    end
end
