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
      System.get_env("SALESFORCE_ENDPOINT"),
      grant_type: "password",
      client_id: System.get_env("SALESFORCE_CLIENT_ID"),
      client_secret: System.get_env("SALESFORCE_CLIENT_SECRET"),
      username: System.get_env("SALESFORCE_USERNAME"),
      password:
        System.get_env("SALESFORCE_PASSWORD") <> System.get_env("SALESFORCE_SECURITY_TOKEN")
    )
  end
end
