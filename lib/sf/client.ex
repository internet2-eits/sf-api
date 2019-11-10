defmodule SF.Client do
  def get_internet2_staffs do
    contacts = GenServer.call(SF.Server, {:internet2_staffs})

    case contacts do
      %{} ->
        %{internet2_staffs: internet2_staffs} = fetch_internet2_staffs()
        Poison.encode!(internet2_staffs)

      contacts ->
        Poison.encode!(contacts.internet2_staffs)
    end
  end

  def fetch_internet2_staffs do
    GenServer.call(SF.Server, {:fetch_internet2_staffs})
  end
end
