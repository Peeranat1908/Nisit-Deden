# Nisit-Diden (ระบบนิสิตดีเด่น)

[![Go](https://img.shields.io/badge/Go-1.25+-00ADD8?style=for-the-badge&logo=go&logoColor=white)](https://golang.org)
[![Next.js](https://img.shields.io/badge/Next.js-16+-000000?style=for-the-badge&logo=next.js&logoColor=white)](https://nextjs.org)
[![React](https://img.shields.io/badge/React-19-61DAFB?style=for-the-badge&logo=react&logoColor=black)](https://reactjs.org)
[![PostgreSQL](https://img.shields.io/badge/PostgreSQL-15-4169E1?style=for-the-badge&logo=postgresql&logoColor=white)](https://www.postgresql.org)
[![Docker](https://img.shields.io/badge/Docker-Compose-2496ED?style=for-the-badge&logo=docker&logoColor=white)](https://www.docker.com)
[![Kubernetes](https://img.shields.io/badge/Kubernetes-K8s-326CE5?style=for-the-badge&logo=kubernetes&logoColor=white)](https://kubernetes.io)

ระบบบริหารจัดการและเสนอชื่อนิสิตดีเด่น (Outstanding Student Award & Nomination Management System) — โครงสร้างแบบ Monorepo ที่รวบรวมระบบ Backend (Go Fiber), Frontend (Next.js), ฐานข้อมูล PostgreSQL และ Kubernetes Deployment Configuration

---

## 📁 โครงสร้างโปรเจกต์ (Project Structure)

```text
Nisit-Diden/
├── backend/                  # RESTful API Backend (Golang Fiber + GORM)
│   ├── config/               # Database & App configurations
│   ├── internal/             # Handlers, Models, Repositories, Usecases
│   ├── migration/            # Database seeders & migration logic
│   ├── Dockerfile            # Multi-stage Docker build for Backend
│   ├── docker-compose.yml    # Docker Compose for Database & pgAdmin
│   ├── go.mod / go.sum       # Go module dependencies
│   └── main.go               # Backend entrypoint
├── frontend/                 # Web Application Frontend (Next.js 16 + React 19)
│   ├── src/
│   │   ├── api/              # API Client & Axios setup
│   │   ├── app/              # Next.js App Router pages
│   │   ├── components/       # Reusable UI components
│   │   ├── context/          # React Contexts
│   │   └── lib/              # Utility functions & helpers
│   ├── Dockerfile            # Multi-stage Docker build for Frontend
│   └── package.json          # Frontend dependencies & scripts
├── k8s/                      # Kubernetes manifests (Ingress, Services, Deployments)
├── docker-compose.yml        # Full-stack Docker Compose
├── Makefile                  # Automation commands for development & build
└── README.md                 # Project documentation
```

---

## 🛠️ ความต้องการของระบบ (Prerequisites)

- **Go**: Version 1.25 หรือใหม่กว่า
- **Node.js**: Version 20 หรือใหม่กว่า และ npm
- **Docker & Docker Compose**: สำหรับรัน Database และ Containerized Services
- **Make**: สำหรับรันชุดคำสั่งใน Makefile

---

## 🚀 เริ่มต้นใช้งาน (Quick Start)

### 1. ตั้งค่า Environment Variables

คัดลอกไฟล์ตัวอย่าง `.env.example` ไปเป็น `.env` ในโฟลเดอร์ `backend/`:

```bash
cp backend/.env.example backend/.env
```

แก้ไขค่าใน `backend/.env` ตามสภาพแวดล้อมของคุณ (เช่น Google OAuth Client ID/Secret, Database Credentials):

```ini
DB_NAME=mydb
DB_USER=admin
DB_PASSWORD=admin123
DB_HOST=localhost # หรือ postgres เมื่อรันผ่าน docker network
DB_PORT=5432

DATABASE_URL=postgresql://${DB_USER}:${DB_PASSWORD}@${DB_HOST}:${DB_PORT}/${DB_NAME}?sslmode=disable

HOST=0.0.0.0
PORT=8080

JWT_SECRET=dev-secret
GOOGLE_CLIENT_ID=your-google-client-id
GOOGLE_CLIENT_SECRET=your-google-client-secret
GOOGLE_REDIRECT_URL=http://localhost:8080/api/auth/google/callback
FRONTEND_BASE_URL=http://localhost:3000
```

---

### 2. ติดตั้ง Dependencies

คุณสามารถติดตั้ง dependencies ของทั้ง Backend และ Frontend พร้อมกันได้ด้วยคำสั่ง:

```bash
make install
```

หรือแยกตามโฟลเดอร์:
- **Backend**: `make install-backend`
- **Frontend**: `make install-frontend`

---

### 3. รันโปรเจกต์ในโหมด Development

#### ขั้นตอนที่ 3.1: เปิดใช้งาน PostgreSQL และ pgAdmin
```bash
make dev-db
```

#### ขั้นตอนที่ 3.2: รัน Backend Server (Go Fiber)
```bash
# ใน Terminal หน้าต่างที่ 1
make backend
# Server จะเริ่มทำงานที่ http://localhost:8080
```

#### ขั้นตอนที่ 3.3: รัน Frontend Server (Next.js)
```bash
# ใน Terminal หน้าต่างที่ 2
make frontend
# Web Application จะพร้อมใช้งานที่ http://localhost:3000
```

---

### 4. รันแบบ Full-Stack ด้วย Docker Compose

หากต้องการรันทุกบริการ (Frontend, Backend, PostgreSQL, pgAdmin) ผ่าน Docker:

```bash
make docker-up
```

ดู Logs:
```bash
make docker-logs
```

หยุดการทำงาน:
```bash
make docker-down
```

---

## 🌐 Default Ports & Services

| Service | URL / Port | ข้อมูลเพิ่มเติม |
| :--- | :--- | :--- |
| **Frontend** | [http://localhost:3000](http://localhost:3000) | Next.js App |
| **Backend API** | [http://localhost:8080](http://localhost:8080) | Go Fiber REST API |
| **PostgreSQL** | `localhost:5432` | DB: `mydb`, User: `admin`, Pass: `admin123` |
| **pgAdmin** | [http://localhost:5050](http://localhost:5050) | Email: `admin@admin.com`, Pass: `admin` |

---

## 📋 คำสั่งใน Makefile (Command Reference)

คุณสามารถดูรายการคำสั่งทั้งหมดได้ด้วยคำสั่ง `make` หรือ `make help`:

| คำสั่ง | คำอธิบาย |
| :--- | :--- |
| `make help` | แสดงรายการคำสั่งทั้งหมดใน Makefile |
| `make install` | ติดตั้ง dependencies ทั้งหมด (Go modules + NPM packages) |
| `make install-backend` | ติดตั้ง Go dependencies ใน `backend/` |
| `make install-frontend` | ติดตั้ง NPM dependencies ใน `frontend/` |
| `make dev-db` | เริ่มต้น container PostgreSQL และ pgAdmin ในพื้นหลัง |
| `make stop-db` | หยุด container PostgreSQL และ pgAdmin |
| `make backend` / `make dev-backend` | รัน Backend ในโหมด Local Development |
| `make frontend` / `make dev-frontend` | รัน Next.js Frontend ในโหมด Local Development |
| `make build` | สั่ง Build ทั้ง Backend binary และ Frontend bundle |
| `make build-backend` | คอมไพล์ Go binary สำหรับ Backend (`backend/main`) |
| `make build-frontend` | Build Next.js สำหรับ Production |
| `make docker-up` | เริ่มต้นใช้งานทุก Service ด้วย Docker Compose |
| `make docker-down` | หยุดและลบ Docker Compose containers ทั้งหมด |
| `make docker-build` | Build Docker images สำหรับ Backend และ Frontend ภายในเครื่อง |
| `make docker-logs` | ดูและติดตาม Logs จาก Docker Compose แบบ Realtime |
| `make lint` | ตรวจสอบคุณภาพโค้ดด้วย Go Vet และ ESLint |
| `make format` | จัดรูปแบบโค้ด Go ด้วย `go fmt` |
| `make test` | รัน Unit Tests ใน Backend |
| `make clean` | ลบไฟล์ Build binary และ Cache ชั่วคราว |

---

## 🔗 Git Remote

Repository นี้ถูกเชื่อมต่อกับ Remote Origin:
```bash
git remote set-url origin git@github.com:Peeranat1908/Nisit-Deden.git
```
