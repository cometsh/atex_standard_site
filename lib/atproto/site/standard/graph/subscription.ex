defmodule Site.Standard.Graph.Subscription do
  @moduledoc false
  use Atex.Lexicon

  deflexicon(%{
    id: "site.standard.graph.subscription",
    defs: %{
      main: %{
        type: "record",
        record: %{
          type: "object",
          required: ["publication"],
          properties: %{
            publication: %{
              type: "string",
              format: "at-uri",
              description:
                "AT-URI reference to the publication record being subscribed to (ex: at://did:plc:abc123/site.standard.publication/xyz789)."
            }
          }
        },
        description: "Record declaring a subscription to a publication",
        key: "tid"
      }
    },
    lexicon: 1
  })
end