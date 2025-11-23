# Script de Teste - Endpoints do Sistema Spring Cloud
# Execute este script após iniciar todos os serviços

Write-Host "=====================================" -ForegroundColor Cyan
Write-Host "  TESTES - Sistema Spring Cloud" -ForegroundColor Cyan
Write-Host "=====================================" -ForegroundColor Cyan
Write-Host ""

# Função para exibir título
function Show-Title {
    param([string]$title)
    Write-Host ""
    Write-Host ">>> $title" -ForegroundColor Yellow
    Write-Host ""
}

# Função para executar requisição e exibir resultado
function Test-Endpoint {
    param(
        [string]$description,
        [string]$url
    )
    Write-Host "  $description" -ForegroundColor Green
    Write-Host "  URL: $url" -ForegroundColor Gray
    try {
        $response = Invoke-RestMethod -Uri $url -Method Get -ErrorAction Stop
        $response | ConvertTo-Json -Depth 10
    } catch {
        Write-Host "  ERRO: $_" -ForegroundColor Red
    }
    Write-Host ""
}

# ====================
# SERVIÇO DE USUÁRIOS
# ====================
Show-Title "SERVIÇO DE USUÁRIOS - ALUNOS"

Test-Endpoint "1. Listar todos os alunos" "http://localhost:8081/alunos"

Test-Endpoint "2. Buscar aluno por ID (ID: 1 - João Silva)" "http://localhost:8081/alunos/1"

Test-Endpoint "3. Buscar perfil completo do aluno (ID: 1 - João Silva com notas)" "http://localhost:8081/alunos/1/perfil-completo"

Test-Endpoint "4. Buscar perfil completo do aluno (ID: 2 - Maria Santos com notas)" "http://localhost:8081/alunos/2/perfil-completo"

Show-Title "SERVIÇO DE USUÁRIOS - PROFESSORES"

Test-Endpoint "5. Listar todos os professores" "http://localhost:8081/professores"

Test-Endpoint "6. Buscar professor por ID (ID: 6 - Prof. Roberto Lima)" "http://localhost:8081/professores/6"

# ====================
# SERVIÇO DE NOTAS
# ====================
Show-Title "SERVIÇO DE NOTAS"

Test-Endpoint "7. Listar todas as notas" "http://localhost:8082/notas"

Test-Endpoint "8. Buscar notas por aluno (Aluno ID: 1 - João Silva)" "http://localhost:8082/notas/aluno/1"

Test-Endpoint "9. Buscar notas por disciplina (Programação I)" "http://localhost:8082/notas/disciplina/Programação I"

Test-Endpoint "10. Buscar notas lançadas por professor (Professor ID: 6)" "http://localhost:8082/notas/professor/6"

Test-Endpoint "11. Calcular média do aluno (Aluno ID: 1)" "http://localhost:8082/notas/aluno/1/media"

Test-Endpoint "12. Calcular média da disciplina (Estrutura de Dados)" "http://localhost:8082/notas/disciplina/Estrutura de Dados/media"

# ====================
# TESTES DE CRIAÇÃO (POST)
# ====================
Show-Title "TESTES DE CRIAÇÃO (POST)"

Write-Host "  13. Criar novo aluno" -ForegroundColor Green
Write-Host "  URL: http://localhost:8081/alunos" -ForegroundColor Gray
$novoAluno = @{
    nome = "Lucas Ferreira"
    email = "lucas.ferreira@email.com"
    tipo = "ALUNO"
    matricula = "2023006"
    curso = "Ciência da Computação"
}

try {
    $response = Invoke-RestMethod -Uri "http://localhost:8081/alunos" -Method Post -Body ($novoAluno | ConvertTo-Json) -ContentType "application/json" -ErrorAction Stop
    $response | ConvertTo-Json
} catch {
    Write-Host "  ERRO: $_" -ForegroundColor Red
}
Write-Host ""

Write-Host "  14. Criar novo professor" -ForegroundColor Green
Write-Host "  URL: http://localhost:8081/professores" -ForegroundColor Gray
$novoProfessor = @{
    nome = "Profa. Juliana Rocha"
    email = "juliana.rocha@email.com"
    tipo = "PROFESSOR"
    departamento = "Computação"
    siape = "SIAPE004"
}

try {
    $response = Invoke-RestMethod -Uri "http://localhost:8081/professores" -Method Post -Body ($novoProfessor | ConvertTo-Json) -ContentType "application/json" -ErrorAction Stop
    $response | ConvertTo-Json
} catch {
    Write-Host "  ERRO: $_" -ForegroundColor Red
}
Write-Host ""

Write-Host "  15. Criar nova nota" -ForegroundColor Green
Write-Host "  URL: http://localhost:8082/notas" -ForegroundColor Gray
$novaNota = @{
    valor = 9.0
    disciplina = "Inteligência Artificial"
    tipoAvaliacao = "TRABALHO"
    dataAvaliacao = (Get-Date).ToString("yyyy-MM-ddTHH:mm:ss")
    dataLancamento = (Get-Date).ToString("yyyy-MM-ddTHH:mm:ss")
    alunoId = 1
    professorId = 6
}

try {
    $response = Invoke-RestMethod -Uri "http://localhost:8082/notas" -Method Post -Body ($novaNota | ConvertTo-Json) -ContentType "application/json" -ErrorAction Stop
    $response | ConvertTo-Json
} catch {
    Write-Host "  ERRO: $_" -ForegroundColor Red
}
Write-Host ""

# ====================
# EUREKA SERVER
# ====================
Show-Title "EUREKA SERVER - SERVIÇOS REGISTRADOS"

Write-Host "  16. Verificar serviços registrados no Eureka" -ForegroundColor Green
Write-Host "  URL: http://localhost:8761" -ForegroundColor Gray
Write-Host "  Acesse o navegador: http://localhost:8761" -ForegroundColor Cyan
Write-Host ""

# ====================
# API GATEWAY
# ====================
Show-Title "API GATEWAY - ACESSO VIA GATEWAY"

Write-Host "  17. Acessar alunos via Gateway" -ForegroundColor Green
Write-Host "  URL: http://localhost:8080/servico-usuarios/alunos" -ForegroundColor Gray
try {
    $response = Invoke-RestMethod -Uri "http://localhost:8080/servico-usuarios/alunos" -Method Get -ErrorAction Stop
    $response | ConvertTo-Json -Depth 10
} catch {
    Write-Host "  ERRO: $_" -ForegroundColor Red
}
Write-Host ""

Write-Host "  18. Acessar notas via Gateway" -ForegroundColor Green
Write-Host "  URL: http://localhost:8080/servico-notas/notas" -ForegroundColor Gray
try {
    $response = Invoke-RestMethod -Uri "http://localhost:8080/servico-notas/notas" -Method Get -ErrorAction Stop
    $response | ConvertTo-Json -Depth 10
} catch {
    Write-Host "  ERRO: $_" -ForegroundColor Red
}
Write-Host ""

# ====================
# ZIPKIN
# ====================
Show-Title "ZIPKIN - DISTRIBUTED TRACING"

Write-Host "  19. Verificar traces no Zipkin" -ForegroundColor Green
Write-Host "  URL: http://localhost:9411" -ForegroundColor Gray
Write-Host "  Acesse o navegador: http://localhost:9411" -ForegroundColor Cyan
Write-Host ""

Write-Host "=====================================" -ForegroundColor Cyan
Write-Host "  TESTES CONCLUÍDOS!" -ForegroundColor Cyan
Write-Host "=====================================" -ForegroundColor Cyan
