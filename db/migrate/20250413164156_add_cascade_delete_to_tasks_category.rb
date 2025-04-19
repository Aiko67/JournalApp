class AddCascadeDeleteToTasksCategory < ActiveRecord::Migration[8.0]
  def change
    remove_foreign_key :tasks, :categories
    add_foreign_key :tasks, :categories, on_delete: :cascade
  end
end
