$ErrorActionPreference = "Stop"

# Define paths
$ScriptPath = "$PSScriptRoot\..\src\ui-ux-pro-max\scripts\search.py"
$ProjectName = "Amalis Cafeteria"
$Keywords = "cafeteria artesanal premium dark elegant sensory pastry bakery sophisticated"

Write-Host "Generando Sistema de Diseño para: $ProjectName"
Write-Host "Keywords: $Keywords"
Write-Host "------------------------------------------------"

# Check if python is available
if (-not (Get-Command python -ErrorAction SilentlyContinue)) {
    Write-Error "Python no encontrado. Por favor instala Python para usar este skill."
    exit 1
}

# Run the design system generation
python $ScriptPath "$Keywords" --design-system --persist -p "$ProjectName"

if ($LASTEXITCODE -eq 0) {
    Write-Host "------------------------------------------------"
    Write-Host "✅ Sistema de Diseño generado exitosamente en design-system/amalis-cafeteria/MASTER.md"
}
else {
    Write-Host "❌ Error generando el sistema de diseño."
    exit $LASTEXITCODE
}
