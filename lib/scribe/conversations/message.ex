defmodule Scribe.Conversations.Message do
  @moduledoc """
  A single message within a conversation.

  `role` is one of `user`, `assistant`, `tool`, `system`. `content`
  stores the rendered text body; richer payloads (tool calls, tool
  results) go in `metadata` as a map.
  """

  use Ecto.Schema
  import Ecto.Changeset

  @roles ~w(user assistant tool system)

  schema "messages" do
    field :role, :string
    field :content, :string
    field :input_tokens, :integer
    field :output_tokens, :integer
    field :metadata, :map, default: %{}
    belongs_to :conversation, Scribe.Conversations.Conversation

    timestamps(type: :utc_datetime_usec)
  end

  def changeset(message, attrs) do
    message
    |> cast(attrs, [:role, :content, :input_tokens, :output_tokens, :metadata, :conversation_id])
    |> validate_required([:role, :content, :conversation_id])
    |> validate_inclusion(:role, @roles)
  end
end
