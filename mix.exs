defmodule AtexStandardSite.MixProject do
  use Mix.Project

  @version "0.1.0"
  @github "https://github.com/cometsh/atex_standard_site"
  @tangled "https://tangled.sh/@comet.sh/atex_standard_site"

  def project do
    [
      app: :atex_standard_site,
      version: @version,
      elixir: "~> 1.18",
      start_permanent: Mix.env() == :prod,
      name: "atex_standard_site",
      description: "Pre-packaged Standard.site AT Protocol lexicons.",
      deps: deps(),
      package: package()
    ]
  end

  def application, do: []

  defp package do
    [
      licenses: ["MIT"],
      links: %{"GitHub" => @github, "Tangled" => @tangled}
    ]
  end

  defp deps do
    [
      {:atex, "~> 0.9"},
      {:ex_doc, "~> 0.39", only: :dev, runtime: false, warn_if_outdated: true}
    ]
  end
end
