class AddGithubUrlToProjects < ActiveRecord::Migration[8.0]
  def change
    add_column :projects, :github_url, :string
  end
end
