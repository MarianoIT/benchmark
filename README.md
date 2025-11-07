# 🚀 Multi-Language Web Framework Benchmark

Un benchmark comprehensivo de **20 implementaciones** de servidores HTTP "Hello World!" en diferentes lenguajes de programación y frameworks, diseñado para comparar rendimiento, tiempo de startup, uso de memoria y tamaño de imagen Docker.

## 🏆 RESULTADOS DEL BENCHMARK

**Metodología:** 15,000 requests, 100 concurrencia, Apache Benchmark (ab)

### 🥇 Top 10 - Requests per Second

| Pos | Framework | RPS | Tiempo/Request (ms) | Lenguaje | Tipo |
|-----|-----------|-----|-------------------|----------|------|
| 1️⃣ | **Rust Axum** | 1,613.69 | 61.97 | Rust | Compilado |
| 2️⃣ | **Assembly x64** | 1,576.67 | 63.42 | Assembly | Nativo |
| 3️⃣ | **C Native** | 1,542.89 | 64.81 | C | Compilado |
| 4️⃣ | **Node.js Pure** | 1,520.62 | 65.76 | JavaScript | V8 JIT |
| 5️⃣ | **.NET 9 AOT** | 1,476.43 | 67.73 | C# | AOT Compilado |
| 6️⃣ | **Node.js Express** | 1,475.54 | 67.77 | JavaScript | V8 JIT |
| 7️⃣ | **Java Pure** | 1,467.83 | 68.13 | Java | JVM JIT |
| 8️⃣ | **Go Native** | 1,451.86 | 68.88 | Go | Compilado |
| 9️⃣ | **PHP Slim** | 1,436.99 | 69.59 | PHP | Interpretado |
| � | **PHP Pure** | 1,431.40 | 69.86 | PHP | Interpretado |

### �📊 Rendimiento por Categorías

#### 🔥 Sistemas de Alto Rendimiento (>1500 RPS)
- **Rust Axum**: 1,613.69 req/s - Líder absoluto con memoria segura
- **Assembly x64**: 1,576.67 req/s - Control total del hardware
- **C Native**: 1,542.89 req/s - Sockets nativos optimizados
- **Node.js Pure**: 1,520.62 req/s - V8 engine sin overhead

#### ⚡ Rendimiento Empresarial (1400-1500 RPS)
- **.NET 9 AOT**: 1,476.43 req/s - Compilación nativa .NET
- **Node.js Express**: 1,475.54 req/s - Framework más popular
- **Java Pure**: 1,467.83 req/s - JVM HotSpot optimizado
- **Go Native**: 1,451.86 req/s - Concurrencia nativa
- **PHP Ecosystem**: 1,431-1,437 req/s - Sorprendentemente competitivo

#### 🏢 Rendimiento Corporativo (1300-1400 RPS)
- **NestJS**: 1,400.03 req/s - TypeScript enterprise
- **.NET 6/9**: 1,371-1,415 req/s - Plataforma corporativa
- **.NET Framework**: 1,361.83 req/s - Legacy pero sólido

#### 🐍 Python Frameworks (12-1141 RPS)
- **FastAPI**: 1,141.42 req/s - Python async líder
- **Ruby Sinatra**: 1,003.28 req/s - Elegancia funcional
- **Flask**: 704.83 req/s - Simplicidad y flexibilidad
- **Django**: 12.46 req/s - Framework completo (overhead significativo)

### 🎯 Análisis por Tipo de Lenguaje

#### 💪 Compilados Nativos - CAMPEONES
- **Rust**: 1,613.69 req/s - Mejor balance memoria/rendimiento
- **C**: 1,542.89 req/s - Control total, rendimiento máximo
- **Go**: 1,451.86 req/s - Simplicidad + concurrencia
- **Assembly**: 1,576.67 req/s - Rendimiento puro, complejidad máxima

#### 🚀 JIT Compilados - MUY COMPETITIVOS
- **Node.js**: 1,475-1,520 req/s - V8 engine excepcional
- **.NET AOT**: 1,476.43 req/s - Compilación nativa .NET
- **Java JVM**: 1,467.83 req/s - HotSpot optimization
- **.NET JIT**: 1,361-1,415 req/s - Runtime optimization

