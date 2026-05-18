try {
    $r = Invoke-WebRequest -Uri 'http://localhost:8888/api/user/test' -UseBasicParsing -TimeoutSec 2
    if ($r.StatusCode -eq 200) { exit 0 }
    exit 1
} catch {
    exit 1
}
