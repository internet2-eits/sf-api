defmodule SF.Router do
  use Plug.Router

  plug(CORSPlug,
    origin: [
      "http://localhost:5000",
      "https://services-staging.ops.internet2.edu",
      "https://webdev8.internet2.edu",
      "https://www.internet2.edu",
      "https://webtest.internet2.edu"
    ]
  )

  plug(:match)
  plug(:dispatch)

  get "/sf/list_internet2_staffs" do
    internet2_staffs = SF.Client.get_internet2_staffs()

    conn
    |> put_resp_content_type("application/json")
    |> send_resp(200, internet2_staffs)
  end

  get "/sf/fetch_internet2_staffs" do
    SF.Client.fetch_internet2_staffs()
    internet2_staffs = SF.Client.get_internet2_staffs()

    conn
    |> put_resp_content_type("application/json")
    |> send_resp(200, internet2_staffs)
  end

  match _ do
    send_resp(conn, 404, "oops")
  end
end
