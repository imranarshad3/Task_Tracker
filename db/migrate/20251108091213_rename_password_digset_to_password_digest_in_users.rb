class RenamePasswordDigsetToPasswordDigestInUsers < ActiveRecord::Migration[8.0]
  def change
    rename_column :users, :password_digset, :password_digest
  end
end
