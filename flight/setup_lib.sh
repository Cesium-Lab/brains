#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR=$( cd -- "$( dirname -- "${BASH_SOURCE[0]}" )" &> /dev/null && pwd )
EIGEN_DIR="${SCRIPT_DIR}/src/third-party/eigen"

# src/third-party is gitignored, so it may not exist on a fresh checkout
mkdir -p "${SCRIPT_DIR}/src/third-party"
cd "${SCRIPT_DIR}/src/third-party"

rm -rf eigen/
git clone --depth 1 https://gitlab.com/libeigen/eigen.git

# Some directories are not needed for embedded stuff. Anything containing .cpp/.c files
# must go, since build_src_filter compiles everything under third-party/.
for d in bench benchmarks blas contrib demos doc failtest lapack test scripts unsupported; do
    rm -rf "${EIGEN_DIR:?}/${d}"
done

cd "${SCRIPT_DIR}/lib/"
git clone --depth 1 https://github.com/ETLCPP/etl.git
mv "${SCRIPT_DIR}/lib/etl" "${SCRIPT_DIR}/lib/Embedded Template Library"
