FROM ruby:3.4.4-slim

# Rails app lives here
WORKDIR /rails

# Install packages needed to build gems
RUN apt-get update -qq && \
    apt-get install --no-install-recommends -y \
    build-essential \
    curl \
    git \
    libvips \
    pkg-config \
    libyaml-dev \
    redis-server

# Install Node.js
ARG NODE_VERSION=24.13.1
ENV PATH=/usr/local/node/bin:$PATH
RUN curl -sL https://github.com/nodenv/node-build/archive/master.tar.gz | tar xz -C /tmp/ && \
    /tmp/node-build-master/bin/node-build "${NODE_VERSION}" /usr/local/node && \
    rm -rf /tmp/node-build-master

# Install yarn
ARG YARN_VERSION=1.22.22
RUN corepack enable && \
    corepack prepare yarn@$YARN_VERSION --activate

# Install application gems
COPY Gemfile Gemfile.lock ./
RUN bundle install

# Copy application code
COPY . .

# Install application node_modules
RUN yarn install

# Precompile bootsnap code for faster boot times
RUN bundle exec bootsnap precompile app/ lib/

ENV RAILS_ENV=development
ENV REDIS_URL=redis://127.0.0.1:6379

# Start the server by default, this can be overwritten at runtime
EXPOSE 3000

ENTRYPOINT ["./bin/docker-entrypoint"]
