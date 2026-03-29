pkgdesc="Open-source language server for both C# and Visual Basic"

pkgver() {
    base_url="$(curl -fsSL https://pkgs.dev.azure.com/azure-public/vside/_packaging/vs-impl/nuget/v3/index.json | jq '.resources[] | select(.["@type"] == "RegistrationsBaseUrl/Versioned") | .["@id"]' -r)"
    curl -fsSL "${base_url}microsoft.codeanalysis.languageserver.linux-x64" | jq '.items | map(.items) | flatten | map(.catalogEntry.version) | .[]' -r | sort -V | tail -n1
}

source() {
    base_url="$(curl -fsSL https://pkgs.dev.azure.com/azure-public/vside/_packaging/vs-impl/nuget/v3/index.json | jq '.resources[] | select(.["@type"] == "RegistrationsBaseUrl/Versioned") | .["@id"]' -r)"
    url="$(curl -fsSL "${base_url}microsoft.codeanalysis.languageserver.linux-x64/${pkgver}.json" | jq '.packageContent' -r)"
    echo "roslyn.zip::${url}"  # nupkg
}

package() {
    mkdir -p "${pkg}/opt/roslyn"
    cp -lR "${src}/roslyn/." "${pkg}/opt/roslyn/"
}
