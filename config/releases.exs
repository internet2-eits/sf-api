import Config

config :sf,
  endpoint: System.fetch_env!("SALESFORCE_ENDPOINT"),
  username: System.fetch_env!("SALESFORCE_USERNAME"),
  password: System.fetch_env!("SALESFORCE_PASSWORD"),
  security_token: System.fetch_env!("SALESFORCE_SECURITY_TOKEN"),
  client_id: System.fetch_env!("SALESFORCE_CLIENT_ID"),
  client_secret: System.fetch_env!("SALESFORCE_CLIENT_SECRET")
