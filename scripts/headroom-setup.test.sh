#!/usr/bin/env bash
# Tests for action.yml's "Start Headroom compression proxy" step: every network operation in it is bounded or retried, and each failure names its own cause. Runs the step's own script against stub python3, pip, docker, curl and timeout commands.
#
# Usage: bash scripts/headroom-setup.test.sh
set -euo pipefail

source "$(dirname "${BASH_SOURCE[0]}")/test-helpers.sh"

real_python="$(command -v python3)"
stubs="${work_dir}/stubs"
mkdir -p "$stubs"

# The step's fixed /tmp paths are redirected into the scratch directory, so a test never touches a real proxy on this machine.
step_script headroom > "${work_dir}/original.sh"
sed "s|/tmp/headroom|${work_dir}/headroom|g" "${work_dir}/original.sh" > "${work_dir}/headroom.sh"
if grep -q '/tmp/headroom' "${work_dir}/headroom.sh" || ! grep -q "${work_dir}/headroom-venv" "${work_dir}/headroom.sh"; then
  echo "could not redirect the step's /tmp paths" >&2
  exit 1
fi

# python3: `-m venv` creates a venv holding the pip and headroom stubs; a heredoc script runs on the real interpreter with urlopen and sleep faked (sitecustomize.py below). Each call records whether it was isolated (-I).
cat > "${stubs}/python3" <<EOF_STUB
#!/usr/bin/env bash
isolated=no
if [ "\$1" = "-I" ]; then isolated=yes; shift; fi
echo "\${isolated} \$1" >> "${work_dir}/python-calls"
if [ "\$1" = "-m" ]; then
  mkdir -p "\$3/bin"
  cp "${stubs}/pip" "${stubs}/headroom" "\$3/bin/"
  exit 0
fi
PYTHONPATH="${stubs}" PYTHONDONTWRITEBYTECODE=1 exec "${real_python}" "\$@"
EOF_STUB

cat > "${stubs}/sitecustomize.py" <<'EOF_STUB'
import io
import json
import os
import time
import urllib.error
import urllib.request

time.sleep = lambda seconds: None


def fake_urlopen(request, timeout=None):
    url = request if isinstance(request, str) else request.full_url
    with open(os.environ["FETCH_LOG"], "a") as log:
        log.write(url + "\n")
    with open(os.environ["FETCH_LOG"]) as log:
        count = len(log.readlines())
    if count <= int(os.environ.get("FETCH_FAILURES", "0")):
        status = os.environ.get("FETCH_STATUS")
        if status:
            raise urllib.error.HTTPError(url, int(status), "stub", {}, None)
        raise urllib.error.URLError("handshake operation timed out")
    published = os.environ.get("PUBLISHED", "2020-01-01T00:00:00Z")
    if "/manifests/" in url:
        body = {"config": {"digest": "sha256:c0"}}
    elif "/blobs/" in url:
        body = {"created": published}
    else:
        body = {"urls": [{"upload_time_iso_8601": published}]}
    return io.BytesIO(json.dumps(body).encode())


urllib.request.urlopen = fake_urlopen
EOF_STUB

# pip and docker run sleep for STALL_SECONDS before finishing with their own status.
cat > "${stubs}/pip" <<EOF_STUB
#!/usr/bin/env bash
echo "\$*" >> "${work_dir}/pip-calls"
[ -z "\${STALL_SECONDS:-}" ] || exec sleep "\$STALL_SECONDS"
exit "\${PIP_STATUS:-0}"
EOF_STUB
cat > "${stubs}/docker" <<EOF_STUB
#!/usr/bin/env bash
[ -z "\${STALL_SECONDS:-}" ] || exec sleep "\$STALL_SECONDS"
exit "\${DOCKER_STATUS:-0}"
EOF_STUB
printf '#!/usr/bin/env bash\nexit 0\n' > "${stubs}/headroom"

# curl records its arguments, so the readiness probe's own bound can be checked.
cat > "${stubs}/curl" <<EOF_STUB
#!/usr/bin/env bash
echo "\$*" >> "${work_dir}/curl-calls"
EOF_STUB

