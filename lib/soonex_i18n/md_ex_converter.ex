defmodule SoonexI18n.MDExConverter do
  @moduledoc false

  alias SoonexI18n.Markdown.CodeBlocks

  def convert(body, overrides \\ []) when is_binary(body) do
    mdex =
      :tableau
      |> Application.get_env(:config, [])
      |> get_in([:markdown, :mdex])
      |> List.wrap()

    html = MDEx.to_html!(body, Keyword.merge(mdex, overrides))
    CodeBlocks.transform(html)
  end
end
