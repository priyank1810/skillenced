# AI-Powered LMS Development Guide

## 🚀 Quick Start

### Option 1: Automated Setup (Recommended)
```bash
./setup.sh
```

### Option 2: Manual Setup

#### Prerequisites
- Docker & Docker Compose
- Node.js 18+ (for local development)
- Ruby 3.2+ (for local development)
- PostgreSQL 14+ (if running locally)
- Redis 7+ (if running locally)

#### Step-by-Step Setup

1. **Clone the repository**
   ```bash
   git clone <your-repo>
   cd lms
   ```

2. **Environment Configuration**
   ```bash
   cp .env.example .env
   # Edit .env with your actual values
   ```

3. **Docker Setup (Recommended)**
   ```bash
   # Start database and cache services
   docker-compose up -d postgres redis
   
   # Setup backend
   cd backend
   bundle install
   rails db:create db:migrate db:seed
   
   # Start backend
   rails server
   ```

4. **Frontend Setup**
   ```bash
   cd frontend
   npm install
   npm start
   ```

## 🏗️ Architecture Overview

### Backend (Rails 8 API)
```
backend/
├── app/
│   ├── controllers/           # API controllers
│   ├── models/               # ActiveRecord models
│   ├── graphql/              # GraphQL schema & resolvers
│   ├── services/             # Business logic services
│   ├── jobs/                 # Background jobs (Sidekiq)
│   └── serializers/          # JSON API serializers
├── config/
│   ├── routes.rb            # API routes
│   ├── database.yml         # Database configuration
│   └── initializers/        # App initialization
└── db/
    ├── migrate/             # Database migrations
    └── seeds.rb             # Sample data
```

### Frontend (React + TypeScript)
```
frontend/
├── src/
│   ├── components/          # Reusable UI components
│   ├── pages/               # Page components
│   ├── store/               # Redux store & slices
│   ├── services/            # API services (Apollo Client)
│   ├── hooks/               # Custom React hooks
│   ├── utils/               # Utility functions
│   └── types/               # TypeScript type definitions
├── public/                  # Static assets
└── tailwind.config.js       # Tailwind CSS configuration
```

## 📊 Database Schema (Phase 1)

### Core Models
- **User**: Authentication and profile management
- **Course**: Course content and metadata
- **Lesson**: Individual lessons within courses
- **Enrollment**: User course enrollments
- **Progress**: Learning progress tracking
- **Quiz**: Assessments and quizzes
- **Certificate**: Completion certificates
- **ChatMessage**: AI tutor conversations

## 🔌 API Endpoints

### GraphQL Endpoint
- **Development**: `http://localhost:3000/graphql`
- **GraphiQL**: `http://localhost:3000/graphiql`

### Key Queries & Mutations
```graphql
# Authentication
mutation signIn($email: String!, $password: String!) {
  signIn(email: $email, password: $password) {
    token
    user { id email name }
  }
}

# Courses
query courses($first: Int, $after: String) {
  courses(first: $first, after: $after) {
    edges {
      node { id title description }
    }
  }
}

# AI Tutor
mutation askAiTutor($courseId: ID!, $question: String!) {
  askAiTutor(courseId: $courseId, question: $question) {
    response
    confidence
  }
}
```

## 🤖 AI Integration

### OpenAI Services
- **AI Tutor**: Real-time Q&A assistance
- **Content Summarization**: Lesson summaries
- **Quiz Generation**: Automated assessment creation
- **Personalization**: Learning path recommendations

### Configuration
```ruby
# config/initializers/openai.rb
OpenAI.configure do |config|
  config.access_token = ENV['OPENAI_API_KEY']
  config.organization_id = ENV['OPENAI_ORGANIZATION_ID'] # Optional
end
```

## 🧪 Testing

### Backend Testing
```bash
cd backend
bundle exec rspec
```

### Frontend Testing
```bash
cd frontend
npm test
```

### API Testing
```bash
# Using curl
curl -X POST http://localhost:3000/graphql \
  -H "Content-Type: application/json" \
  -d '{"query": "{ courses { id title } }"}'
```

## 🚀 Deployment

### Docker Production
```bash
docker-compose -f docker-compose.prod.yml up --build
```

### AWS ECS Deployment
- Backend: Docker image → ECR → ECS Fargate
- Frontend: Build → S3 → CloudFront CDN
- Database: RDS PostgreSQL
- Cache: ElastiCache Redis
- Search: OpenSearch Service

## 🔧 Development Workflow

### Adding New Features
1. Create feature branch
2. Add backend models/GraphQL schema
3. Create frontend components
4. Add tests
5. Create pull request

### Database Changes
```bash
cd backend
rails generate migration CreateNewModel field:type
rails db:migrate
```

### GraphQL Schema Updates
```bash
cd backend
rails generate graphql:object NewType
rails generate graphql:mutation CreateNew
```

## 📝 Phase 1 MVP Features Checklist

- [ ] User authentication (JWT)
- [ ] Course management (CRUD)
- [ ] Lesson content (text, video, documents)
- [ ] User enrollments
- [ ] Progress tracking
- [ ] Basic quizzes
- [ ] AI tutor chat
- [ ] Completion certificates
- [ ] File upload (S3)
- [ ] Search functionality

## 🛠️ Useful Commands

### Backend
```bash
# Console
rails console

# Database
rails db:reset
rails db:seed

# Background jobs
bundle exec sidekiq

# Code quality
rubocop -a
```

### Frontend
```bash
# Development server
npm start

# Build for production
npm run build

# Type checking
npm run type-check

# Linting
npm run lint
```

### Docker
```bash
# View logs
docker-compose logs -f backend
docker-compose logs -f frontend

# Restart services
docker-compose restart

# Clean up
docker-compose down -v
docker system prune
```

## 🐛 Troubleshooting

### Common Issues

1. **Database connection errors**
   - Ensure PostgreSQL is running
   - Check database.yml configuration
   - Verify environment variables

2. **Frontend build errors**
   - Clear node_modules and reinstall
   - Check Node.js version compatibility
   - Verify environment variables

3. **GraphQL errors**
   - Check GraphiQL for schema validation
   - Verify resolver implementations
   - Check authentication tokens

4. **AI integration issues**
   - Verify OpenAI API key
   - Check API rate limits
   - Monitor token usage

## 📚 Resources

- [Rails 8 Guides](https://guides.rubyonrails.org/)
- [GraphQL Ruby](https://graphql-ruby.org/)
- [React Documentation](https://react.dev/)
- [Apollo Client](https://www.apollographql.com/docs/react/)
- [Tailwind CSS](https://tailwindcss.com/docs)
- [OpenAI API](https://platform.openai.com/docs) 