# Declencheur des veilles hebdomadaires, lance par le Planificateur de taches Windows (ouverture de session + toutes les heures).
# Pour chaque veille dont should-run.ps1 dit RUN, appelle le webhook de la tache T3 correspondante, qui ouvre un nouveau thread.
# Un marqueur triggered.txt (date du jour) evite de relancer la meme veille plusieurs fois le meme jour pendant qu'elle tourne.

$ErrorActionPreference = 'Stop'
$root = Join-Path $env:USERPROFILE '.claude'
$log = Join-Path $root 'scripts\veille-trigger.log'
$today = Get-Date -Format yyyy-MM-dd

# Cette methode permet d'ajouter une ligne horodatee au journal lorsqu'une veille est declenchee ou echoue.
function Write-TriggerLog([string]$msg) {
    Add-Content -Path $log -Value ("{0} {1}" -f (Get-Date -Format 'yyyy-MM-dd HH:mm'), $msg)
}

foreach ($name in 'veille-ia', 'veille-claude', 'revue-usage') {
    $dir = Join-Path $root $name
    $urlFile = Join-Path $dir 'webhook-url.txt'
    $marker = Join-Path $dir 'triggered.txt'
    if (-not (Test-Path $urlFile)) { continue }

    try {
        $state = (& pwsh -NoProfile -File (Join-Path $dir 'should-run.ps1')).Trim()
        if ($state -ne 'RUN') { continue }
        if ((Test-Path $marker) -and ((Get-Content $marker -Raw).Trim() -eq $today)) { continue }

        $url = (Get-Content $urlFile -Raw).Trim()
        Invoke-RestMethod -Method Post -Uri $url -ContentType 'application/json' -Body '{"source":"windows-task"}' | Out-Null
        Set-Content -Path $marker -Value $today -NoNewline
        Write-TriggerLog "$name : webhook appele"
    } catch {
        Write-TriggerLog "$name : echec - $($_.Exception.Message)"
    }
}
