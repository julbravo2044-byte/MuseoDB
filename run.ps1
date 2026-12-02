$ErrorActionPreference = "Stop"
New-Item -ItemType Directory -Force results | Out-Null
foreach ($f in @("01_staging","02_cleaning","03_eda","04_schema","05_migration","06_advanced","07_integrity")) {
 docker compose exec -T -w /project db psql -U museum -d museodb -v ON_ERROR_STOP=1 -f "sql/$f.sql" | Tee-Object "results/$f.txt"
 if ($LASTEXITCODE -ne 0) { throw "Falló $f" }
}
