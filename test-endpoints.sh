#!/bin/bash
# Script de Teste - Endpoints do Sistema Spring Cloud
# Execute este script após iniciar todos os serviços

echo "====================================="
echo "  TESTES - Sistema Spring Cloud"
echo "====================================="
echo ""

# Cores
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
GRAY='\033[0;37m'
NC='\033[0m' # No Color

# ====================
# SERVIÇO DE USUÁRIOS
# ====================
echo -e "${YELLOW}>>> SERVIÇO DE USUÁRIOS - ALUNOS${NC}\n"

echo -e "${GREEN}1. Listar todos os alunos${NC}"
echo -e "${GRAY}URL: http://localhost:8081/alunos${NC}"
curl -s http://localhost:8081/alunos | jq .
echo ""

echo -e "${GREEN}2. Buscar aluno por ID (ID: 1 - João Silva)${NC}"
echo -e "${GRAY}URL: http://localhost:8081/alunos/1${NC}"
curl -s http://localhost:8081/alunos/1 | jq .
echo ""

echo -e "${GREEN}3. Buscar perfil completo do aluno (ID: 1 - João Silva com notas)${NC}"
echo -e "${GRAY}URL: http://localhost:8081/alunos/1/perfil-completo${NC}"
curl -s http://localhost:8081/alunos/1/perfil-completo | jq .
echo ""

echo -e "${GREEN}4. Buscar perfil completo do aluno (ID: 2 - Maria Santos com notas)${NC}"
echo -e "${GRAY}URL: http://localhost:8081/alunos/2/perfil-completo${NC}"
curl -s http://localhost:8081/alunos/2/perfil-completo | jq .
echo ""

echo -e "${YELLOW}>>> SERVIÇO DE USUÁRIOS - PROFESSORES${NC}\n"

echo -e "${GREEN}5. Listar todos os professores${NC}"
echo -e "${GRAY}URL: http://localhost:8081/professores${NC}"
curl -s http://localhost:8081/professores | jq .
echo ""

echo -e "${GREEN}6. Buscar professor por ID (ID: 6 - Prof. Roberto Lima)${NC}"
echo -e "${GRAY}URL: http://localhost:8081/professores/6${NC}"
curl -s http://localhost:8081/professores/6 | jq .
echo ""

# ====================
# SERVIÇO DE NOTAS
# ====================
echo -e "${YELLOW}>>> SERVIÇO DE NOTAS${NC}\n"

echo -e "${GREEN}7. Listar todas as notas${NC}"
echo -e "${GRAY}URL: http://localhost:8082/notas${NC}"
curl -s http://localhost:8082/notas | jq .
echo ""

echo -e "${GREEN}8. Buscar notas por aluno (Aluno ID: 1 - João Silva)${NC}"
echo -e "${GRAY}URL: http://localhost:8082/notas/aluno/1${NC}"
curl -s http://localhost:8082/notas/aluno/1 | jq .
echo ""

echo -e "${GREEN}9. Buscar notas por disciplina (Programação I)${NC}"
echo -e "${GRAY}URL: http://localhost:8082/notas/disciplina/Programação%20I${NC}"
curl -s "http://localhost:8082/notas/disciplina/Programação I" | jq .
echo ""

echo -e "${GREEN}10. Buscar notas lançadas por professor (Professor ID: 6)${NC}"
echo -e "${GRAY}URL: http://localhost:8082/notas/professor/6${NC}"
curl -s http://localhost:8082/notas/professor/6 | jq .
echo ""

echo -e "${GREEN}11. Calcular média do aluno (Aluno ID: 1)${NC}"
echo -e "${GRAY}URL: http://localhost:8082/notas/aluno/1/media${NC}"
curl -s http://localhost:8082/notas/aluno/1/media | jq .
echo ""

echo -e "${GREEN}12. Calcular média da disciplina (Estrutura de Dados)${NC}"
echo -e "${GRAY}URL: http://localhost:8082/notas/disciplina/Estrutura%20de%20Dados/media${NC}"
curl -s "http://localhost:8082/notas/disciplina/Estrutura de Dados/media" | jq .
echo ""

# ====================
# TESTES DE CRIAÇÃO (POST)
# ====================
echo -e "${YELLOW}>>> TESTES DE CRIAÇÃO (POST)${NC}\n"

echo -e "${GREEN}13. Criar novo aluno${NC}"
echo -e "${GRAY}URL: http://localhost:8081/alunos${NC}"
curl -s -X POST http://localhost:8081/alunos \
  -H "Content-Type: application/json" \
  -d '{
    "nome": "Lucas Ferreira",
    "email": "lucas.ferreira@email.com",
    "tipo": "ALUNO",
    "matricula": "2023006",
    "curso": "Ciência da Computação"
  }' | jq .
echo ""

echo -e "${GREEN}14. Criar novo professor${NC}"
echo -e "${GRAY}URL: http://localhost:8081/professores${NC}"
curl -s -X POST http://localhost:8081/professores \
  -H "Content-Type: application/json" \
  -d '{
    "nome": "Profa. Juliana Rocha",
    "email": "juliana.rocha@email.com",
    "tipo": "PROFESSOR",
    "departamento": "Computação",
    "siape": "SIAPE004"
  }' | jq .
echo ""

echo -e "${GREEN}15. Criar nova nota${NC}"
echo -e "${GRAY}URL: http://localhost:8082/notas${NC}"
curl -s -X POST http://localhost:8082/notas \
  -H "Content-Type: application/json" \
  -d '{
    "valor": 9.0,
    "disciplina": "Inteligência Artificial",
    "tipoAvaliacao": "TRABALHO",
    "dataAvaliacao": "'$(date -u +"%Y-%m-%dT%H:%M:%S")'",
    "dataLancamento": "'$(date -u +"%Y-%m-%dT%H:%M:%S")'",
    "alunoId": 1,
    "professorId": 6
  }' | jq .
echo ""

# ====================
# EUREKA SERVER
# ====================
echo -e "${YELLOW}>>> EUREKA SERVER - SERVIÇOS REGISTRADOS${NC}\n"

echo -e "${GREEN}16. Verificar serviços registrados no Eureka${NC}"
echo -e "${GRAY}URL: http://localhost:8761${NC}"
echo -e "${CYAN}Acesse o navegador: http://localhost:8761${NC}"
echo ""

# ====================
# API GATEWAY
# ====================
echo -e "${YELLOW}>>> API GATEWAY - ACESSO VIA GATEWAY${NC}\n"

echo -e "${GREEN}17. Acessar alunos via Gateway${NC}"
echo -e "${GRAY}URL: http://localhost:8080/servico-usuarios/alunos${NC}"
curl -s http://localhost:8080/servico-usuarios/alunos | jq .
echo ""

echo -e "${GREEN}18. Acessar notas via Gateway${NC}"
echo -e "${GRAY}URL: http://localhost:8080/servico-notas/notas${NC}"
curl -s http://localhost:8080/servico-notas/notas | jq .
echo ""

# ====================
# ZIPKIN
# ====================
echo -e "${YELLOW}>>> ZIPKIN - DISTRIBUTED TRACING${NC}\n"

echo -e "${GREEN}19. Verificar traces no Zipkin${NC}"
echo -e "${GRAY}URL: http://localhost:9411${NC}"
echo -e "${CYAN}Acesse o navegador: http://localhost:9411${NC}"
echo ""

echo "====================================="
echo "  TESTES CONCLUÍDOS!"
echo "====================================="
