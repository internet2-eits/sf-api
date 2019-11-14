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

  def init_client do
    {:ok, %{instance_url: instance_url} = oauth_response} =
      ExForce.OAuth.get_token(
        System.get_env("SALESFORCE_ENDPOINT"),
        grant_type: "password",
        client_id: System.get_env("SALESFORCE_CLIENT_ID"),
        client_secret: System.get_env("SALESFORCE_CLIENT_SECRET"),
        username: System.get_env("SALESFORCE_USERNAME"),
        password:
          System.get_env("SALESFORCE_PASSWORD") <> System.get_env("SALESFORCE_SECURITY_TOKEN")
      )

    {:ok, version_maps} = ExForce.versions(instance_url)
    latest_version = version_maps |> Enum.map(&Map.fetch!(&1, "version")) |> List.last()

    ExForce.build_client(oauth_response, api_version: latest_version)
  end

  def confirm_client() do
    if Process.whereis(__MODULE__) == nil do
      start_link()
    end
  end
end
