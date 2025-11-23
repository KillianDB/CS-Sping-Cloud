# 🚀 Guia de Inicialização - Sistema Spring Cloud

## 📋 Pré-requisitos
- Docker Desktop instalado
- Java 17
- Maven

## 1️⃣ Subir Containers Docker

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

## 2️⃣ Iniciar os Serviços Spring Boot

### **Ordem correta de inicialização:**

#### 1. Eureka Server (Discovery Service)
```powershell
cd eureka-server
mvn spring-boot:run
```
Aguarde até ver: `Started EurekaServerApplication`
Acesse: http://localhost:8761

#### 2. Config Server (opcional, se configurado)
```powershell
cd config-server
mvn spring-boot:run
```

#### 3. Serviço de Usuários
```powershell
cd servico-usuarios
mvn spring-boot:run
```
Aguarde até ver: `Started ServicoUsuariosApplication`

#### 4. Serviço de Notas
```powershell
cd servico-notas
mvn spring-boot:run
```
Aguarde até ver: `Started ServicoNotasApplication`

#### 5. API Gateway
```powershell
cd api-gateway
mvn spring-boot:run
```
Aguarde até ver: `Started ApiGatewayApplication`

## 3️⃣ Verificar Serviços

### URLs Importantes:
- **Eureka Server**: http://localhost:8761
- **Zipkin**: http://localhost:9411
- **API Gateway**: http://localhost:8080
- **Serviço Usuários**: http://localhost:8081
- **Serviço Notas**: http://localhost:8082

### Verificar no Eureka:
Acesse http://localhost:8761 e confirme que aparecem:
- SERVICO-USUARIOS
- SERVICO-NOTAS
- API-GATEWAY (se aplicável)

## 4️⃣ Executar Testes

Execute o script de testes:
```powershell
.\test-endpoints.ps1
```

Ou teste manualmente:
```powershell
# Listar alunos
Invoke-RestMethod http://localhost:8081/alunos

# Perfil completo do aluno com notas
Invoke-RestMethod http://localhost:8081/alunos/1/perfil-completo
```

## 🛑 Parar os Serviços

### Parar containers Docker:
```powershell
docker-compose down
```

### Parar containers e remover volumes:
```powershell
docker-compose down -v
```

### Parar aplicações Spring Boot:
Pressione `Ctrl+C` em cada terminal onde os serviços estão rodando.

## 🔧 Solução de Problemas

### Erro de conexão com PostgreSQL:
```powershell
# Verificar se o PostgreSQL está rodando
docker ps | Select-String postgres

# Ver logs do PostgreSQL
docker logs postgres-spring-cloud
```

### Serviço não registra no Eureka:
- Aguarde 30-60 segundos após iniciar o serviço
- Verifique se o Eureka Server está rodando primeiro
- Confirme a configuração em `application.yml`

### Porta já em uso:
```powershell
# Verificar porta em uso (exemplo: porta 8081)
netstat -ano | findstr :8081

# Matar processo (substitua PID pelo número retornado)
taskkill /PID <PID> /F
```

## 📊 Dados de Teste

Os dados fictícios são carregados automaticamente ao iniciar os serviços:
- **5 Alunos** (IDs: 1-5)
- **3 Professores** (IDs: 6-8)
- **14 Notas** distribuídas entre os alunos

## 🎯 Endpoints Principais

### Via API Gateway (Porta 8080):
```powershell
# Alunos
GET http://localhost:8080/servico-usuarios/alunos
GET http://localhost:8080/servico-usuarios/alunos/1

# Notas
GET http://localhost:8080/servico-notas/notas
GET http://localhost:8080/servico-notas/notas/aluno/1
```

### Direto nos serviços:
```powershell
# Serviço Usuários (8081)
GET http://localhost:8081/alunos
GET http://localhost:8081/alunos/1/perfil-completo
GET http://localhost:8081/professores

# Serviço Notas (8082)
GET http://localhost:8082/notas
GET http://localhost:8082/notas/aluno/1
GET http://localhost:8082/notas/aluno/1/media
```
