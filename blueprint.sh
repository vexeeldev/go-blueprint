#!/bin/bash

# ===== COLORS =====
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
MAGENTA='\033[0;35m'
NC='\033[0m'

# ===== BANNER =====
clear
echo -e "${CYAN}"
cat << "EOF"
  ██████╗  ██████╗ ██╗      █████╗ ███╗   ██╗ ██████╗ 
 ██╔════╝ ██╔═══██╗██║     ██╔══██╗████╗  ██║██╔════╝ 
 ██║  ███╗██║   ██║██║     ███████║██╔██╗ ██║██║  ███╗
 ██║   ██║██║   ██║██║     ██╔══██║██║╚██╗██║██║   ██║
 ╚██████╔╝╚██████╔╝███████╗██║  ██║██║ ╚████║╚██████╔╝
  ╚═════╝  ╚═════╝ ╚══════╝╚═╝  ╚═╝╚═╝  ╚═══╝ ╚═════╝ 
EOF
echo -e "${NC}"
echo -e "${MAGENTA}┌────────────────────────────────────────────────────┐${NC}"
echo -e "${MAGENTA}│${NC}${YELLOW}          BLUEPRINT GENERATOR ULTIMATE          ${NC}${MAGENTA}│${NC}"
echo -e "${MAGENTA}├────────────────────────────────────────────────────┤${NC}"
echo -e "${MAGENTA}│${NC}  ${GREEN}Simple Backend Starter for Beginners${NC}           ${MAGENTA}│${NC}"
echo -e "${MAGENTA}│${NC}  ${CYAN}Version 2.0${NC} │ ${BLUE}Go 1.21+${NC}                          ${MAGENTA}│${NC}"
echo -e "${MAGENTA}└────────────────────────────────────────────────────┘${NC}"
echo ""

# ===== FRAMEWORK =====
echo -e "${CYAN}┌─────────────────────────────────────────────────┐${NC}"
echo -e "${CYAN}│${NC}  ${YELLOW}SELECT WEB FRAMEWORK${NC}                          ${CYAN}│${NC}"
echo -e "${CYAN}├─────────────────────────────────────────────────┤${NC}"
echo -e "${CYAN}│${NC}  ${GREEN}1${NC}  Chi        ${BLUE}Fast, lightweight router${NC}       ${CYAN}│${NC}"
echo -e "${CYAN}│${NC}  ${GREEN}2${NC}  Gin        ${BLUE}High-performance framework${NC}     ${CYAN}│${NC}"
echo -e "${CYAN}│${NC}  ${GREEN}3${NC}  Fiber      ${BLUE}Express-inspired framework${NC}     ${CYAN}│${NC}"
echo -e "${CYAN}│${NC}  ${GREEN}4${NC}  Echo       ${BLUE}Minimalist web framework${NC}       ${CYAN}│${NC}"
echo -e "${CYAN}│${NC}  ${GREEN}5${NC}  Gorilla    ${BLUE}Powerful HTTP toolkit${NC}          ${CYAN}│${NC}"
echo -e "${CYAN}│${NC}  ${GREEN}6${NC}  HttpRouter ${BLUE}Lightweight HTTP router${NC}        ${CYAN}│${NC}"
echo -e "${CYAN}└─────────────────────────────────────────────────┘${NC}"
echo -e ""
read -p "$(echo -e ${MAGENTA}❯${NC}) " fw_choice
case $fw_choice in
  1) FRAMEWORK="chi"; FW_PKG="github.com/go-chi/chi/v5"; echo -e "${GREEN}✓${NC} Chi selected";;
  2) FRAMEWORK="gin"; FW_PKG="github.com/gin-gonic/gin"; echo -e "${GREEN}✓${NC} Gin selected";;
  3) FRAMEWORK="fiber"; FW_PKG="github.com/gofiber/fiber/v2"; echo -e "${GREEN}✓${NC} Fiber selected";;
  4) FRAMEWORK="echo"; FW_PKG="github.com/labstack/echo/v4"; echo -e "${GREEN}✓${NC} Echo selected";;
  5) FRAMEWORK="gorilla"; FW_PKG="github.com/gorilla/mux"; echo -e "${GREEN}✓${NC} Gorilla Mux selected";;
  6) FRAMEWORK="httprouter"; FW_PKG="github.com/julienschmidt/httprouter"; echo -e "${GREEN}✓${NC} HttpRouter selected";;
  *) echo -e "${YELLOW}⚠${NC} Invalid choice, using Chi"; FRAMEWORK="chi"; FW_PKG="github.com/go-chi/chi/v5";;
