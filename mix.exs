defmodule Webern.Mixfile do
  use Mix.Project

  @github_url "https://github.com/mikowitz/webern"

  def project do
    [
      app: :webern,
      name: "Webern",
      description: "Twelve-tone rows in Elixir",
      version: "0.2.0",
      elixir: "~> 1.20",
      package: [
        maintainers: ["Michael Berkowitz"],
        licenses: ["MIT"],
        links: %{"GitHub" => @github_url}
      ],
      source_url: @github_url,
      homepage_url: @github_url,
      docs: [
        extras: ["README.md"],
        main: "readme"
      ],
      build_embedded: Mix.env() == :prod,
      start_permanent: Mix.env() == :prod,
      deps: deps()
    ]
  end

  # Configuration for the OTP application
  #
  # Type "mix help compile.app" for more information
  def application do
    # Specify extra applications you'll use from Erlang/Elixir
    [extra_applications: [:logger]]
  end

  def cli do
    [preferred_envs: ["test.watch": :test]]
  end

  # Dependencies can be Hex packages:
  #
  #   {:my_dep, "~> 0.3.0"}
  #
  # Or git/path repositories:
  #
  #   {:my_dep, git: "https://github.com/elixir-lang/my_dep.git", tag: "0.1.0"}
  #
  # Type "mix help deps" for more examples and options
  defp deps do
    [
      {:credo, "~> 1.7"},
      {:ex_doc, "~> 0.40.3"},
      {:inch_ex, "~> 0.5.6", only: :docs},
      {:mix_test_watch, "~> 1.4", only: :test, runtime: false}
    ]
  end
end
