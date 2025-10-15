class LikesController < ApplicationController
  def create
    if session[:login_uid]
      user = User.find_by(uid: session[:login_uid])
      tweet = Tweet.find(params[:tweet_id])
      user.like_tweets << tweet unless user.like_tweets.exists?(tweet.id)
      redirect_to root_path
    else
      redirect_to root_path, alert: "ログインしてください"
    end
  end

  def destroy
    if session[:login_uid]
      user = User.find_by(uid: session[:login_uid])
      tweet = Tweet.find(params[:id])
      like = tweet.likes.find_by(user_id: user.id)
      like.destroy if like
      redirect_to root_path
    else
      redirect_to root_path, alert: "ログインしてください"
    end
  end
end
