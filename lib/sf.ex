defmodule SF do
  def start_link do
    Agent.start_link(fn -> %{} end, name: __MODULE__)
    Agent.update(__MODULE__, fn session -> Map.put(session, :client, init_client()) end)
  end

  def init_client do
    Forcex.Client.login() |> Forcex.Client.locate_services()
  end

  def get_client() do
    Agent.get(__MODULE__, fn session -> session.client end)
    |> check_services()
  end

  def update_client(client) do
    case Agent.update(__MODULE__, fn session -> %{session | client: client} end) do
      :ok -> nil
      _ -> start_link()
    end

    Agent.get(__MODULE__, fn session -> session.client end)
  end

  defp check_services(%{services: %{query: _query}} = client), do: client
  defp check_services(_), do: init_client() |> update_client()
end
