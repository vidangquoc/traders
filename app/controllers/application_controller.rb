class ApplicationController < ActionController::Base
  # Prevent CSRF attacks by raising an exception.
  # For APIs, you may want to use :null_session instead.
  # protect_from_forgery with: :exception, unless: -> { request.format.json? }
  after_filter :backup_database
  
  private
  
  def backup_database
    if !request.get? && Rails.env.production?
      Log.debug('going to backup')
      `./backup`
      `cd /home/vidaica/projects/traders/`
      `git add traders.sql`
      `git commit -m "db backup at #{DateTime.now.strftime('%Y-%m-%d %H:%M:%S')}"`
    else
      Log.debug('not going to backup')
    end
  end
  
end
