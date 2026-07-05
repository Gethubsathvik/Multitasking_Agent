# Advanced Multitasking Agent Platform (AMAP)

AMAP is a highly scalable, autonomous AI agent system capable of operating across multiple platforms.

## Monorepo Architecture
- **FastAPI Backend**: `apps/api`
- **Next.js Dashboard**: `apps/web`
- **React Native App**: `apps/mobile`
- **Packages**: `packages/*`

## Tech Stack & Languages
This repository includes multiple coding languages and platforms:
- Python (FastAPI backend)
- TypeScript / JavaScript (Next.js web dashboard and Expo mobile app)
- React and React Native
- YAML (Docker Compose, Kubernetes manifests)
- Markdown (documentation)
- Shell / Bash (run scripts and commands)
- Terraform (infrastructure as code)

## Getting Started

### Local Infrastructure
Start the data layer (PostgreSQL, Redis, Qdrant):
```bash
docker-compose up -d
```

### Terraform Infrastructure
Provision the same local infrastructure using Terraform:
```bash
cd infra/terraform
terraform init
terraform apply
```

This Terraform config creates Docker containers for:
- PostgreSQL
- Redis
- Qdrant

### Run API
```bash
cd apps/api
pip install -r requirements.txt
uvicorn main:app --reload
```

### Run API
```bash
cd apps/api
pip install -r requirements.txt
uvicorn main:app --reload
```

### Run Web Dashboard
```bash
cd apps/web
npm run dev
```

### Run Mobile App
```bash
cd apps/mobile
npm run start
```

## Repository
This project is available on GitHub:
https://github.com/Gethubsathvik/Multitasking_Agent.git
