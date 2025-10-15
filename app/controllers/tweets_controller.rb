class TweetsController < ApplicationController
  # 投稿一覧
  def index
    @tweets = Tweet.all.order(created_at: :desc)
  end

  # 投稿作成
  def create
    if session[:login_uid].nil?
      redirect_to top_login_form_path, alert: "ログインしてください"
      return
    end

    user = User.find_by(uid: session[:login_uid])
    tweet = Tweet.new(message: params[:message], user_id: user.id)

    if tweet.save
      redirect_to root_path, notice: "ツイートしました"
    else
      redirect_to root_path, alert: "ツイートできませんでした"
    end
  end

end
