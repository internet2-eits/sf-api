defmodule SF.Application do
  # See https://hexdocs.pm/elixir/Application.html
  # for more information on OTP Applications
  @moduledoc false

  use Application

  def start(_type, _args) do
    children = [
      {SF.Server, name: SF.Server},
      {Plug.Cowboy, scheme: :http, plug: SF.Router, options: [port: 4001]}
      # Starts a worker by calling: SF.Worker.start_link(arg)
      # {SF.Worker, arg}
    ]

    # See https://hexdocs.pm/elixir/Supervisor.html
    # for other strategies and supported options
    opts = [strategy: :one_for_one, name: SF.Supervisor]
    Supervisor.start_link(children, opts)
  end
end
