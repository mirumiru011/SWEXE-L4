class TopController < ApplicationController
  def main
    if session[:login_uid]
        render "main"
    else
        render "login"
    end
  end
  
  if BCrypt::Password.new(user.pass) == params[:pass]
    session[:login_uid] = user.uid
    redirect_to top_main_url 
  else
   render "error", status: :unprocessable_entity
  end
end
