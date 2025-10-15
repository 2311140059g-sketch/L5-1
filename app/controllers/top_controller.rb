class TopController < ApplicationController
  # トップページ（ツイート一覧）
  def main
    @tweets = Tweet.all.order(created_at: :desc)
  end

  def login_form
  end

  # ログイン処理
  def login
    user = User.find_by(uid: params[:uid])
    if user&.authenticate(params[:pass])
      session[:login_uid] = user.uid
      redirect_to root_path, notice: "ログインしました。"
    else
      flash[:alert] = "ログイン失敗"
      render :login_form
    end
  end

  # ログアウト
  def logout
    reset_session
    redirect_to root_path, notice: "ログアウトしました。"
  end
end
