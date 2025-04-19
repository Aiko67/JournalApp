class CategoriesController < ApplicationController
  before_action :require_login
  before_action :set_category, only: [:show, :edit, :update, :destroy]

  rescue_from ActiveRecord::RecordNotFound, with: :record_not_found

  def index
    @categories = current_user.categories
    @tasks_today = current_user.tasks.where(due_date: Date.current).includes(:category)
  end

  def new
    @category = current_user.categories.new
  end

  def create
    @category = current_user.categories.new(category_params)

    if @category.save
      redirect_to user_categories_path(current_user), notice: "Category created"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit; end

  def update
    if @category.update(category_params)
      redirect_to user_category_path(current_user, @category), notice: "Category updated"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def show; end

  def destroy
    @category.destroy
    redirect_to user_categories_path(current_user), notice: 'Category was successfully deleted.'
  end

  private

  def set_category
    @category = current_user.categories.find(params[:id])
  end

  def category_params
    params.require(:category).permit(:name)
  end

  def record_not_found
    redirect_to user_categories_path(current_user), alert: "Category not found."
  end
end
