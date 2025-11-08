class TasksController < ApplicationController
  before_action :require_login

  before_action :set_task, only: [ :edit, :update, :show, :destroy ]

  def index
    @tasks = current_user.tasks.order(due_date: :asc)
  end

  def new
    @task = current_user.tasks.new
  end

  def create
    @task = current_user.tasks.new(task_params)

    if @task.save
      redirect_to tasks_path, notice: "Task Created!"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def show
  end

  def edit
  end

  def update
    @task.update(task_params)
    if @task.update
      redirect_to task_path(@task), notice: "Task Updated!"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def destroy
    @task.destroy
    redirect_to tasks_path, notice: "Task Deleted!"
  end

  private

  def set_task
    @task = current_user.tasks.find(params[:id])
  end

  def task_params
    params.require(:task).permit(:title, :description, :due_date, :completed)
  end
end
