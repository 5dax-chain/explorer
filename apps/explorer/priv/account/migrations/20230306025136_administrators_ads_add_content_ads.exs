defmodule Explorer.Repo.Account.Migrations.AdministratorsAdsAddContentAds do
  use Ecto.Migration

  def change do
    alter table(:administrators_ads) do
      add(:content_ads, :string)
    end
  end
end
