defmodule SF do
  @sf_api_version "47.0"

  def get_client() do
    init_client()
  end

  def init_client do
    {:ok, oauth_response} = get_oauth_response()
    ExForce.build_client(oauth_response, api_version: @sf_api_version)
  end

  defp get_oauth_response do
    ExForce.OAuth.get_token(
      Application.fetch_env!(:sf, :endpoint),
      grant_type: "password",
      client_id: Application.fetch_env!(:sf, :client_id),
      client_secret: Application.fetch_env!(:sf, :client_secret),
      username: Application.fetch_env!(:sf, :username),
      password:
        Application.fetch_env!(:sf, :password) <>
          Application.fetch_env!(:sf, :security_token)
    )
  end
end
