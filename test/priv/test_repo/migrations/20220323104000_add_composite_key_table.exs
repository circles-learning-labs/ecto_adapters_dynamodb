defmodule Ecto.Adapters.DynamoDB.TestRepo.Migrations.AddCompositeKeyTable do
  @moduledoc """
  Used when testing migrations.

  Create a table with a composite (hash and range) primary key. The first primary key
  declared is the hash key, the second is the range key.
  """
  use Ecto.Migration

  def up do
    create table(:composite,
             primary_key: false,
             options: [billing_mode: :pay_per_request]
           ) do
      add(:id, :string, primary_key: true)
      add(:page_num, :bigint, primary_key: true)

      timestamps()
    end
  end

  def down do
    drop_if_exists(table(:composite))
  end
end
