defmodule Phoenix.LiveView.LiveStreamCountDstTest do
  use ExUnit.Case, async: true
  alias Phoenix.LiveView.LiveStream

  test "Enum.count/1 matches length(Enum.to_list/1) when duplicate DOM IDs are inserted" do
    stream =
      LiveStream.new(:items, "r1", [%{id: 1, v: :a}, %{id: 1, v: :b}, %{id: 2, v: :c}], [])
      |> LiveStream.mark_consumable()

    assert Enum.count(stream) == length(Enum.to_list(stream))
    assert Enum.count(stream) == 2
  end
end
