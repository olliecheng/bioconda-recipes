#!/bin/bash
set -euxo pipefail

export CARGO_NET_GIT_FETCH_WITH_CLI=true
export CARGO_HOME="$(pwd)/.cargo"

# spoa defaults to -march=native, which is not portable. The "nonative" feature
# turns that off; on x86_64 keep SSE4.1 so spoa still uses its SIMD path, matching
# bioconda's own spoa recipe (spoa_optimize_for_portability).
if [[ "$(uname -m)" == "x86_64" ]]; then
    export CFLAGS="${CFLAGS} -msse4.1"
    export CXXFLAGS="${CXXFLAGS} -msse4.1"
fi

cargo-bundle-licenses --format yaml --output THIRDPARTY.yml

RUST_BACKTRACE=1 cargo install --no-track --verbose --root "${PREFIX}" --path . --features nonative