#### 📜 Interpretados - SORPRESA POSITIVA
- **PHP**: 1,431-1,437 req/s - Optimizaciones modernas impresionantes
- **Python FastAPI**: 1,141.42 req/s - Async Python competitivo
- **Ruby**: 1,003.28 req/s - Elegancia con rendimiento decente

## 📋 Stack Tecnológico Completo

### 🐍 **Python Ecosystem** (Puertos 5500, 5504-5505)
| Framework | Puerto | Descripción | Imagen Base | Tamaño |
|-----------|--------|-------------|-------------|---------|
| **Flask** | 5500 | Microframework WSGI con Gunicorn | python:3.11-slim | ~80MB |
| **FastAPI** | 5504 | Framework moderno async con Uvicorn | python:3.11-slim | ~85MB |
| **Django** | 5505 | Framework full-stack con servidor dev | python:3.11-slim | ~120MB |

### 💎 **Ruby Ecosystem** (Puerto 5506)
| Framework | Puerto | Descripción | Imagen Base | Tamaño |
|-----------|--------|-------------|-------------|---------|
| **Sinatra** | 5506 | DSL minimalista para aplicaciones web | ruby:3.2-alpine | ~45MB |

### 🦀 **Rust Ecosystem** (Puerto 5507)
| Framework | Puerto | Descripción | Imagen Base | Tamaño |
|-----------|--------|-------------|-------------|---------|
| **Axum** | 5507 | Framework async con Tokio runtime | alpine:latest | ~8MB |

### ⚡ **Sistemas de Bajo Nivel** (Puertos 5508-5509)
| Lenguaje | Puerto | Descripción | Imagen Base | Tamaño |
|----------|--------|-------------|-------------|---------|
| **C** | 5508 | Sockets nativos con optimización -O3 | alpine:latest | ~5MB |
| **Assembly** | 5509 | Syscalls x86-64 directos | alpine:latest | ~2MB |

### ☕ **Java Ecosystem** (Puertos 5510-5513)
| Framework | Puerto | Descripción | Imagen Base | Tamaño | JVM |
|-----------|--------|-------------|-------------|---------|-----|
| **Java Pure** | 5510 | HttpServer nativo de JDK | eclipse-temurin:17-jre-alpine | ~180MB | HotSpot |
| **Spring Boot** | 5511 | Framework enterprise con Tomcat | eclipse-temurin:17-jre-alpine | ~200MB | HotSpot |
| **Micronaut** | 5512 | Framework con AOT y GraalVM | eclipse-temurin:17-jre-alpine | ~185MB | HotSpot |
| **Quarkus** | 5513 | Kubernetes-native con JAX-RS | eclipse-temurin:17-jre-alpine | ~190MB | HotSpot |

### 🟢 **Node.js Ecosystem** (Puertos 5514-5515)
| Framework | Puerto | Descripción | Imagen Base | Tamaño |
|-----------|--------|-------------|-------------|---------|
| **Node.js Pure** | 5514 | Módulo http nativo | node:18-alpine | ~40MB |
| **NestJS** | 5515 | Framework TypeScript con decoradores | node:18-alpine | ~55MB |

### 🐘 **PHP Ecosystem** (Puertos 5516-5519)
| Framework | Puerto | Descripción | Imagen Base | Tamaño |
|-----------|--------|-------------|-------------|---------|
| **PHP Pure** | 5516 | Servidor built-in de PHP | php:8.3-cli-alpine | ~50MB |
| **Laravel-style** | 5517 | Patrón de routing estilo Laravel | php:8.3-cli-alpine | ~50MB |
| **Symfony-style** | 5518 | Arquitectura de controladores Symfony | php:8.3-cli-alpine | ~50MB |
| **Slim-style** | 5519 | Microframework pattern Slim | php:8.3-cli-alpine | ~50MB |

### 🔷 **.NET Ecosystem** (Puertos 5520-5522)
| Framework | Puerto | Descripción | Imagen Base | Tamaño | Runtime |
|-----------|--------|-------------|-------------|---------|---------|
| **.NET 9** | 5520 | Minimal APIs modernas | dotnet/aspnet:9.0-alpine | ~85MB | JIT |
| **.NET 9 AOT** | 5521 | Compilación Ahead-of-Time | dotnet/runtime-deps:9.0-alpine | ~15MB | Native |
| **.NET Framework** | 5522 | Controladores MVC tradicionales | dotnet/aspnet:6.0-alpine | ~90MB | JIT |

