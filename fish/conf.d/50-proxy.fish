# Route tool traffic through the local xray instance.
# HTTP inbound :10808, SOCKS5 inbound :10809. `socks5h` sends DNS through the proxy.
set -gx HTTP_PROXY http://127.0.0.1:10808
set -gx HTTPS_PROXY http://127.0.0.1:10808
set -gx ALL_PROXY socks5h://127.0.0.1:10809
set -gx http_proxy $HTTP_PROXY
set -gx https_proxy $HTTPS_PROXY
set -gx all_proxy $ALL_PROXY
set -gx NO_PROXY localhost,127.0.0.1,::1
set -gx no_proxy $NO_PROXY
