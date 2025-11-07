FROM ruby:3.3-alpine3.18

RUN apk update && apk upgrade --no-cache
RUN apk add --no-cache build-base apache2-utils

WORKDIR /app

COPY app/Gemfile* ./

RUN bundle config set without 'development test' && bundle install

COPY app/ .

EXPOSE 5506

CMD ["ruby", "app.rb"]