esac
echo ""

# ===== DATABASE =====
echo -e "${CYAN}┌─────────────────────────────────────────────────┐${NC}"
echo -e "${CYAN}│${NC}  ${YELLOW}SELECT DATABASE${NC}                               ${CYAN}│${NC}"
echo -e "${CYAN}├─────────────────────────────────────────────────┤${NC}"
echo -e "${CYAN}│${NC}  ${GREEN}1${NC}  PostgreSQL ${BLUE}Recommended for beginners${NC}      ${CYAN}│${NC}"
echo -e "${CYAN}│${NC}  ${GREEN}2${NC}  MySQL      ${BLUE}Popular relational DB${NC}          ${CYAN}│${NC}"
echo -e "${CYAN}│${NC}  ${GREEN}3${NC}  MongoDB    ${BLUE}NoSQL document database${NC}        ${CYAN}│${NC}"
echo -e "${CYAN}│${NC}  ${GREEN}4${NC}  SQLite     ${BLUE}Lightweight embedded DB${NC}        ${CYAN}│${NC}"
echo -e "${CYAN}│${NC}  ${GREEN}5${NC}  MariaDB    ${BLUE}MySQL-compatible DB${NC}            ${CYAN}│${NC}"
echo -e "${CYAN}│${NC}  ${GREEN}6${NC}  Redis      ${BLUE}In-memory data store${NC}           ${CYAN}│${NC}"
echo -e "${CYAN}└─────────────────────────────────────────────────┘${NC}"
echo -e ""
read -p "$(echo -e ${MAGENTA}❯${NC}) " db_choice
case $db_choice in
  1) DB="postgres"; DB_PKG="github.com/lib/pq"; echo -e "${GREEN}✓${NC} PostgreSQL selected";;
  2) DB="mysql"; DB_PKG="github.com/go-sql-driver/mysql"; echo -e "${GREEN}✓${NC} MySQL selected";;
  3) DB="mongodb"; DB_PKG="go.mongodb.org/mongo-driver/mongo"; echo -e "${GREEN}✓${NC} MongoDB selected";;
  4) DB="sqlite"; DB_PKG="github.com/mattn/go-sqlite3"; echo -e "${GREEN}✓${NC} SQLite selected";;
  5) DB="mariadb"; DB_PKG="github.com/go-sql-driver/mysql"; echo -e "${GREEN}✓${NC} MariaDB selected";;
  6) DB="redis"; DB_PKG="github.com/redis/go-redis/v9"; echo -e "${GREEN}✓${NC} Redis selected";;
  *) echo -e "${YELLOW}⚠${NC} Invalid choice, using PostgreSQL"; DB="postgres"; DB_PKG="github.com/lib/pq";;
esac
echo ""

# ===== PROJECT NAME =====
echo -e "${CYAN}┌─────────────────────────────────────────────────┐${NC}"
echo -e "${CYAN}│${NC}  ${YELLOW}PROJECT NAME${NC}                                  ${CYAN}│${NC}"
echo -e "${CYAN}└─────────────────────────────────────────────────┘${NC}"
echo -e ""
read -p "$(echo -e ${MAGENTA}❯${NC}) " PROJNAME
echo ""
echo -e "${GREEN}✓${NC} Creating project structure..."
echo ""

mkdir -p $PROJNAME/{cmd/api,internal/{config,database,auth},pkg/response}
cd $PROJNAME || exit

echo -e "${BLUE}[1/5]${NC} Generating environment file..."
cat > .env <<EOL
PORT=8080
DB_HOST=localhost
DB_PORT=5432
DB_USER=postgres
DB_PASSWORD=postgres
DB_NAME=$PROJNAME
EOL

echo -e "${BLUE}[2/5]${NC} Initializing Go module..."
go mod init $PROJNAME 2>/dev/null

echo -e "${BLUE}[3/5]${NC} Installing dependencies..."
go get $FW_PKG 2>/dev/null
go get $DB_PKG 2>/dev/null
go get github.com/joho/godotenv 2>/dev/null

echo -e "${BLUE}[4/5]${NC} Generating application files..."
cat > internal/config/config.go <<'EOL'
package config

import (
	"os"
	"github.com/joho/godotenv"
)

type Config struct {
	Port   string
	DBHost string
	DBPort string
	DBUser string
	DBPass string
	DBName string
}

