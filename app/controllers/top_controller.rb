require 'bcrypt'

class TopController < ApplicationController
  def main
    if session[:login_uid]
      render "main"
    else
      render "login"
    end
  end
  def login
    user = User.find_by(uid: params[:uid])
    if user.nil?
      render "error", status: :unprocessable_entity
      return
    end
    if BCrypt::Password.new(user.pass) == params[:pass]
      # 認証成功
      session[:login_uid] = user.uid
      redirect_to top_main_url
    else
      render "error", status: :unprocessable_entity 
    end
  end
  def logout
    session.delete(:login_uid)
    redirect_to root_path
  end
  def new
    
  end
  def create
    uid = params[:uid]
    pass = params[:pass]
    if User.exists?(uid: uid)
      flash.now[:alert] = "そのID（#{uid}）はすでに使用されています。"
      render "new", status: :unprocessable_entity
      return
    end
    encrypted_pass = BCrypt::Password.create(pass)
    if uid.blank? || pass.blank?
    　error_message = ""
      error_message += "・ユーザーIDを入力してください\n" if uid.blank?
      error_message += "・パスワードを入力してください" if pass.blank?
      flash.now[:alert] = error_message
      render "new", status: :unprocessable_entity
      return
    end
    user = User.new(uid: uid, pass: encrypted_pass)
    if user.save
      redirect_to root_path, notice: "ユーザーID「#{uid}」の登録が完了しました。ログインしてください。"
    else
      flash.now[:alert] = "ユーザー登録に失敗しました。"
      render "new", status: :unprocessable_entity
    end
  end

end

