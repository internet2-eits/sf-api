defmodule SF.Client do
  def get_internet2_staffs do
    GenServer.call(SF.Server, {:internet2_staffs})
  end

  def fetch_internet2_staffs do
    GenServer.call(SF.Server, {:fetch_internet2_staffs})
  end
end
