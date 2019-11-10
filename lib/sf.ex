defmodule SF do
  def start_link do
    Agent.start_link(fn -> %{client: init_client()} end, name: __MODULE__)
  end

  def get_client() do
    confirm_client()

    Agent.get(__MODULE__, fn session -> session.client end)
    |> check_services()
  end

  def update_client(client) do
    confirm_client()

    case Agent.update(__MODULE__, fn session -> %{session | client: client} end) do
      :ok -> nil
      _ -> start_link()
    end

    Agent.get(__MODULE__, fn session -> session.client end)
  end

  defp check_services(%{services: %{query: _query}} = client), do: client
  defp check_services(_), do: init_client() |> update_client()

  defp init_client do
    Forcex.Client.login() |> Forcex.Client.locate_services()
  end

  def confirm_client() do
    if Process.whereis(__MODULE__) == nil do
      start_link()
    end
  end
end
