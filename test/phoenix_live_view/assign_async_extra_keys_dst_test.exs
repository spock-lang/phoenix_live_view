defmodule Phoenix.LiveView.AssignAsyncExtraKeysDstTest do
  use ExUnit.Case, async: true
  alias Phoenix.LiveView.{Socket, Async, AsyncResult}

  test "handle_async/6 updates only the requested keys and does not crash on extra map keys" do
    ref = make_ref()
    socket = %Socket{
      assigns: %{__changed__: %{}, user: AsyncResult.loading([:user])},
      private: %{live_async: %{[:user] => {ref, self(), :assign}}}
    }

    updated = Async.handle_async(socket, nil, :assign, [:user], ref, {:ok, {:ok, %{user: "Alice", extra: :ignored}}})

    assert updated.assigns.user.ok?
    assert updated.assigns.user.result == "Alice"
    refute Map.has_key?(updated.assigns, :extra)
  end
end
