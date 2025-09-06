#!/bin/bash

# AI-Powered LMS Setup Script
echo "🚀 Setting up AI-Powered LMS..."

# Check if required tools are installed
echo "📋 Checking prerequisites..."

# Check for Docker
if ! command -v docker &> /dev/null; then
    echo "❌ Docker is required but not installed. Please install Docker first."
    exit 1
fi

# Check for Docker Compose (plugin or standalone)
if ! command -v docker-compose &> /dev/null && ! docker compose version &> /dev/null; then
    echo "❌ Docker Compose is required but not installed. Please install Docker Compose first."
    echo "💡 Install with: sudo apt install docker-compose-plugin"
    exit 1
fi

echo "✅ Prerequisites check passed!"

# Create environment file from example
if [ ! -f .env ]; then
    echo "📝 Creating .env file..."
    cat > .env << EOF
# Database Configuration
DATABASE_URL=postgresql://postgres:password@localhost:5432/lms_development
TEST_DATABASE_URL=postgresql://postgres:password@localhost:5432/lms_test

# Redis Configuration
REDIS_URL=redis://localhost:6379/0

# OpenAI Configuration (replace with your actual key)
OPENAI_API_KEY=your_openai_api_key_here

# JWT Secret for Authentication
JWT_SECRET=your_jwt_secret_here_replace_with_actual_secret

# Rails Configuration
RAILS_ENV=development
SECRET_KEY_BASE=your_secret_key_base_here_replace_with_actual_secret

# AWS Configuration (for production)
AWS_ACCESS_KEY_ID=your_aws_access_key
AWS_SECRET_ACCESS_KEY=your_aws_secret_key
AWS_REGION=us-east-1
AWS_S3_BUCKET=your-s3-bucket-name

# Frontend Configuration
REACT_APP_API_URL=http://localhost:3000/graphql
REACT_APP_WS_URL=ws://localhost:3000/graphql

# Development Ports
BACKEND_PORT=3000
FRONTEND_PORT=3001
EOF
    echo "✅ Created .env file. Please edit it with your actual API keys."
else
    echo "⚠️  .env file already exists. Skipping creation."
fi

# Generate Rails secrets
echo "🔐 Generating Rails secrets..."
cd backend
SECRET_KEY_BASE=$(bundle exec rails secret)
JWT_SECRET=$(bundle exec rails secret)
cd ..

# Update .env with generated secrets
if [[ "$OSTYPE" == "darwin"* ]]; then
    # macOS
    sed -i '' "s/your_secret_key_base_here_replace_with_actual_secret/$SECRET_KEY_BASE/" .env
    sed -i '' "s/your_jwt_secret_here_replace_with_actual_secret/$JWT_SECRET/" .env
else
    # Linux
    sed -i "s/your_secret_key_base_here_replace_with_actual_secret/$SECRET_KEY_BASE/" .env
    sed -i "s/your_jwt_secret_here_replace_with_actual_secret/$JWT_SECRET/" .env
fi

echo "✅ Generated and updated Rails secrets"

# Build and start services
echo "🐳 Building and starting Docker services..."
if command -v docker-compose &> /dev/null; then
    docker-compose up -d postgres redis
else
    docker compose up -d postgres redis
fi

# Wait for PostgreSQL to be ready
echo "⏳ Waiting for PostgreSQL to be ready..."
sleep 10

# Setup database
echo "🗄️  Setting up database..."
cd backend
bundle install
bundle exec rails db:create
bundle exec rails db:migrate
cd ..

echo "🎉 Setup complete!"
echo ""
echo "📚 Next steps:"
echo "1. Edit .env file with your OpenAI API key"
echo "2. Run 'docker-compose up' to start all services"
echo "3. Visit http://localhost:3001 for the frontend"
echo "4. Visit http://localhost:3000/graphiql for GraphQL playground"
echo ""
echo "🔧 Development commands:"
echo "- 'docker-compose up' - Start all services"
echo "- 'docker-compose down' - Stop all services"
echo "- 'docker-compose logs -f [service]' - View logs"
echo ""
echo "Happy coding! 🚀" 