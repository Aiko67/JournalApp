class TasksController < ApplicationController
  before_action :require_login
  before_action :set_category, only: [ :new, :create ]
  before_action :set_task_and_category, only: [ :edit, :update, :show, :destroy ]

  rescue_from ActiveRecord::RecordNotFound, with: :record_not_found

  def index
    if params[:category_id]
      @category = current_user.categories.find(params[:category_id])
      @tasks_today = @category.tasks.where(due_date: Date.today)
      @tasks_all = @category.tasks
    else
      @tasks_today = current_user.tasks.where(due_date: Date.today)
      @tasks_all = current_user.tasks
      @category = current_user.categories.first
    end
  end

  def new
    @task = @category.tasks.new
    @categories = current_user.categories
  end

  def create
    @task = @category.tasks.new(task_params.merge(user_id: current_user.id))
    @categories = current_user.categories

    if @task.save
      redirect_to user_category_task_path(current_user, @category, @task), notice: "Task created"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @categories = current_user.categories
  end

  def update
    if @task.update(task_params)
      redirect_to user_category_task_path(current_user, @task.category, @task), notice: "Task updated"
    else
      render :edit
    end
  end

  def show; end

  def destroy
    @task.destroy
    redirect_to user_category_path(current_user, @task.category), notice: 'Task was successfully deleted.'
  end

  private

  def set_category
    @category = current_user.categories.find(params[:category_id])
  end

  def set_task_and_category
    @category = current_user.categories.find(params[:category_id])
    @task = @category.tasks.find(params[:id])
  end

  def task_params
    params.require(:task).permit(:title, :details, :due_date, :category_id)
  end

  def record_not_found
    redirect_to user_categories_path(current_user), alert: "Task not found."
  end
end
