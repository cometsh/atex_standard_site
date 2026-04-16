defmodule Site.Standard.Theme.Color do
  @moduledoc false
  use Atex.Lexicon

  deflexicon(%{
    id: "site.standard.theme.color",
    defs: %{
      rgb: %{
        type: "object",
        required: ["r", "g", "b"],
        properties: %{
          b: %{maximum: 255, type: "integer", minimum: 0},
          r: %{maximum: 255, type: "integer", minimum: 0},
          g: %{maximum: 255, type: "integer", minimum: 0}
        }
      },
      rgba: %{
        type: "object",
        required: ["r", "g", "b", "a"],
        properties: %{
          a: %{maximum: 100, type: "integer", minimum: 0},
          b: %{maximum: 255, type: "integer", minimum: 0},
          r: %{maximum: 255, type: "integer", minimum: 0},
          g: %{maximum: 255, type: "integer", minimum: 0}
        }
      }
    },
    lexicon: 1
  })
end