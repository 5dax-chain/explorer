defmodule Explorer.Repo.Account.Migrations.AdministratorsAdsContentAdsModify do
  use Ecto.Migration

  def change do
    alter table(:administrators_ads) do
      modify(:content_ads, :text, null: true)
    end
  end
end
