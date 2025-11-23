# 📋 Comandos CURL - Sistema Spring Cloud

## 🎯 Serviço de Usuários (Porta 8081)

### 👨‍🎓 Alunos

#### Listar todos os alunos
```bash
curl http://localhost:8081/alunos
```

#### Buscar aluno por ID
```bash
curl http://localhost:8081/alunos/1
curl http://localhost:8081/alunos/2
```

#### Buscar perfil completo do aluno (com notas)
```bash
curl http://localhost:8081/alunos/1/perfil-completo
curl http://localhost:8081/alunos/2/perfil-completo
```

#### Criar novo aluno
```bash
curl -X POST http://localhost:8081/alunos \
  -H "Content-Type: application/json" \
  -d '{
    "nome": "Lucas Ferreira",
    "email": "lucas.ferreira@email.com",
    "tipo": "ALUNO",
    "matricula": "2023006",
    "curso": "Ciência da Computação"
  }'
```

### 👨‍🏫 Professores

#### Listar todos os professores
```bash
curl http://localhost:8081/professores
```

#### Buscar professor por ID
```bash
curl http://localhost:8081/professores/6
curl http://localhost:8081/professores/7
```

#### Criar novo professor
```bash
curl -X POST http://localhost:8081/professores \
  -H "Content-Type: application/json" \
  -d '{
    "nome": "Profa. Juliana Rocha",
    "email": "juliana.rocha@email.com",
    "tipo": "PROFESSOR",
    "departamento": "Computação",
    "siape": "SIAPE004"
  }'
```

---

## 📝 Serviço de Notas (Porta 8082)

### Listar todas as notas
```bash
curl http://localhost:8082/notas
```

### Buscar nota por ID
```bash
curl http://localhost:8082/notas/1
```

### Buscar notas por aluno
```bash
curl http://localhost:8082/notas/aluno/1
curl http://localhost:8082/notas/aluno/2
```

### Buscar notas por disciplina
```bash
curl "http://localhost:8082/notas/disciplina/Programação I"
curl "http://localhost:8082/notas/disciplina/Estrutura de Dados"
curl "http://localhost:8082/notas/disciplina/Cálculo I"
```

### Buscar notas lançadas por professor
```bash
curl http://localhost:8082/notas/professor/6
curl http://localhost:8082/notas/professor/7
```

### Calcular média do aluno
```bash
curl http://localhost:8082/notas/aluno/1/media
curl http://localhost:8082/notas/aluno/2/media
```

### Calcular média da disciplina
```bash
curl "http://localhost:8082/notas/disciplina/Programação I/media"
curl "http://localhost:8082/notas/disciplina/Estrutura de Dados/media"
```

### Criar nova nota
```bash
curl -X POST http://localhost:8082/notas \
  -H "Content-Type: application/json" \
  -d '{
    "valor": 9.0,
    "disciplina": "Inteligência Artificial",
    "tipoAvaliacao": "TRABALHO",
    "dataAvaliacao": "2024-11-23T10:00:00",
    "dataLancamento": "2024-11-23T10:00:00",
    "alunoId": 1,
    "professorId": 6
  }'
```

### Deletar nota
```bash
curl -X DELETE http://localhost:8082/notas/1
```

---

## 🌐 API Gateway (Porta 8080)

### Acessar alunos via Gateway
```bash
curl http://localhost:8080/servico-usuarios/alunos
curl http://localhost:8080/servico-usuarios/alunos/1
curl http://localhost:8080/servico-usuarios/alunos/1/perfil-completo
```

### Acessar professores via Gateway
```bash
curl http://localhost:8080/servico-usuarios/professores
curl http://localhost:8080/servico-usuarios/professores/6
```

### Acessar notas via Gateway
```bash
curl http://localhost:8080/servico-notas/notas
curl http://localhost:8080/servico-notas/notas/aluno/1
curl "http://localhost:8080/servico-notas/notas/disciplina/Programação I"
```

---

## 🔍 Monitoramento

### Eureka Server
```
http://localhost:8761
```

### Zipkin
```
http://localhost:9411
```

### H2 Console - Serviço Usuários
```
http://localhost:8081/h2-console
JDBC URL: jdbc:h2:mem:usuariosdb
Username: sa
Password: (vazio)
```

### H2 Console - Serviço Notas
```
http://localhost:8082/h2-console
JDBC URL: jdbc:h2:mem:notasdb
Username: sa
Password: (vazio)
```

---

## 🎬 Executar Scripts de Teste

### Windows PowerShell
```powershell
.\test-endpoints.ps1
```

### Linux/Mac
```bash
chmod +x test-endpoints.sh
./test-endpoints.sh
```

---

## 📊 Dados Fictícios Carregados

### Alunos
1. João Silva (ID: 1) - Matrícula: 2023001 - Ciência da Computação
2. Maria Santos (ID: 2) - Matrícula: 2023002 - Engenharia de Software
3. Pedro Oliveira (ID: 3) - Matrícula: 2023003 - Ciência da Computação
4. Ana Costa (ID: 4) - Matrícula: 2023004 - Sistemas de Informação
5. Carlos Souza (ID: 5) - Matrícula: 2023005 - Engenharia de Software

### Professores
6. Prof. Roberto Lima (ID: 6) - Departamento: Computação - SIAPE: SIAPE001
7. Profa. Fernanda Alves (ID: 7) - Departamento: Matemática - SIAPE: SIAPE002
8. Prof. Ricardo Mendes (ID: 8) - Departamento: Engenharia - SIAPE: SIAPE003

### Notas
- João Silva tem 3 notas (Programação I: 8.5, Estrutura de Dados: 9.0, Cálculo I: 7.5)
- Maria Santos tem 3 notas (Programação I: 9.5, Estrutura de Dados: 8.0, Eng. Software: 10.0)
- Pedro Oliveira tem 3 notas (Programação I: 7.0, Estrutura de Dados: 8.5, Cálculo I: 6.5)
- Ana Costa tem 2 notas (Banco de Dados: 9.0, Redes: 8.5)
- Carlos Souza tem 3 notas (Eng. Software: 7.5, Programação I: 8.0, Estrutura de Dados: 9.5)
