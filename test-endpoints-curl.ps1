# Script de Teste - Endpoints do Sistema Spring Cloud (usando curl.exe nativo)
# Execute este script após iniciar todos os serviços

Write-Host "=====================================" -ForegroundColor Cyan
Write-Host "  TESTES - Sistema Spring Cloud" -ForegroundColor Cyan
Write-Host "=====================================" -ForegroundColor Cyan
Write-Host ""

# ====================
# SERVIÇO DE USUÁRIOS
# ====================
Write-Host ""
Write-Host ">>> SERVICO DE USUARIOS - ALUNOS" -ForegroundColor Yellow
Write-Host ""

Write-Host "1. Listar todos os alunos" -ForegroundColor Green
Write-Host "URL: http://localhost:8081/alunos" -ForegroundColor Gray
curl.exe -s http://localhost:8081/alunos
Write-Host ""

Write-Host "2. Buscar aluno por ID (ID: 1 - Joao Silva)" -ForegroundColor Green
Write-Host "URL: http://localhost:8081/alunos/1" -ForegroundColor Gray
curl.exe -s http://localhost:8081/alunos/1
Write-Host ""

Write-Host "3. Buscar perfil completo do aluno (ID: 1 - Joao Silva com notas)" -ForegroundColor Green
Write-Host "URL: http://localhost:8081/alunos/1/perfil-completo" -ForegroundColor Gray
curl.exe -s http://localhost:8081/alunos/1/perfil-completo
Write-Host ""

Write-Host "4. Buscar perfil completo do aluno (ID: 2 - Maria Santos com notas)" -ForegroundColor Green
Write-Host "URL: http://localhost:8081/alunos/2/perfil-completo" -ForegroundColor Gray
curl.exe -s http://localhost:8081/alunos/2/perfil-completo
Write-Host ""

Write-Host ""
Write-Host ">>> SERVICO DE USUARIOS - PROFESSORES" -ForegroundColor Yellow
Write-Host ""

Write-Host "5. Listar todos os professores" -ForegroundColor Green
Write-Host "URL: http://localhost:8081/professores" -ForegroundColor Gray
curl.exe -s http://localhost:8081/professores
Write-Host ""

Write-Host "6. Buscar professor por ID (ID: 6 - Prof. Roberto Lima)" -ForegroundColor Green
Write-Host "URL: http://localhost:8081/professores/6" -ForegroundColor Gray
curl.exe -s http://localhost:8081/professores/6
Write-Host ""

# ====================
# SERVIÇO DE NOTAS
# ====================
Write-Host ""
Write-Host ">>> SERVICO DE NOTAS" -ForegroundColor Yellow
Write-Host ""

Write-Host "7. Listar todas as notas" -ForegroundColor Green
Write-Host "URL: http://localhost:8082/notas" -ForegroundColor Gray
curl.exe -s http://localhost:8082/notas
Write-Host ""

Write-Host "8. Buscar notas por aluno (Aluno ID: 1 - Joao Silva)" -ForegroundColor Green
Write-Host "URL: http://localhost:8082/notas/aluno/1" -ForegroundColor Gray
curl.exe -s http://localhost:8082/notas/aluno/1
Write-Host ""

Write-Host "9. Buscar notas por disciplina (Programacao I)" -ForegroundColor Green
Write-Host "URL: http://localhost:8082/notas/disciplina/Programacao%20I" -ForegroundColor Gray
curl.exe -s "http://localhost:8082/notas/disciplina/Programação I"
Write-Host ""

Write-Host "10. Buscar notas lancadas por professor (Professor ID: 6)" -ForegroundColor Green
Write-Host "URL: http://localhost:8082/notas/professor/6" -ForegroundColor Gray
curl.exe -s http://localhost:8082/notas/professor/6
Write-Host ""

Write-Host "11. Calcular media do aluno (Aluno ID: 1)" -ForegroundColor Green
Write-Host "URL: http://localhost:8082/notas/aluno/1/media" -ForegroundColor Gray
curl.exe -s http://localhost:8082/notas/aluno/1/media
Write-Host ""

