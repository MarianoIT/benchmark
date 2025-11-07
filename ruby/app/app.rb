require 'sinatra'

set :port, 5506
set :bind, '0.0.0.0'
set :logging, false
set :quiet, true

get '/' do
  'Hello World!'
end