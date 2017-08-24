set :deploy_to, "/home/vidaica/deployed_projects/traders"
set :repo_url,  "file:///home/vidaica/deployed_projects/repositories/traders.git"
set :stage, 'production'
set :branch, 'master'
set :ssh_options, { user: 'vidaica' }

role :app, 'localhost'
role :web, 'localhost'
role :db, 'localhost'