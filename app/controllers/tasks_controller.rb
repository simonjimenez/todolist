class TasksController < ApplicationController
  def index
    @tasks = Task.all
  end

  def show
    @task = Task.find(params[:id])
  end

  def new
    @task = Task.new
  end

  def edit
    @task = Task.find(params[:id])
  end

  def update
  @task = Task.find(params[:id])
  if @task.update(task_params)
   redirect_to task_path(@task)
  else
   render :edit
    status :unprocessable_entity
  end

  end

  def create
    @task = Task.new(task_params)
    if @task.save
      respond_to do |format|
        format.turbo_stream
        format.html {redirect_to task_path(@task)}

      end
      redirect_to task_path(@task)
    else
      render :new
      status :unprocessable_entity
    end
  end

  def destroy
    @task = Task.find(params[:id])
    @task.destroy
    redirect_to tasks_path
  end

  private
    def task_params
      params.require(:task).permit(:name, :description, :date)
    end

end
