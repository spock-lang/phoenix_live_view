defmodule Phoenix.LiveView.AsyncCancelMultiKeyDstTest do
  use ExUnit.Case, async: true
  alias Phoenix.LiveView.{Socket, Async, AsyncResult}

  test "cancel_async/3 preserves each sibling key previous result when cancelling multi-key assign_async" do
    socket = %Socket{
      assigns: %{
        __changed__: %{},
        user: %AsyncResult{ok?: true, result: "Alice", loading: [:user, :org]},
        org: %AsyncResult{ok?: true, result: "Acme", loading: [:user, :org]}
      },
      private: %{live_async: %{}}
    }

    updated = Async.cancel_async(socket, socket.assigns.user, :cancel)

    assert updated.assigns.user.result == "Alice"
    assert updated.assigns.user.failed == {:exit, :cancel}
    assert updated.assigns.org.result == "Acme"
    assert updated.assigns.org.failed == {:exit, :cancel}
  end
end
