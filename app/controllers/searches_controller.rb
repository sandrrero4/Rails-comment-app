class SearchesController < ApplicationController
  def show
    @query = params[:q].to_s.strip
    @results = @query.present? ? Comment.search(@query) : []
  end
end
