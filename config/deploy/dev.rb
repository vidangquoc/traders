set :deploy_to, "/home/vidaica/deployed_projects/traders_dev"
set :repo_url,  "file:///home/vidaica/deployed_projects/repositories/traders.git"
set :stage, 'development'
set :branch, 'master'
set :ssh_options, { user: 'vidaica' }

role :app, 'localhost'
role :web, 'localhost'
role :db, 'localhost'