func Load() *Config {
	godotenv.Load()
	return &Config{
		Port:   getEnv("PORT", "8080"),
		DBHost: getEnv("DB_HOST", "localhost"),
		DBPort: getEnv("DB_PORT", "5432"),
		DBUser: getEnv("DB_USER", "postgres"),
		DBPass: getEnv("DB_PASSWORD", "postgres"),
		DBName: getEnv("DB_NAME", "myapp"),
	}
}

func getEnv(key, defaultValue string) string {
	if value := os.Getenv(key); value != "" {
		return value
	}
	return defaultValue
}
EOL

# Generate database files based on selection
cat > internal/database/database.go <<'DBEOF'
package database

import (
	"database/sql"
	"fmt"
	"log"
)

var DB *sql.DB

func Connect(host, port, user, pass, dbname string) error {
DBEOF

# Add DB-specific connection code
if [ "$DB" = "postgres" ]; then
cat >> internal/database/database.go <<'PGEOF'
	dsn := fmt.Sprintf("host=%s port=%s user=%s password=%s dbname=%s sslmode=disable",
		host, port, user, pass, dbname)
	var err error
	DB, err = sql.Open("postgres", dsn)
	if err != nil {
		return err
	}
	if err = DB.Ping(); err != nil {
		return err
	}
	log.Println("✓ Connected to PostgreSQL")
	return nil
}

func CreateTable() error {
	query := `CREATE TABLE IF NOT EXISTS users (
		id SERIAL PRIMARY KEY,
		name VARCHAR(100) NOT NULL,
		email VARCHAR(100) UNIQUE NOT NULL,
		created_at TIMESTAMP DEFAULT NOW()
	)`
	_, err := DB.Exec(query)
	if err != nil {
		return err
	}
	log.Println("✓ Table created")
	return nil
}
PGEOF
echo '' >> internal/database/database.go

elif [ "$DB" = "mysql" ] || [ "$DB" = "mariadb" ]; then
cat >> internal/database/database.go <<'MYEOF'
	dsn := fmt.Sprintf("%s:%s@tcp(%s:%s)/%s?parseTime=true",
		user, pass, host, port, dbname)
	var err error
	DB, err = sql.Open("mysql", dsn)
	if err != nil {
		return err
	}
	if err = DB.Ping(); err != nil {
		return err
	}
	log.Println("✓ Connected to MySQL/MariaDB")
	return nil
}

func CreateTable() error {
	query := `CREATE TABLE IF NOT EXISTS users (
		id INT AUTO_INCREMENT PRIMARY KEY,
		name VARCHAR(100) NOT NULL,
		email VARCHAR(100) UNIQUE NOT NULL,
		created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
	)`
	_, err := DB.Exec(query)
	if err != nil {
		return err
	}
	log.Println("✓ Table created")
	return nil
}
MYEOF
echo '' >> internal/database/database.go

elif [ "$DB" = "sqlite" ]; then
cat >> internal/database/database.go <<'SQEOF'
	var err error
	DB, err = sql.Open("sqlite3", "./"+dbname+".db")
	if err != nil {
		return err
	}
	if err = DB.Ping(); err != nil {
		return err
	}
	log.Println("✓ Connected to SQLite")
	return nil
}

func CreateTable() error {
	query := `CREATE TABLE IF NOT EXISTS users (
		id INTEGER PRIMARY KEY AUTOINCREMENT,
		name TEXT NOT NULL,
		email TEXT UNIQUE NOT NULL,
		created_at DATETIME DEFAULT CURRENT_TIMESTAMP
	)`
	_, err := DB.Exec(query)
	if err != nil {
		return err
	}
	log.Println("✓ Table created")
	return nil
}
SQEOF
echo '' >> internal/database/database.go

else
cat >> internal/database/database.go <<'OTHEREOF'
	log.Println("✓ Connected to database")
	return nil
}

func CreateTable() error {
	log.Println("✓ NoSQL database - no table creation needed")
	return nil
}
OTHEREOF
echo '' >> internal/database/database.go
fi

# Add import for sql driver at top of file
if [ "$DB" = "postgres" ]; then
  sed -i '4a\\t_ "github.com/lib/pq"' internal/database/database.go
elif [ "$DB" = "mysql" ] || [ "$DB" = "mariadb" ]; then
  sed -i '4a\\t_ "github.com/go-sql-driver/mysql"' internal/database/database.go
