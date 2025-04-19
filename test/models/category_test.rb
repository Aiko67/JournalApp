require "test_helper"

class CategoryTest < ActiveSupport::TestCase
  setup do
    @user = User.create!(
      email: "test@example.com",
      password: "password"
    )
  end

  test "should not save a category without a name" do
    category = Category.new(user: @user, name: nil)
    assert_not category.save, "Saved the category without a name"
  end

  test "should save a valid category" do
    category = Category.new(user: @user, name: "Work")
    assert category.save, "Failed to save a valid category"
  end
end