Write-Host "12. Calcular media da disciplina (Estrutura de Dados)" -ForegroundColor Green
Write-Host "URL: http://localhost:8082/notas/disciplina/Estrutura%20de%20Dados/media" -ForegroundColor Gray
curl.exe -s "http://localhost:8082/notas/disciplina/Estrutura de Dados/media"
Write-Host ""

# ====================
# TESTES DE CRIAÇÃO (POST)
# ====================
Write-Host ""
Write-Host ">>> TESTES DE CRIACAO (POST)" -ForegroundColor Yellow
Write-Host ""

Write-Host "13. Criar novo aluno" -ForegroundColor Green
Write-Host "URL: http://localhost:8081/alunos" -ForegroundColor Gray
curl.exe -s -X POST http://localhost:8081/alunos -H "Content-Type: application/json" -d '{\"nome\":\"Lucas Ferreira\",\"email\":\"lucas.ferreira@email.com\",\"tipo\":\"ALUNO\",\"matricula\":\"2023006\",\"curso\":\"Ciencia da Computacao\"}'
Write-Host ""

Write-Host "14. Criar novo professor" -ForegroundColor Green
Write-Host "URL: http://localhost:8081/professores" -ForegroundColor Gray
curl.exe -s -X POST http://localhost:8081/professores -H "Content-Type: application/json" -d '{\"nome\":\"Profa. Juliana Rocha\",\"email\":\"juliana.rocha@email.com\",\"tipo\":\"PROFESSOR\",\"departamento\":\"Computacao\",\"siape\":\"SIAPE004\"}'
Write-Host ""

Write-Host "15. Criar nova nota" -ForegroundColor Green
Write-Host "URL: http://localhost:8082/notas" -ForegroundColor Gray
$dataAtual = (Get-Date).ToString("yyyy-MM-ddTHH:mm:ss")
curl.exe -s -X POST http://localhost:8082/notas -H "Content-Type: application/json" -d "{`"valor`":9.0,`"disciplina`":`"Inteligencia Artificial`",`"tipoAvaliacao`":`"TRABALHO`",`"dataAvaliacao`":`"$dataAtual`",`"dataLancamento`":`"$dataAtual`",`"alunoId`":1,`"professorId`":6}"
Write-Host ""

# ====================
# EUREKA SERVER
# ====================
Write-Host ""
Write-Host ">>> EUREKA SERVER - SERVICOS REGISTRADOS" -ForegroundColor Yellow
Write-Host ""

Write-Host "16. Verificar servicos registrados no Eureka" -ForegroundColor Green
Write-Host "URL: http://localhost:8761" -ForegroundColor Gray
Write-Host "Acesse o navegador: http://localhost:8761" -ForegroundColor Cyan
Write-Host ""

# ====================
# API GATEWAY
# ====================
Write-Host ""
Write-Host ">>> API GATEWAY - ACESSO VIA GATEWAY" -ForegroundColor Yellow
Write-Host ""

Write-Host "17. Acessar alunos via Gateway" -ForegroundColor Green
Write-Host "URL: http://localhost:8080/servico-usuarios/alunos" -ForegroundColor Gray
curl.exe -s http://localhost:8080/servico-usuarios/alunos
Write-Host ""

Write-Host "18. Acessar notas via Gateway" -ForegroundColor Green
Write-Host "URL: http://localhost:8080/servico-notas/notas" -ForegroundColor Gray
curl.exe -s http://localhost:8080/servico-notas/notas
Write-Host ""

# ====================
# ZIPKIN
# ====================
Write-Host ""
Write-Host ">>> ZIPKIN - DISTRIBUTED TRACING" -ForegroundColor Yellow
Write-Host ""

Write-Host "19. Verificar traces no Zipkin" -ForegroundColor Green
Write-Host "URL: http://localhost:9411" -ForegroundColor Gray
Write-Host "Acesse o navegador: http://localhost:9411" -ForegroundColor Cyan
Write-Host ""

Write-Host "=====================================" -ForegroundColor Cyan
Write-Host "  TESTES CONCLUIDOS!" -ForegroundColor Cyan
Write-Host "=====================================" -ForegroundColor Cyan
