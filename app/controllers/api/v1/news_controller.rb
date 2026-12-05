class Api::V1::NewsController < ApplicationController
  allow_unauthenticated_access only: %i[ index by_client ]
  before_action :set_news, only: %i[ update destroy ]

  # GET /news
  def index
    @news = News.all

    render json: @news
  end

  # POST /news
  def create
    @news = News.new(news_params)

    if @news.save
      render json: @news, status: :created, location: @news
    else
      render json: @news.errors, status: :unprocessable_content
    end
  end

  # PATCH/PUT /news/1
  def update
    if @news.update(news_params)
      render json: @news
    else
      render json: @news.errors, status: :unprocessable_content
    end
  end

  # DELETE /news/1
  def destroy
    @news.destroy!
  end

  def by_client
    client_id = Client.find_by(slug: params[:client]).id

    @news = News.find_by(client_id: client_id)
    render json: @news, except: [:client_id]
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_news
      @news = News.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def news_params
      params.expect(news: [ :title, :body, :client_id ])
    end
end
