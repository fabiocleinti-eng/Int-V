# Inicia todos os microsserviços e o frontend em janelas separadas
$base = "C:\Users\36129382024.1n\Desktop\Int V"

$services = @(
    @{ name = "ms-usuarios (3002)";   path = "$base\ProjetoIntegradorMicroServi-o"; cmd = "npm run dev" },
    @{ name = "ms-restaurantes (3001)"; path = "$base\API-restaurantes-e-cardapios"; cmd = "npm run dev" },
    @{ name = "ms-pedidos (3003)";     path = "$base\ms-pedidos";                   cmd = "npm run dev" },
    @{ name = "ms-entregadores (3004)"; path = "$base\delivery-entregador";          cmd = "npm run dev" },
    @{ name = "ms-pagamentos (3005)";  path = "$base\Pagamentos-main";              cmd = "npm run dev" },
    @{ name = "Gateway (3080)";        path = "$base\Gateway-Integrador-V\gateway"; cmd = "npm run dev" },
    @{ name = "Frontend NeloreBurguer (5173)"; path = "$base\NeloreBurguer";        cmd = "npm run dev" }
)

foreach ($svc in $services) {
    Start-Process powershell -ArgumentList "-NoExit", "-Command", "cd '$($svc.path)'; $($svc.cmd)" `
        -WindowStyle Normal
    Write-Host "Iniciando: $($svc.name)" -ForegroundColor Green
    Start-Sleep -Milliseconds 400
}

Write-Host ""
Write-Host "Todos os servicos foram iniciados!" -ForegroundColor Cyan
Write-Host ""
Write-Host "  ms-usuarios     -> http://localhost:3002"
Write-Host "  ms-restaurantes -> http://localhost:3001"
Write-Host "  ms-pedidos      -> http://localhost:3003"
Write-Host "  ms-entregadores -> http://localhost:3004"
Write-Host "  ms-pagamentos   -> http://localhost:3005"
Write-Host "  Gateway         -> http://localhost:3080"
Write-Host "  Frontend        -> http://localhost:5173"
