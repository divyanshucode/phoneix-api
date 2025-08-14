defmodule ForumWeb.UserJSON do
  alias Forum.Accounts.User
  # alias Forum.Posts.Post
  alias ForumWeb.PostJSON

  @doc """
  Renders a list of users.
  """
  def index(%{users: users}) do
    %{data: for(user <- users, do: data(user))}
  end

  @doc """
  Renders a single user.
  """
  def show(%{user: user}) do
    %{data: data(user)}
  end


  # deals with displaying the data
  defp data(%User{} = user) do
    %{
      id: user.id,
      name: user.name,
      email: user.email,
      # posts: for(post <- user.posts, do: PostJSON.data(post))

      posts: Enum.map(user.posts, &PostJSON.data/1)
      # what it does is it takes each post in user.posts and applies PostJSON.data to it
    }
  end

  #this is same present in post_json.ex we just make it public by removing defp to def

  # defp post_data(%Post{} = post) do
  #   %{
  #     id: post.id,
  #     title: post.title,
  #     body: post.body,
  #     user_id: post.user_id
  #   }
  # end
end
