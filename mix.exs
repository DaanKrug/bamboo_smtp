defmodule BambooSmtp.Mixfile do
  use Mix.Project

  @project_url "https://github.com/DaanKrug/bamboo_smtp"
  @version "5.0.0"

  def project do
    [
      app: :krug_bamboo_smtp,
      version: @version,
      elixir: "~> 1.20",
      source_url: @project_url,
      homepage_url: @project_url,
      name: "Krug Bamboo SMTP Adapter",
      description: "Kug Version of A Bamboo adapter for SMTP",
      build_embedded: Mix.env() == :prod,
      start_permanent: Mix.env() == :prod,
      test_coverage: [tool: ExCoveralls],
      aliases: aliases(),
      package: package(),
      deps: deps(),
      docs: docs()
    ]
  end

  def application do
    [applications: [:gen_smtp, :logger, :bamboo]]
  end

  defp deps do
    [
      # core
      {:bamboo, "~> 2.2.0"},
      {:gen_smtp, "~> 1.3.0"},
      {:poison, "~> 6.0"},
      {:httpoison, "~> 3.0"},
      {:plug, "~> 1.18"},

      # dev / test
      {:credo, "~> 1.7.19", only: [:dev, :test]},
      {:excoveralls, "~> 0.18.5", only: :test},

      # doc
      {:ex_doc, "~> 0.24.0", only: :docs},
      {:inch_ex, "~> 2.0.0", only: :docs}
    ]
  end

  defp package do
    [
      maintainers: ["Daniel Augusto Krug"],
      licenses: ["MIT"],
      links: %{
        "Changelog" => "#{@project_url}/blob/main/CHANGELOG.md",
        "GitHub" => @project_url
      }
    ]
  end

  defp docs do
    [
      main: "readme",
      source_ref: "v#{@version}",
      extras: ["README.md", "CHANGELOG.md": [title: "Changelog"]]
    ]
  end

  defp aliases do
    [c: "compile", d: "docs"]
  end
end
