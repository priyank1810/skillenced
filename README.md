# AI-Powered LMS → SkillGraph Evolution

An intelligent Learning Management System that evolves into a comprehensive Skills Graph platform.

## 🛣️ Roadmap Overview

- **Phase 1 (Months 1–3)**: Core LMS MVP with AI Tutor Chat
- **Phase 2 (Months 3–6)**: Intelligent LMS Layer with personalization
- **Phase 3 (Months 6–9)**: Skill Metadata Extraction
- **Phase 4 (Months 9–12)**: SkillGraph Emerges
- **Phase 5 (Months 12–18)**: Enterprise SaaS Scaling

## 🏗️ Architecture

### Frontend (Client)
- React + TypeScript
- Redux Toolkit (UI state, AI chat history)
- Apollo Client (GraphQL queries/mutations)
- D3.js / Cytoscape.js (SkillGraph visualization)
- Deployment: S3 + CloudFront (CDN)

### Backend (API Layer)
- Rails 8 (API-only)
- GraphQL (graphql-ruby)
- Sidekiq (background jobs)
- openai-ruby (AI integration)
- Deployment: Docker → AWS ECS Fargate

### Datastores & Search
- PostgreSQL (AWS RDS, optional pgvector extension)
- OpenSearch (AWS OpenSearch Service)
- Redis (AWS ElastiCache)
- S3 (file uploads, lesson media storage)

## 🚀 Quick Start

### Prerequisites
- Node.js 18+
- Ruby 3.2+
- PostgreSQL 14+
- Redis 7+
- Docker & Docker Compose

### Development Setup

1. **Clone and setup**:
   ```bash
   git clone <your-repo>
   cd lms
   ```

2. **Backend setup**:
   ```bash
   cd backend
   bundle install
   rails db:create db:migrate db:seed
   rails server
   ```

3. **Frontend setup**:
   ```bash
   cd frontend
   npm install
   npm start
   ```

4. **Docker setup** (alternative):
   ```bash
   docker-compose up --build
   ```

## 📁 Project Structure

```
lms/
├── backend/          # Rails 8 API
├── frontend/         # React + TypeScript
├── docker-compose.yml
├── .env.example
└── README.md
```

## 🔧 Environment Variables

Copy `.env.example` to `.env` and configure:
- Database credentials
- Redis URL
- OpenAI API key
- AWS credentials (for production)

## 📝 Current Phase: Phase 1 MVP

Focus on core LMS features:
- Course library (upload text, videos, docs)
- Quizzes & assignments
- User enrollments + progress tracking
- Completion certificates
- AI Tutor Chat inside courses 