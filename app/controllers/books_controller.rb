class BooksController < ApplicationController
  before_action :set_book, only: [:show, :edit, :update, :destroy]

  # トップページ
  def top
  end

  # 一覧画面（新規投稿フォームも含む）
  def index
    @books = Book.all.order(:id)  # ID順で表示
    @book = Book.new  # 新規投稿用
  end

  # 詳細画面
  def show
  end

  # 新規作成処理
  def create
    @book = Book.new(book_params)
    
    if @book.save
      flash[:notice] = "Book was successfully created."
      redirect_to book_path(@book)
    else
      @books = Book.all.order(:id)
      render :index  # エラー時は一覧画面に戻る
    end
  end

  # 編集画面
  def edit
  end

  # 更新処理
  def update
    if @book.update(book_params)
      flash[:notice] = "Book was successfully updated."
      redirect_to book_path(@book)
    else
      render :edit  # エラー時は編集画面に戻る
    end
  end

  # 削除処理
  def destroy
    @book.destroy
    flash[:notice] = "Book was successfully destroyed."
    redirect_to books_path
  end

  private

  def set_book
    @book = Book.find(params[:id])
  end

  def book_params
    params.require(:book).permit(:title, :body)
  end
end