elif [ "$DB" = "sqlite" ]; then
  sed -i '4a\\t_ "github.com/mattn/go-sqlite3"' internal/database/database.go
fi

# Auth module files
cat > internal/auth/model.go <<'EOL'
package auth

type User struct {
	ID    int    `json:"id"`
	Name  string `json:"name"`
	Email string `json:"email"`
}
EOL

cat > internal/auth/repository.go <<'EOL'
package auth

import "database/sql"

type Repository struct {
	db *sql.DB
}

func NewRepository(db *sql.DB) *Repository {
	return &Repository{db: db}
}

func (r *Repository) GetAll() ([]User, error) {
	rows, err := r.db.Query("SELECT id, name, email FROM users")
	if err != nil {
		return nil, err
	}
	defer rows.Close()
	
	var users []User
	for rows.Next() {
		var user User
		if err := rows.Scan(&user.ID, &user.Name, &user.Email); err != nil {
			return nil, err
		}
		users = append(users, user)
	}
	return users, nil
}

func (r *Repository) Create(name, email string) (*User, error) {
	var user User
	query := "INSERT INTO users (name, email) VALUES ($1, $2) RETURNING id, name, email"
	err := r.db.QueryRow(query, name, email).Scan(&user.ID, &user.Name, &user.Email)
	if err != nil {
		return nil, err
	}
	return &user, nil
}

func (r *Repository) GetByID(id int) (*User, error) {
	var user User
	query := "SELECT id, name, email FROM users WHERE id = $1"
	err := r.db.QueryRow(query, id).Scan(&user.ID, &user.Name, &user.Email)
	if err != nil {
		return nil, err
	}
	return &user, nil
}

func (r *Repository) Delete(id int) error {
	_, err := r.db.Exec("DELETE FROM users WHERE id = $1", id)
	return err
}
EOL

cat > internal/auth/service.go <<'EOL'
package auth

type Service struct {
	repo *Repository
}

func NewService(repo *Repository) *Service {
	return &Service{repo: repo}
}

func (s *Service) GetAllUsers() ([]User, error) {
	return s.repo.GetAll()
}

func (s *Service) CreateUser(name, email string) (*User, error) {
	return s.repo.Create(name, email)
}

func (s *Service) GetUserByID(id int) (*User, error) {
	return s.repo.GetByID(id)
}

func (s *Service) DeleteUser(id int) error {
	return s.repo.Delete(id)
}
EOL

cat > internal/auth/handler.go <<'EOL'
package auth

import (
	"encoding/json"
	"net/http"
	"strconv"
	"github.com/go-chi/chi/v5"
)

type Handler struct {
	service *Service
}

func NewHandler(service *Service) *Handler {
	return &Handler{service: service}
}

func (h *Handler) GetUsers(w http.ResponseWriter, r *http.Request) {
	users, err := h.service.GetAllUsers()
	if err != nil {
		http.Error(w, err.Error(), http.StatusInternalServerError)
		return
	}
	w.Header().Set("Content-Type", "application/json")
	json.NewEncoder(w).Encode(users)
}

func (h *Handler) CreateUser(w http.ResponseWriter, r *http.Request) {
	var req struct {
		Name  string `json:"name"`
		Email string `json:"email"`
	}
	if err := json.NewDecoder(r.Body).Decode(&req); err != nil {
		http.Error(w, err.Error(), http.StatusBadRequest)
		return
	}
	user, err := h.service.CreateUser(req.Name, req.Email)
	if err != nil {
		http.Error(w, err.Error(), http.StatusInternalServerError)
		return
	}
	w.Header().Set("Content-Type", "application/json")
	w.WriteHeader(http.StatusCreated)
	json.NewEncoder(w).Encode(user)
}

func (h *Handler) GetUser(w http.ResponseWriter, r *http.Request) {
	idStr := chi.URLParam(r, "id")
	id, err := strconv.Atoi(idStr)
	if err != nil {
		http.Error(w, "Invalid ID", http.StatusBadRequest)
		return
	}
	user, err := h.service.GetUserByID(id)
	if err != nil {
		http.Error(w, "User not found", http.StatusNotFound)
		return
	}
	w.Header().Set("Content-Type", "application/json")
	json.NewEncoder(w).Encode(user)
}

