defmodule SF.Router do
  use Plug.Router

  plug(:match)
  plug(:dispatch)

  get "/get_internet2_staffs" do
    internet2_staffs = SF.Client.get_internet2_staffs()
    send_resp(conn, 200, internet2_staffs)
  end

  match _ do
    send_resp(conn, 404, "oops")
  end
end