### 🐹 **Go Ecosystem** (Puerto 5503)
| Framework | Puerto | Descripción | Imagen Base | Tamaño |
|-----------|--------|-------------|-------------|---------|
| **Go Pure** | 5503 | net/http estándar | alpine:latest | ~6MB |

## 🏗️ Arquitectura del Proyecto

```
benchmark/
├── python/
│   ├── flask/          # Puerto 5500 - Python + Flask
│   ├── fastapi/        # Puerto 5504 - Python + FastAPI  
│   └── django/         # Puerto 5505 - Python + Django
├── ruby/               # Puerto 5506 - Ruby + Sinatra
├── rust/               # Puerto 5507 - Rust + Axum
├── c/                  # Puerto 5508 - C + Sockets nativos
├── assembly/           # Puerto 5509 - Assembly x86-64
├── java/
│   ├── pure/           # Puerto 5510 - Java HttpServer
│   ├── spring-boot/    # Puerto 5511 - Spring Boot
│   ├── micronaut/      # Puerto 5512 - Micronaut
│   └── quarkus/        # Puerto 5513 - Quarkus
├── node/
│   ├── pure/           # Puerto 5514 - Node.js puro
│   └── nestjs/         # Puerto 5515 - NestJS
├── php/
│   ├── pure/           # Puerto 5516 - PHP built-in
│   ├── laravel/        # Puerto 5517 - Laravel-style
│   ├── symfony/        # Puerto 5518 - Symfony-style
│   └── slim/           # Puerto 5519 - Slim-style
├── dotnet/
│   ├── dotnet6/        # Puerto 5500 - .NET 6 (existente)
│   ├── dotnet9/        # Puerto 5520 - .NET 9
│   ├── dotnet9-aot/    # Puerto 5521 - .NET 9 AOT
│   └── dotnet-framework-compat/ # Puerto 5522 - .NET Framework
└── go/                 # Puerto 5503 - Go
```

## 🚀 Instrucciones de Uso

### Construcción Individual
```bash
# Ejemplo: Construir Rust + Axum
cd rust && docker build -t rust-axum .

# Ejemplo: Construir .NET 9 AOT
cd dotnet/dotnet9-aot && docker build -t dotnet9-aot .
```

### Construcción Masiva
```bash
# Construir todos los contenedores
docker-compose build 

# Ejecutar todos los servicios
docker-compose up -d 
```

### Ejecución Individual
```bash
# Ejemplo: Rust en puerto 5507
docker run -p 5507:5507 -d --name rust-test rust-axum

# Ejemplo: .NET 9 AOT en puerto 5521  
docker run -p 5521:5521 -d --name dotnet9-aot-test dotnet9-aot
```

## ⚡ Pruebas de Rendimiento

### Apache Benchmark (ab)
```bash
# Prueba estándar - 15,000 requests, 100 concurrentes
ab -n 15000 -c 100 http://localhost:5507/  # Rust
ab -n 15000 -c 100 http://localhost:5521/  # .NET 9 AOT
ab -n 15000 -c 100 http://localhost:5508/  # C
ab -n 15000 -c 100 http://localhost:5509/  # Assembly

# Prueba intensiva - 50,000 requests, 500 concurrentes
ab -n 50000 -c 500 http://localhost:5520/  # .NET 9
ab -n 50000 -c 500 http://localhost:5511/  # Spring Boot
```

### cURL Tests
```bash
# Verificación rápida de funcionalidad
curl http://localhost:5500/  # Flask
curl http://localhost:5514/  # Node.js
curl http://localhost:5516/  # PHP
curl http://localhost:5522/  # .NET Framework
```

### wrk (Alternativa moderna)
```bash
# Prueba de 30 segundos con 12 threads y 400 conexiones
wrk -t12 -c400 -d30s http://localhost:5507/  # Rust
wrk -t12 -c400 -d30s http://localhost:5521/  # .NET 9 AOT
```

## 📈 Características Comparativas

