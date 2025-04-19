require "test_helper"

class TasksControllerTest < ActionDispatch::IntegrationTest
  setup do
    @user = User.create!(email: "test@example.com", password: "password")
    @category = Category.create!(name: "Work", user: @user)
    @task = Task.create!(
      title: "Test Task",
      details: "Details of the test task",
      due_date: Date.today,
      category: @category,
      user: @user
    )
  end

  # Helper method to simulate login
  def log_in_as(user)
    post login_path, params: { email: user.email, password: 'password' }
  end

  test "should get tasks index" do
    log_in_as(@user)
    get user_tasks_path(@user)
    assert_response :success
  end

  test "should show task under category" do
    log_in_as(@user)
    get user_category_task_path(@user, @category, @task)
    assert_response :success
  end

  test "should get new task page" do
    log_in_as(@user)
    get new_user_category_task_path(@user, @category)
    assert_response :success
  end

  test "should create a new task" do
    log_in_as(@user)
    assert_difference("Task.count", 1) do
      post user_category_tasks_path(@user, @category), params: {
        task: {
          title: "New Task",
          details: "Something to do",
          due_date: Date.tomorrow,
          category_id: @category.id
        }
      }
    end

    new_task = Task.last
    assert_redirected_to user_category_task_path(@user, @category, new_task)
  end

  test "should get edit task page" do
    log_in_as(@user)
    get edit_user_category_task_path(@user, @category, @task)
    assert_response :success
  end

  test "should update a task" do
    log_in_as(@user)
    patch user_category_task_path(@user, @category, @task), params: {
      task: { title: "Updated Task Title" }
    }

    assert_redirected_to user_category_task_path(@user, @category, @task)
    @task.reload
    assert_equal "Updated Task Title", @task.title
  end

  test "should delete task" do
    log_in_as(@user)
    assert_difference("Task.count", -1) do
      delete user_category_task_path(@user, @category, @task)
    end

    assert_redirected_to user_category_path(@user, @category)
  end
end
