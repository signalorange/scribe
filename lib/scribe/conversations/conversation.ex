defmodule Scribe.Conversations.Conversation do
  @moduledoc """
  An agent chat session scoped to a feature.

  `harness` identifies the agent runtime implementation
  (`claude_code_acp`, `cursor`, `aider`, ...). `model` records the
  exact model id served by that harness for cost and reproducibility.
  """

  use Ecto.Schema
  import Ecto.Changeset

  schema "conversations" do
    field :title, :string
    field :harness, :string
    field :model, :string
    field :started_at, :utc_datetime_usec
    field :ended_at, :utc_datetime_usec
    field :total_input_tokens, :integer, default: 0
    field :total_output_tokens, :integer, default: 0
    belongs_to :feature, Scribe.Workspaces.Feature
    has_many :messages, Scribe.Conversations.Message

    timestamps(type: :utc_datetime_usec)
  end

  def changeset(conversation, attrs) do
    conversation
    |> cast(attrs, [
      :title,
      :harness,
      :model,
      :started_at,
      :ended_at,
      :total_input_tokens,
      :total_output_tokens,
      :feature_id
    ])
    |> validate_required([:harness, :model, :feature_id])
  end
end
