function wgproxy --description 'Expose a WireGuard tunnel as a local SOCKS5 proxy'
    if test (count $argv) -ne 1
        echo 'Usage: wgproxy <wireguard.conf>' >&2
        return 1
    end

    awk '
        { sub(/\r$/, "") }
        /^[[:space:]]*MTU[[:space:]]*=/ { next }
        { print }
        /^[[:space:]]*\[Interface\][[:space:]]*$/ {
            print "MTU = 1200"
        }
        END {
            print "\n[Socks5]"
            print "BindAddress = 127.0.0.1:1080"
        }
    ' < "$argv[1]" | wireproxy --config /dev/stdin
end
