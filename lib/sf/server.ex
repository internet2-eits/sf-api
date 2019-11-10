defmodule SF.Server do
  use GenServer

  def start_link(opts) do
    GenServer.start_link(SF.Server, :ok, opts)
  end

  @impl true
  def init(:ok) do
    {:ok, %{}}
  end

  @impl true
  def handle_call({:fetch_internet2_staffs}, _from, contacts) do
    client = SF.get_client()
    internet2_staffs = SF.Contact.internet2_staffs(client)

    {:reply, %{internet2_staffs: internet2_staffs},
     Map.put(contacts, :internet2_staffs, internet2_staffs)}
  end

  @impl true
  def handle_call({:internet2_staffs}, _from, contacts) do
    {:reply, contacts, contacts}
  end
end
