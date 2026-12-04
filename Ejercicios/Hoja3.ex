defmodule Hoja3 do
    def computar_elemento(f, x, destino) do
      resultado = f.(x)
      send(destino, resultado)
    end
    def parallel_map(xs, f) do
        pids = for x <- xs do
          spawn(Hoja3, :computar_elemento, [f, x, self()])
        end
    end
end
