defmodule ContadorServer do
  use GenServer

  def init(_) do
    {:ok, 0}
  end

  def handle_cast(:incrementar, n) do
    {:noreply, n + 1}
  end


  def handle_cast(:decrementar, n) do
    {:noreply, n - 1}
  end

  def handle_call(:obtener, _from, n) do
    {:reply, n, n}
  end

end
# > {:ok, c} = GenServer.start_link(ContadorServer, false)
# > GenServer.call(c, :obtener)
# > GenServer.cast(c, :incrementar)
# > GenServer.cast(c, :decrementar)
