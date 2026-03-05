module Api
  module V1
    class BooksController < ApplicationController
      skip_before_action :authenticate_user!, only: [ :index, :show ]
      def index

        render json: books = Book.all
        # books = Book.available
        #         .by_category(params[:category])
        #         .page(params[:page])
        #         .per(12)

        # render json: {
        #   books: books,
        #   meta: {
        #     current_page: books.current_page,
        #     total_pages: books.total_pages,
        #     total_count: books.total_count
        #     
        #   }
        # }
      end

      def show
        book = Book.find(params[:id])
        render json: {
          book: book
         }
      end
    end
  end
end
