# 🚀 Go Blueprint Generator Ultimate

A powerful command-line tool to generate production-ready Go backend projects with your choice of framework and database. Perfect for beginners learning backend development and experienced developers who want to quickly scaffold new projects.

![Go Version](https://img.shields.io/badge/Go-1.21%2B-00ADD8?style=flat&logo=go)
![License](https://img.shields.io/badge/License-MIT-green.svg)
![Platform](https://img.shields.io/badge/Platform-Linux%20%7C%20macOS-blue)

## ✨ Features

- 🎯 **Interactive CLI** - Beautiful terminal interface with color-coded prompts
- 🔧 **Multiple Frameworks** - Choose from 6 popular Go web frameworks
- 💾 **Multiple Databases** - Support for 6 different database systems
- 📁 **Clean Architecture** - Repository-Service-Handler pattern for maintainability
- 📝 **Auto-generated Files** - Complete project structure with all necessary files
- 🔄 **Environment Config** - `.env` file for easy configuration management
- 📚 **Documentation** - Auto-generated README for each project
- 🐳 **Docker Ready** - Includes Makefile for common tasks

## 🎨 Supported Frameworks

| Framework | Description | Package |
|-----------|-------------|---------|
| **Chi** | Fast, lightweight router | `github.com/go-chi/chi/v5` |
| **Gin** | High-performance framework | `github.com/gin-gonic/gin` |
| **Fiber** | Express-inspired framework | `github.com/gofiber/fiber/v2` |
| **Echo** | Minimalist web framework | `github.com/labstack/echo/v4` |
| **Gorilla** | Powerful HTTP toolkit | `github.com/gorilla/mux` |
| **HttpRouter** | Lightweight HTTP router | `github.com/julienschmidt/httprouter` |

## 💾 Supported Databases

| Database | Type | Package |
|----------|------|---------|
| **PostgreSQL** | Relational | `github.com/lib/pq` |
| **MySQL** | Relational | `github.com/go-sql-driver/mysql` |
| **MongoDB** | NoSQL | `go.mongodb.org/mongo-driver/mongo` |
| **SQLite** | Embedded | `github.com/mattn/go-sqlite3` |
| **MariaDB** | Relational | `github.com/go-sql-driver/mysql` |
| **Redis** | In-Memory | `github.com/redis/go-redis/v9` |

## 📋 Prerequisites

- **Go 1.21+** installed ([Download here](https://golang.org/dl/))
- **Bash shell** (Linux/macOS)
- **Database server** of your choice (PostgreSQL, MySQL, etc.)

## 🚀 Quick Start

### Installation

```bash
# Download the script
curl -O https://raw.githubusercontent.com/yourusername/go-blueprint-generator/main/go-blueprint-generator.sh

# Make it executable
chmod +x go-blueprint-generator.sh

# Run the generator
./go-blueprint-generator.sh
```

### Usage

1. **Run the script:**
   ```bash
   ./go-blueprint-generator.sh
   ```

2. **Select your framework:**
   ```
   1) Chi
   2) Gin
   3) Fiber
   4) Echo
   5) Gorilla
   6) HttpRouter
   ```

3. **Select your database:**
   ```
   1) PostgreSQL
   2) MySQL
   3) MongoDB
   4) SQLite
   5) MariaDB
   6) Redis
   ```

4. **Enter your project name:**
   ```
   Project name: myawesomeapi
   ```

5. **Done!** Your project structure is ready.

## 📁 Generated Project Structure

```
myawesomeapi/
├── cmd/
│   └── api/
│       └── main.go              # Application entry point
│
├── internal/
│   ├── config/
│   │   └── config.go            # Configuration management
│   │
│   ├── database/
│   │   └── database.go          # Database connection
│   │
│   └── auth/
│       ├── model.go             # User model
│       ├── repository.go        # Data access layer
│       ├── service.go           # Business logic
│       ├── handler.go           # HTTP handlers
│       └── routes.go            # Route definitions
│
├── pkg/
│   └── response/
│       └── response.go          # HTTP response helpers
│
├── .env                         # Environment variables
├── .gitignore                   # Git ignore file
├── Makefile                     # Build automation
├── README.md                    # Project documentation
├── go.mod                       # Go module definition
└── go.sum                       # Dependency checksums
```

## 🔧 Post-Generation Setup

### 1. Navigate to your project
```bash
cd myawesomeapi
```

### 2. Configure environment variables
Edit the `.env` file:
```env
PORT=8080
DB_HOST=localhost
DB_PORT=5432
DB_USER=postgres
DB_PASSWORD=postgres
DB_NAME=myawesomeapi
```

### 3. Install dependencies
```bash
go mod download
```

### 4. Run the application
```bash
make run
```

Or directly:
```bash
go run cmd/api/main.go
```

## 📡 API Endpoints

All generated projects include these default endpoints:

| Method | Endpoint | Description |
|--------|----------|-------------|
| `GET` | `/` | Welcome message |
| `GET` | `/health` | Health check |
| `GET` | `/api/users` | Get all users |
| `POST` | `/api/users` | Create new user |
| `GET` | `/api/users/{id}` | Get user by ID |
| `DELETE` | `/api/users/{id}` | Delete user |

## 💡 Example Usage

### Create a user
```bash
curl -X POST http://localhost:8080/api/users \
  -H "Content-Type: application/json" \
  -d '{"name":"John Doe","email":"john@example.com"}'
```

### Get all users
```bash
curl http://localhost:8080/api/users
```

### Get user by ID
```bash
curl http://localhost:8080/api/users/1
```

### Delete user
```bash
curl -X DELETE http://localhost:8080/api/users/1
```

## 🏗️ Architecture Pattern

The generated projects follow the **Repository-Service-Handler** pattern:

```
┌─────────────┐
│   Handler   │  ← HTTP Layer (routes.go, handler.go)
└──────┬──────┘
       │
┌──────▼──────┐
│   Service   │  ← Business Logic (service.go)
└──────┬──────┘
       │
┌──────▼──────┐
│ Repository  │  ← Data Access (repository.go)
└──────┬──────┘
       │
┌──────▼──────┐
│  Database   │  ← PostgreSQL/MySQL/etc
└─────────────┘
```

### Benefits:
- ✅ **Separation of Concerns** - Each layer has a single responsibility
- ✅ **Testability** - Easy to mock and unit test
- ✅ **Maintainability** - Changes are isolated to specific layers
- ✅ **Scalability** - Easy to add new features

## 🛠️ Makefile Commands

```bash
make run      # Run the application
make build    # Build binary to bin/api
make clean    # Remove binary files
```

## 🎓 Learning Resources

### For Beginners
- [Official Go Tutorial](https://go.dev/tour/)
- [Go by Example](https://gobyexample.com/)
- [Effective Go](https://go.dev/doc/effective_go)

### Framework Documentation
- [Chi Documentation](https://go-chi.io/)
- [Gin Documentation](https://gin-gonic.com/docs/)
- [Fiber Documentation](https://docs.gofiber.io/)
- [Echo Documentation](https://echo.labstack.com/)
- [Gorilla Mux](https://github.com/gorilla/mux)

### Database Guides
- [PostgreSQL Tutorial](https://www.postgresql.org/docs/current/tutorial.html)
- [MySQL Documentation](https://dev.mysql.com/doc/)
- [MongoDB Manual](https://www.mongodb.com/docs/manual/)

## 🐛 Troubleshooting

### Issue: `go: command not found`
**Solution:** Install Go from [golang.org](https://golang.org/dl/)

### Issue: Database connection failed
**Solution:** 
1. Ensure your database server is running
2. Check credentials in `.env` file
3. Verify database exists

### Issue: Port already in use
**Solution:** Change the `PORT` in `.env` file to an available port

### Issue: Module not found
**Solution:** Run `go mod download` or `go mod tidy`

## 🤝 Contributing

Contributions are welcome! Feel free to:
- Report bugs
- Suggest new features
- Submit pull requests
- Improve documentation

## 📝 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🌟 Star History

If you find this tool helpful, please consider giving it a star! ⭐

## 📧 Support

- 📫 Issues: [GitHub Issues](https://github.com/vexeeldev/go-blueprint/issues)
- 💬 Discussions: [GitHub Discussions](https://github.com/vexeeldev/go-blueprint/discussions)

## 🙏 Acknowledgments

- Inspired by modern Go project structures
- Built with ❤️ for the Go community
- Thanks to all the framework and database maintainers

---

**Made with ❤️ for Go developers**

Happy coding! 🚀