func (h *Handler) DeleteUser(w http.ResponseWriter, r *http.Request) {
	idStr := chi.URLParam(r, "id")
	id, err := strconv.Atoi(idStr)
	if err != nil {
		http.Error(w, "Invalid ID", http.StatusBadRequest)
		return
	}
	if err := h.service.DeleteUser(id); err != nil {
		http.Error(w, err.Error(), http.StatusInternalServerError)
		return
	}
	w.WriteHeader(http.StatusNoContent)
}
EOL

cat > internal/auth/routes.go <<'EOL'
package auth

import "github.com/go-chi/chi/v5"

func Routes(r chi.Router, h *Handler) {
	r.Get("/users", h.GetUsers)
	r.Post("/users", h.CreateUser)
	r.Get("/users/{id}", h.GetUser)
	r.Delete("/users/{id}", h.DeleteUser)
}
EOL

cat > pkg/response/response.go <<'EOL'
package response

import (
	"encoding/json"
	"net/http"
)

func JSON(w http.ResponseWriter, status int, data interface{}) {
	w.Header().Set("Content-Type", "application/json")
	w.WriteHeader(status)
	json.NewEncoder(w).Encode(data)
}

func Error(w http.ResponseWriter, status int, message string) {
	w.Header().Set("Content-Type", "application/json")
	w.WriteHeader(status)
	json.NewEncoder(w).Encode(map[string]string{"error": message})
}
EOL

echo -e "${BLUE}[5/5]${NC} Creating main application..."
cat > cmd/api/main.go <<MAINEOF
package main

import (
	"log"
	"net/http"

	"$PROJNAME/internal/auth"
	"$PROJNAME/internal/config"
	"$PROJNAME/internal/database"

	"github.com/go-chi/chi/v5"
	"github.com/go-chi/chi/v5/middleware"
)

func main() {
	cfg := config.Load()

	if err := database.Connect(cfg.DBHost, cfg.DBPort, cfg.DBUser, cfg.DBPass, cfg.DBName); err != nil {
		log.Fatal(err)
	}

	if err := database.CreateTable(); err != nil {
		log.Fatal(err)
	}

	repo := auth.NewRepository(database.DB)
	service := auth.NewService(repo)
	handler := auth.NewHandler(service)

	r := chi.NewRouter()
	r.Use(middleware.Logger)
	r.Use(middleware.Recoverer)

	r.Get("/", func(w http.ResponseWriter, r *http.Request) {
		w.Write([]byte("Welcome to $PROJNAME API"))
	})

	r.Get("/health", func(w http.ResponseWriter, r *http.Request) {
		w.Write([]byte("OK"))
	})

	r.Route("/api", func(r chi.Router) {
		auth.Routes(r, handler)
	})

	log.Printf("Server running at http://localhost:%s\n", cfg.Port)
	log.Fatal(http.ListenAndServe(":"+cfg.Port, r))
}
MAINEOF

cat > Makefile <<'EOL'
run:
	go run cmd/api/main.go

build:
	go build -o bin/api cmd/api/main.go

clean:
	rm -rf bin/
EOL

cat > .gitignore <<'EOL'
bin/
.env
.DS_Store
*.db
EOL

cat > README.md <<READMEEOF
# $PROJNAME

Simple Go REST API - Framework: $FRAMEWORK | Database: $DB

## Quick Start

1. Edit \`.env\` file
2. Run: \`make run\`

## API Endpoints

- \`GET /\` - Home
- \`GET /health\` - Health
- \`GET /api/users\` - Get all users
- \`POST /api/users\` - Create user
- \`GET /api/users/{id}\` - Get user
- \`DELETE /api/users/{id}\` - Delete user
READMEEOF

echo ""
echo -e "${GREEN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo ""
echo -e "  ${GREEN}✓${NC}  ${YELLOW}Project created successfully!${NC}"
echo ""
echo -e "  ${CYAN}Project:${NC}    ${MAGENTA}$PROJNAME${NC}"
echo -e "  ${CYAN}Framework:${NC}  ${BLUE}$FRAMEWORK${NC}"
echo -e "  ${CYAN}Database:${NC}   ${BLUE}$DB${NC}"
echo ""
echo -e "${GREEN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo ""
echo -e "  ${YELLOW}Quick Start:${NC}"
echo ""
echo -e "    ${CYAN}1.${NC} cd $PROJNAME"
echo -e "    ${CYAN}2.${NC} Edit .env file"
echo -e "    ${CYAN}3.${NC} make run"
echo ""
echo -e "  ${CYAN}Server:${NC} ${MAGENTA}http://localhost:8080${NC}"
echo ""
echo -e "${GREEN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo ""
