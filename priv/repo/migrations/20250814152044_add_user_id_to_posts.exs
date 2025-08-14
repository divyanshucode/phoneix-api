defmodule Forum.Repo.Migrations.AddUserIdToPosts do
  use Ecto.Migration

  def change do
    alter table(:posts) do
      # Adding a new column 'user_id' to the 'posts' table
      # This column will reference the 'users' table
      # The 'on_delete: :nothing' option means that if a user is deleted,
      # the posts will not be deleted automatically.
     add :user_id, references(:users, on_delete: :nothing)
    end
  end
end
