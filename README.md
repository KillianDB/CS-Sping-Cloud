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