defmodule Explorer.Repo.Account.Migrations.AccountPublicTagsRequestsUpdate do
  use Ecto.Migration

  def change do
    alter table(:account_public_tags_requests) do
      add(:status, :integer, default: 0)
    end
  end
end
