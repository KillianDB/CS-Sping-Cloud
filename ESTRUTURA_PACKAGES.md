# CS-Spring-Cloud - Estrutura de Packages

Projeto tutorial para introdução de Spring Cloud para Sistemas Distribuídos em arquitetura de microsserviços de projetos Java Spring.

## Estrutura do Projeto

### 📁 api-gateway
```
api-gateway/
├── src/
│   └── main/
│       ├── java/
│       │   └── com/example/apigateway/
│       │       └── ApiGatewayApplication.java
│       └── resources/
│           └── application.yml
└── pom.xml
```

### 📁 config-server
```
config-server/
├── src/
│   └── main/
│       ├── java/
│       │   └── com/example/configserver/
│       │       └── ConfigServerApplication.java
│       └── resources/
│           └── application.yml
└── pom.xml
```

### 📁 eureka-server
```
eureka-server/
├── src/
│   └── main/
│       ├── java/
│       │   └── com/example/eurekaserver/
│       │       └── EurekaServerApplication.java
│       └── resources/
│           └── application.yml
└── pom.xml
```

### 📁 servico-usuarios
```
servico-usuarios/
├── src/
│   └── main/
│       ├── java/
│       │   └── com/example/servicousuarios/
│       │       ├── ServicoUsuariosApplication.java
│       │       ├── model/
│       │       │   ├── Usuario.java
│       │       │   ├── Aluno.java
│       │       │   ├── Professor.java
│       │       │   ├── NotaDTO.java
│       │       │   └── PerfilAlunoCompleto.java
│       │       ├── controller/
│       │       │   └── UsuarioController.java
│       │       ├── service/
│       │       │   └── UsuarioService.java
│       │       ├── repository/
│       │       │   ├── UsuarioRepository.java
│       │       │   ├── AlunoRepository.java
│       │       │   └── ProfessorRepository.java
│       │       └── client/
│       │           └── NotaClient.java
│       └── resources/
│           └── application.yml
└── pom.xml
```

### 📁 servico-notas
```
servico-notas/
├── src/
│   └── main/
│       ├── java/
│       │   └── com/example/serviconotas/
│       │       ├── ServicoNotasApplication.java
│       │       ├── model/
│       │       │   └── Nota.java
│       │       ├── controller/
│       │       │   └── NotaController.java
│       │       ├── service/
│       │       │   └── NotaService.java
│       │       └── repository/
│       │           └── NotaRepository.java
│       └── resources/
│           └── application.yml
└── pom.xml
```

### 📁 zipkin-server
```
zipkin-server/
└── docker-compose.yml
```

---

## 🚀 Como Rodar e Testar o Projeto

### 📋 Pré-requisitos
- **Docker Desktop** instalado e rodando
- **Java 17**
- **Maven**

### 1️⃣ Subir Containers Docker

No diretório raiz do projeto, execute:

```powershell
docker-compose up -d
```

Verificar se os containers estão rodando:
```powershell
docker ps
```

Você deve ver:
- `postgres-spring-cloud` na porta **5432**
- `zipkin` na porta **9411**

### 2️⃣ Iniciar os Serviços Spring Boot

**Abra 4 terminais separados** e execute em cada um (nesta ordem):

#### Terminal 1 - Eureka Server
```powershell
cd eureka-server
mvn clean install
mvn spring-boot:run
```
Aguarde até ver: `Started EurekaServerApplication`  
Acesse: http://localhost:8761

#### Terminal 2 - Serviço de Usuários
```powershell
cd servico-usuarios
mvn clean install
mvn spring-boot:run
```
Aguarde até ver: `Started ServicoUsuariosApplication`

#### Terminal 3 - Serviço de Notas
```powershell
cd servico-notas
mvn clean install
mvn spring-boot:run
```
Aguarde até ver: `Started ServicoNotasApplication`

#### Terminal 4 - API Gateway
```powershell
cd api-gateway
mvn clean install
mvn spring-boot:run
```
Aguarde até ver: `Started ApiGatewayApplication`

