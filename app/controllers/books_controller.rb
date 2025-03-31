class BooksController < ApplicationController
 # before_action :set_book, only: %i[ show edit update destroy ]
  # GET /books or /books.json
  def index
    @books = Book.all
  end

  # GET /books/1 or /books/1.json
  def show
    @book = Book.find(params[:id])
  end

  # GET /books/new
  def new
    @book = Book.new
  end

  # GET /books/1/edit
  def edit
    @book = Book.find(params[:id])
  end


  # POST /books or /books.json
  def create
    @book = Book.new(params.require(:book).permit(:title, :description))
    if @book.save
      flash[:notice] = "New book was created successfully."
      redirect_to books_path(@books)
    else
      flash[:notice] = "Title shoud be minimum 6 characters"
      render 'new'
    end
  end

  #update
  def update 
  @book = Book.find(params[:id])
   if @book.update(params.require(:book).permit(:title, :description))
    flash[:notice] = "Book Updated successfully"
    redirect_to books_path
    else
    render 'edit'
    end
  end

  #Destroy
  def destroy
    @book = Book.find(params[:id])
    @book.destroy
    redirect_to books_path
    flash[:notice] = "Book Destroyed successfully"
  end

end 


