"""The one way the Headroom setup step reads from PyPI or a container registry: a bounded request, retried when the failure is transient."""

import http.client
import time
import urllib.error
import urllib.request

# The same attempts and spacing as the GitHub API reads in action.yml.
API_ATTEMPTS = 3
API_RETRY_SECONDS = 2
REQUEST_TIMEOUT_SECONDS = 10


def fetch(request: "str | urllib.request.Request") -> bytes:
    """Returns the response body of a URL or Request.

    A network error, a truncated response, a 429 or a 5xx is retried up to API_ATTEMPTS requests in all. Any other HTTP status is raised at once. The last failure is raised when every attempt fails.
    """
    attempt = 1
    while True:
        try:
            with urllib.request.urlopen(request, timeout=REQUEST_TIMEOUT_SECONDS) as response:
                return response.read()
        except (OSError, http.client.HTTPException) as error:
            permanent = isinstance(error, urllib.error.HTTPError) and error.code < 500 and error.code != 429
            if permanent or attempt == API_ATTEMPTS:
                raise
            url = request if isinstance(request, str) else request.full_url
            print(f"Request to {url.split('?')[0]} failed (attempt {attempt}/{API_ATTEMPTS}): {error}", flush=True)
            time.sleep(API_RETRY_SECONDS)
            attempt += 1