### 3️⃣ Verificar se tudo está funcionando

Acesse no navegador:
- **Eureka Dashboard**: http://localhost:8761
  - Deve mostrar os serviços registrados: `SERVICO-USUARIOS`, `SERVICO-NOTAS`, `API-GATEWAY`
- **Zipkin**: http://localhost:9411

### 4️⃣ Executar os Testes

Abra um **5º terminal** e execute o script de testes automatizado:

```powershell
.\test-endpoints.ps1
```

Ou teste endpoints manualmente:

```powershell
# Listar todos os alunos
Invoke-RestMethod http://localhost:8081/alunos

# Perfil completo do aluno com notas
Invoke-RestMethod http://localhost:8081/alunos/1/perfil-completo

# Listar todas as notas
Invoke-RestMethod http://localhost:8082/notas

# Notas de um aluno específico
Invoke-RestMethod http://localhost:8082/notas/aluno/1

# Via API Gateway
Invoke-RestMethod http://localhost:8080/servico-usuarios/alunos
Invoke-RestMethod http://localhost:8080/servico-notas/notas
```

### 📊 URLs Importantes

| Serviço | URL | Porta |
|---------|-----|-------|
| **Eureka Server** | http://localhost:8761 | 8761 |
| **Zipkin** | http://localhost:9411 | 9411 |
| **API Gateway** | http://localhost:8080 | 8080 |
| **Serviço Usuários** | http://localhost:8081 | 8081 |
| **Serviço Notas** | http://localhost:8082 | 8082 |
| **PostgreSQL** | localhost:5432 | 5432 |

### 🛑 Parar os Serviços

#### Parar containers Docker:
```powershell
docker-compose down
```

#### Parar containers e remover volumes:
```powershell
docker-compose down -v
```

#### Parar aplicações Spring Boot:
Pressione `Ctrl+C` em cada terminal onde os serviços estão rodando.

### 📝 Dados de Teste

Os dados fictícios são carregados automaticamente ao iniciar os serviços:

**Alunos:**
1. João Silva (ID: 1) - Ciência da Computação - Matrícula: 2023001
2. Maria Santos (ID: 2) - Engenharia de Software - Matrícula: 2023002
3. Pedro Oliveira (ID: 3) - Ciência da Computação - Matrícula: 2023003
4. Ana Costa (ID: 4) - Sistemas de Informação - Matrícula: 2023004
5. Carlos Souza (ID: 5) - Engenharia de Software - Matrícula: 2023005

**Professores:**
6. Prof. Roberto Lima (ID: 6) - Computação - SIAPE: SIAPE001
7. Profa. Fernanda Alves (ID: 7) - Matemática - SIAPE: SIAPE002
8. Prof. Ricardo Mendes (ID: 8) - Engenharia - SIAPE: SIAPE003

**Notas:**
- 14 notas distribuídas entre os alunos em diversas disciplinas

### 🔧 Solução de Problemas

#### Erro de conexão com PostgreSQL:
```powershell
# Verificar se o PostgreSQL está rodando
docker ps | Select-String postgres

# Ver logs do PostgreSQL
docker logs postgres-spring-cloud
```

#### Serviço não registra no Eureka:
- Aguarde 30-60 segundos após iniciar o serviço
- Verifique se o Eureka Server está rodando primeiro
- Confirme a configuração em `application.yml`

#### Porta já em uso:
```powershell
# Verificar porta em uso (exemplo: porta 8081)
netstat -ano | findstr :8081

# Matar processo (substitua PID pelo número retornado)
taskkill /PID <PID> /F
```

#### Erro no build Maven:
```powershell
# Limpar e recompilar
mvn clean install -DskipTests
```

### 📚 Scripts Disponíveis

- **`test-endpoints.ps1`** - Script PowerShell para testar todos os endpoints
- **`test-endpoints-curl.ps1`** - Alternativa usando curl.exe nativo
- **`test-endpoints.sh`** - Script Bash para Linux/Mac
- **`COMANDOS_CURL.md`** - Documentação completa com todos os comandos curl

---