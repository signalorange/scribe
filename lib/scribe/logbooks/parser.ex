defmodule Scribe.Logbooks.Parser do
  @moduledoc """
  Parses LOGBOOK markdown files into structured data.

  Splits YAML frontmatter (status, branch) from the body, then uses
  Earmark to produce AST for downstream rendering. Returns errors as
  values; raises only on filesystem I/O failures at boundaries.
  """

  use TypedStruct

  typedstruct module: Frontmatter do
    field :status, String.t()
    field :branch, String.t()
  end

  typedstruct module: ParsedFeature do
    field :frontmatter, Scribe.Logbooks.Parser.Frontmatter.t()
    field :title, String.t()
    field :intent, String.t() | nil
    field :body_ast, list()
    field :raw, String.t()
  end

  @spec parse_feature(String.t()) :: {:ok, ParsedFeature.t()} | {:error, term()}
  def parse_feature(_markdown), do: {:error, :not_implemented}
end
