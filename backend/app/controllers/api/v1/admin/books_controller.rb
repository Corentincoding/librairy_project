module Api
  module V1
    module Admin
      class BooksController < ApplicationController
        include Rails.application.routes.url_helpers

        def index
          books = Book.all
          render json: {
            books: books.map { |book| book.as_json(only: [:id, :title, :author, :description, :price, :stock, :category, :available]) }
          }
          puts books
        end

        def show
          book = Book.find(params[:id])
          puts book.cover_image
          render json: {
            book: book,
            cover_image: book.cover_image.attached? ? url_for(book.cover_image) : "pas d'image",
          }
        end

        def create
          book = Book.new(book_params)
          if book.save
            render json: {
              book: book,
              message: "Book created successfully"
            }, status: :created
          else
            render json: {
              errors: book.errors.full_messages
            }, status: :unprocessable_entity
          end
        end

        def update
          book = Book.find(params[:id])
          if book.update(book_params)
            render json: {
              book: book,
              message: "Book updated successfully"
            }, status: :ok
          else
            render json: {
              errors: book.errors.full_messages
            }, status: :unprocessable_entity
          end
        end

        def destroy
          book = Book.find(params[:id])
          if book.destroy
          render json: {
            message: "Book deleted successfully"
          }, status: :ok
          else
            render json: {
              errors: book.errors.full_messages
            }, status: :unprocessable_entity
          end
        end

        private

        def book_params
          params.require(:book).permit(
            :title,
            :author,
            :description,
            :price,
            :stock,
            :category,
            :available,
            :cover_image
          )
        end
      end
    end
  end
end
