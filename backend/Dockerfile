FROM ruby:3.2.0-alpine

# Install system dependencies
RUN apk add --no-cache \
  build-base \
  postgresql-dev \
  imagemagick \
  imagemagick-dev \
  tzdata \
  nodejs \
  npm \
  git

# Set working directory
WORKDIR /app

# Add Rails binstubs to PATH
ENV PATH="/app/bin:$PATH"

# Copy Gemfile and Gemfile.lock
COPY Gemfile Gemfile.lock ./

# Install Ruby dependencies
RUN bundle config set --local deployment false \
  && bundle config set --local path /usr/local/bundle \
  && bundle config set --local without 'development test' \
  && bundle install --jobs 4 --retry 3

# Copy the rest of the application
COPY . .

# Create necessary directories
RUN mkdir -p tmp/pids

# Expose port
EXPOSE 3000

# Start the server
CMD ["bundle", "exec", "rails", "server", "-b", "0.0.0.0"] 