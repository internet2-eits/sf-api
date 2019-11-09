defmodule SFTest do
  use ExUnit.Case
  doctest SF

  test "greets the world" do
    assert SF.hello() == :world
  end
end
