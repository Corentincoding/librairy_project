module Api
  module V1
    class BooksController < ApplicationController
      skip_before_action :authenticate_user!, only: [ :index, :show ]

      def index
        books = Book.all
        render json: {
          books: books.map do |book|
            book.as_json.merge(
              cover_image: book.cover_image.attached? ? url_for(book.cover_image) : nil
            )
          end
        }
      end

      def show
        book = Book.find(params[:id])
        render json: {
          book: book,
          cover_image: book.cover_image.attached? ? url_for(book.cover_image) : "pas d'image",
          message: "ici image"
        }
      end

      private

      def book_json(book)
        book.as_json(
          only: [ :id, :title, :author, :description, :price, :category, :stock, :available ]
        ).merge(
          price: book.price.to_f
        )
      end
    end
  end
end
