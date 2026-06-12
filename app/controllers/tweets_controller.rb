class TweetsController < ApplicationController


    before_action :authenticate_user!, only: [:new, :create, :edit, :update, :destroy]
    
    def index
       @tweets = Tweet.all
      search = params[:search]

      @tweets = @tweets.joins(:user).where( "tweets.name LIKE ? OR genre LIKE ? OR address LIKE ? OR food LIKE ?", "%#{search}%","%#{search}%", "%#{search}%" , "%#{search}%" )

    end


     def new
      @tweet = Tweet.new
     end



    def create
     tweet = Tweet.new(tweet_params)

     tweet.user_id = current_user.id


     if tweet.save
      redirect_to action: "index"
     else
       render :new
     end
    end


    def show
    @tweet = Tweet.find(params[:id])
    end

   def edit
    @tweet = Tweet.find(params[:id])
     unless @tweet.user == current_user
      redirect_to tweets_path
     end
   end

   def update
     @tweet = Tweet.find(params[:id])

     unless @tweet.user == current_user
       redirect_to tweets_path and return
     end

     if @tweet.update(tweet_params)

      if tweet_params[:images].present?
       @tweet.images.purge
       @tweet.images.attach(tweet_params[:images])
      end

       redirect_to action: "show", id: @tweet.id
      else
       redirect_to action: "new"
     end
   end

   def destroy
    tweet = Tweet.find(params[:id])

    unless tweet.user == current_user
    redirect_to tweets_path
    return
    end

    tweet.destroy
    redirect_to tweets_path
  end

  private
  def tweet_params
    params.require(:tweet).permit(:name, :address, :genre, :food, images: [])
  end

end