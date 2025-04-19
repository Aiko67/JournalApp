require "test_helper"

class CategoriesControllerTest < ActionDispatch::IntegrationTest
  setup do
    @user = User.create!(
      email: "test@example.com",
      password: "password"
    )

    post login_path, params: { email: @user.email, password: "password" }

    @category = @user.categories.create!(name: "Test Category")
  end

  test "should get index" do
    get user_categories_path(@user)
    assert_response :success
  end

  test "should get new" do
    get new_user_category_path(@user)
    assert_response :success
  end

  test "should create category" do
    assert_difference("Category.count", 1) do
      post user_categories_path(@user), params: { category: { name: "New Category" } }
    end
    assert_redirected_to user_categories_path(@user)
  end

  test "should show category" do
    get user_category_path(@user, @category)
    assert_response :success
  end

  test "should get edit" do
    get edit_user_category_path(@user, @category)
    assert_response :success
  end

  test "should update category" do
    patch user_category_path(@user, @category), params: { category: { name: "Updated Category" } }
    assert_redirected_to user_category_path(@user, @category)
    @category.reload
    assert_equal "Updated Category", @category.name
  end

  test "should delete a category" do
    assert_difference("Category.count", -1) do
      delete user_category_path(@user, @category)
    end
    assert_redirected_to user_categories_path(@user)
  end
end
