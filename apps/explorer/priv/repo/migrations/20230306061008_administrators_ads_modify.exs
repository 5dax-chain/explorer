defmodule Explorer.Repo.Migrations.AdministratorsAdsModify do
  use Ecto.Migration

  def change do
    alter table(:administrators_ads) do
      modify(:link, :string, null: true)
      modify(:url_ads, :string, null: true)
      modify(:content_ads, :string, null: true)
    end
  end
end
