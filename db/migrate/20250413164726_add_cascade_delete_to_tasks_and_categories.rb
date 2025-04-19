class AddCascadeDeleteToTasksAndCategories < ActiveRecord::Migration[6.0]
  def change
    # Adding cascading delete to categories -> users
    remove_foreign_key :categories, :users
    add_foreign_key :categories, :users, on_delete: :cascade

    # Adding cascading delete to tasks -> categories
    remove_foreign_key :tasks, :categories
    add_foreign_key :tasks, :categories, on_delete: :cascade
  end
end
