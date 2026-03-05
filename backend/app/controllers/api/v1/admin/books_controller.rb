module Api
  module V1
    module Admin
      class BooksController < ApplicationController

        def index
        render json: Book.all
        end


        def show
          book = Book.find(params[:id])
          render json: {
            book: book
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
          book.destroy
          render json: {
            message: "Book deleted successfully"
          }, status: :ok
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
