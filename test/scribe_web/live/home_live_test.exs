defmodule ScribeWeb.HomeLiveTest do
  use ScribeWeb.ConnCase, async: true

  import Phoenix.LiveViewTest

  test "renders multi-project home placeholder", %{conn: conn} do
    {:ok, _view, html} = live(conn, ~p"/")
    assert html =~ "Multi-project home"
    assert html =~ "Coming soon"
  end
end
