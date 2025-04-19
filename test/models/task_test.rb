require "test_helper"

class TaskTest < ActiveSupport::TestCase
  setup do
    @user = User.create!(email: "test@example.com", password: "password")
    @category = Category.create!(name: "Test Category", user: @user)
  end

  test "should not save a task without a title" do
    task = Task.new(title: nil, details: "Details of Task", due_date: Date.today, category_id: @category.id)
    assert_not task.save
  end

  test "should not save a task without details" do
    task = Task.new(title: "Task", details: nil, due_date: Date.today, category_id: @category.id)
    assert_not task.save
  end

  test "should not save a task without a due date" do
    task = Task.new(title: "Task", details: "Details of Task", due_date: nil, category_id: @category.id)
    assert_not task.save
  end
end
