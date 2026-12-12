param(
    [switch]$NoPush=$false
)

try {
    . ./set-vars.ps1
    pushd ../src

    echo "Building images with build number tag: $env:BUILD_NUMBER"
    docker compose $buildComposeFiles build --pull
    
    if ($LASTEXITCODE -ne 0) {
        echo "*** Build FAILED"
        exit 1
    }

    if (-not $NoPush) {
        echo "Pushing images with build number tag: $env:BUILD_NUMBER"
        docker compose $buildComposeFiles push
    }
}
finally {
    popd
}