# timeout: records the limit it was given and applies STUB_LIMIT seconds in its place, exiting 124 as GNU timeout does. The stand-in leaves a loaded machine time to start a stub that does not stall.
cat > "${stubs}/timeout" <<EOF_STUB
#!/usr/bin/env bash
while [[ "\$1" == --* ]]; do shift; done
echo "\$1" >> "${work_dir}/timeout-limits"
shift
"\$@" &
child=\$!
(sleep 5; touch "${work_dir}/timed-out.\$\$"; kill "\$child" 2>/dev/null) > /dev/null 2>&1 &
status=0
wait "\$child" || status=\$?
[ ! -e "${work_dir}/timed-out.\$\$" ] || exit 124
exit "\$status"
EOF_STUB
chmod +x "${stubs}"/{python3,pip,docker,curl,timeout,headroom}

# Runs the step with the given extra environment and prints its exit status; the log is $work_dir/stdout.
run_headroom() {
  rm -rf "${work_dir}"/{python-calls,pip-calls,curl-calls,timeout-limits,fetches,headroom-venv}
  : > "${work_dir}/fetches"
  : > "${work_dir}/pip-calls"
  local status=0
  env -i PATH="${stubs}:${PATH}" ACTION_PATH="$repo_root" GITHUB_ENV="${work_dir}/github-env" FETCH_LOG="${work_dir}/fetches" \
    HEADROOM_INSTALL_METHOD=pip HEADROOM_VERSION=1.2.3 HEADROOM_IMAGE="ghcr.io/owner/image@sha256:abc123" HEADROOM_PORT=8787 \
    "$@" bash "${work_dir}/headroom.sh" > "${work_dir}/stdout" 2>&1 || status=$?
  echo "$status"
}
log() { cat "${work_dir}/stdout"; }
fetch_count() { wc -l < "${work_dir}/fetches" | tr -d ' '; }

expect_equal "a healthy pip install succeeds" "0" "$(run_headroom)"
expect_contains "the install runs under a time limit" "180" "$(cat "${work_dir}/timeout-limits" 2>/dev/null || true)"
expect_contains "the readiness probe bounds each request" "--max-time" "$(cat "${work_dir}/curl-calls")"
expect_equal "every python3 call is isolated from the checkout" "" "$(grep '^no' "${work_dir}/python-calls" || true)"

expect_equal "a stalled pip install fails the step" "1" "$(run_headroom STALL_SECONDS=60)"
expect_contains "a stalled pip install says what timed out" "::error::pip install of headroom-ai==1.2.3 did not finish within 180 seconds" "$(log)"

expect_equal "a failing pip install keeps its own status" "3" "$(run_headroom PIP_STATUS=3)"
expect_contains "a failing pip install is not reported as a stall" "::error::pip install of headroom-ai==1.2.3 failed with status 3" "$(log)"

expect_equal "a PyPI request that fails twice then succeeds passes" "0" "$(run_headroom FETCH_FAILURES=2)"
expect_equal "it took three requests" "3" "$(fetch_count)"

expect_equal "a PyPI request that keeps failing fails the step" "1" "$(run_headroom FETCH_FAILURES=9)"
expect_equal "it stops after three requests" "3" "$(fetch_count)"
expect_contains "the failure names the fetch" "::error::Could not fetch PyPI metadata" "$(log)"
expect_equal "nothing is installed when the age is unknown" "" "$(cat "${work_dir}/pip-calls")"

expect_equal "a server error is retried" "0" "$(run_headroom FETCH_FAILURES=1 FETCH_STATUS=503)"
expect_equal "a missing release fails" "1" "$(run_headroom FETCH_FAILURES=9 FETCH_STATUS=404)"
expect_equal "a missing release is not retried" "1" "$(fetch_count)"

expect_equal "a too-new release is refused" "1" "$(run_headroom PUBLISHED=2999-01-01T00:00:00Z)"
expect_equal "a too-new release is not retried" "1" "$(fetch_count)"

expect_equal "a docker start with a transient registry failure succeeds" "0" "$(run_headroom HEADROOM_INSTALL_METHOD=docker FETCH_FAILURES=2)"
expect_equal "a stalled docker run fails the step" "1" "$(run_headroom HEADROOM_INSTALL_METHOD=docker STALL_SECONDS=60)"
expect_contains "a stalled docker run says what timed out" "did not finish within 180 seconds" "$(log)"
expect_equal "a failing docker run keeps its own status" "125" "$(run_headroom HEADROOM_INSTALL_METHOD=docker DOCKER_STATUS=125)"

finish