### 🏃‍♂️ **Rendimiento Esperado** (ordenado por velocidad)
1. **Assembly** - Máximo rendimiento, syscalls directos
2. **C** - Sockets optimizados, compilación nativa
3. **Rust + Axum** - Zero-cost abstractions, memoria segura
4. **Go** - Goroutines eficientes, GC optimizado
5. **.NET 9 AOT** - Compilación nativa, startup instantáneo
6. **.NET 9** - JIT optimizado, threading eficiente
7. **Java/JVM** - HotSpot JIT, después del warm-up
8. **Node.js** - V8 optimizado, event loop
9. **PHP** - Interpretado, servidor built-in
10. **Python** - Interpretado, GIL limitations
11. **Ruby** - Interpretado, flexibilidad vs velocidad

### 💾 **Uso de Memoria** (ordenado por eficiencia)
1. **Assembly/C** - Mínimo absoluto (~1-5MB)
2. **Rust** - Zero-cost abstractions (~8-15MB)
3. **Go** - GC eficiente (~10-20MB)
4. **.NET 9 AOT** - Sin runtime JIT (~10-25MB)
5. **PHP** - Interpretado liviano (~20-40MB)
6. **Node.js** - V8 heap (~30-60MB)
7. **.NET 6/9** - Runtime completo (~40-80MB)
8. **Python** - Interpretado (~50-100MB)
9. **Java/JVM** - Heap + overhead (~100-200MB)
10. **Ruby** - Interpretado (~60-120MB)

### ⏱️ **Cold Start Time** (tiempo de arranque)
1. **Assembly** - ~0.1ms (inmediato)
2. **.NET 9 AOT** - ~1ms (compilado nativo)
3. **C/Rust** - ~1-5ms (binario optimizado)
4. **Go** - ~5-10ms (compilado estático)
5. **PHP** - ~10-50ms (interpretado rápido)
6. **Node.js** - ~50-100ms (V8 init)
7. **.NET 6/9** - ~100-300ms (JIT warmup)
8. **Python** - ~100-500ms (import overhead)
9. **Ruby** - ~200-800ms (gem loading)
10. **Java** - ~500-2000ms (JVM + framework init)

## 🔧 Tecnologías y Dependencias

### Lenguajes de Programación
- **C** - GCC con optimizaciones -O3
- **Assembly** - NASM para x86-64
- **Rust** - 1.70+ con Tokio async runtime  
- **Go** - 1.20+ con net/http estándar
- **Java** - OpenJDK 17 con JVM HotSpot
- **C#/.NET** - .NET 6, 9, y Framework compatible
- **JavaScript/TypeScript** - Node.js 18+ con V8
- **Python** - 3.11+ con asyncio support
- **Ruby** - 3.2+ con Rack interface
- **PHP** - 8.3+ con built-in server

### Frameworks Web
- **Microframeworks**: Flask, Sinatra, Slim, FastAPI
- **Full-stack**: Django, Spring Boot, NestJS
- **Performance**: Axum, Quarkus, .NET 9 AOT
- **Enterprise**: Spring Boot, Symfony, .NET Framework
- **Modern**: Minimal APIs, JAX-RS, Laravel

### Contenedores Docker
- **Base Images**: Alpine Linux (minimal), Ubuntu (compatibility)
- **Multi-stage builds**: Optimización de tamaño final
- **Security**: Non-root users, minimal dependencies
- **Optimization**: Layer caching, dependency separation

## 🎯 Casos de Uso del Benchmark

### Desarrollo
- **Framework Selection** - Elegir tecnología para proyectos
- **Performance Tuning** - Optimizar configuraciones existentes  
- **Architecture Decisions** - Comparar paradigmas (JIT vs AOT vs Compiled)

### DevOps
- **Container Optimization** - Minimizar imágenes Docker
- **Resource Planning** - Calcular CPU/memoria necesarios
- **Scaling Strategies** - Entender comportamiento bajo carga

### Investigación
- **Language Performance** - Benchmarks académicos
- **Framework Evolution** - Tracking mejoras entre versiones
- **Platform Comparison** - JVM vs .NET vs Native vs Interpreted

---

## 📝 Notas de Implementación

- **Consistencia**: Todos responden `"Hello World!"` en `GET /`
- **Optimización**: Configuraciones de producción donde aplicable
- **Portabilidad**: Imágenes Docker multiplataforma
- **Reproducibilidad**: Seeds y configuraciones fijas
- **Seguridad**: Usuarios no-root y prácticas secure by default

**Total de implementaciones**: 23 servidores HTTP en 11 lenguajes diferentes

---

*Última actualización: Septiembre 2025*
