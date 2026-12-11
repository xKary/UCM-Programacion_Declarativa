defmodule ContadorServer do
  use GenServer

  def init(max) when max >= 0 do
    {:ok, {0, max}}
  end
  def init(max) do
    {:stop, :bad_max}
  end

  def handle_cast(:incrementar, {n, max}) when n < max do
    {:noreply, {n + 1, max}}
  end

  def handle_cast(:incrementar, {n, max}) do
    {:noreply, {n, max}}
  end

  def handle_cast(:decrementar, {n, max}) when n > 0 do
    {:noreply, {n - 1, max}}
  end

  def handle_cast(:decrementar, {n, max}) do
    {:noreply, {n, max}}
  end

  def handle_call(:obtener, _from, {n, max}) do
    {:reply, n, {n, max}}
  end

end
# > {:ok, c} = GenServer.start_link(ContadorServer, false)
# > GenServer.call(c, :obtener)
# > GenServer.cast(c, :incrementar)
# > GenServer.cast(c, :decrementar)
