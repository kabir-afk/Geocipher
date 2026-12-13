$ErrorActionPreference = 'Stop'
Set-Location -LiteralPath $PSScriptRoot

function Invoke-Git {
    param([Parameter(ValueFromRemainingArguments = $true)][string[]]$GitArgs)

    & git @GitArgs
    if ($LASTEXITCODE -ne 0) {
        throw "git $($GitArgs -join ' ') failed with exit code $LASTEXITCODE"
    }
}

Invoke-Git init

Invoke-Git submodule add https://github.com/kabir-afk/Geocipher-backend.git .\Geocipher-backend
Invoke-Git commit -m 'added backend submodule'

Invoke-Git submodule add https://github.com/kabir-afk/Geocipher-frontend.git .\Geocipher-frontend
Invoke-Git commit -m 'added frontend submodule'

Invoke-Git add .\infra\
Invoke-Git commit -m 'chore : contains all infra files'

Invoke-Git add .\remote-backend\
Invoke-Git add .\.gitignore
Invoke-Git add .\compose.yml
Invoke-Git add .\setup.ps1
Invoke-Git commit -m 'feat : compose file for running all the containers'

Invoke-Git branch -M main
Invoke-Git remote add origin https://github.com/kabir-afk/Geocipher.git
Invoke-Git push -u origin main
