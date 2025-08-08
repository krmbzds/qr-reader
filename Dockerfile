FROM ruby:3.4.5-slim

RUN apt-get update && apt-get install -y \
    build-essential \
    imagemagick \
    libmagickwand-dev \
    zbar-tools \
    && sed -i '/PDF/d' /etc/ImageMagick-6/policy.xml \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

COPY Gemfile Gemfile.lock ./
RUN gem install bundler:2.7.1 && bundle install

COPY . .

EXPOSE 9292

CMD ["bundle", "exec", "rackup", "-p", "9292", "--host", "0.0.0.0"]
