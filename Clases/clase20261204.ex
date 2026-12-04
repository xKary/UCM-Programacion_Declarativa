defmodule TicketServer do
    def loop(10) do
      :sold_out
    end
    def ticket_server(n) do
      receive do
        {from, :get_ticket} ->
            send(from, {self(),n})
            ticket_server(n + 1)
        _ -> ticket_server(n)
      end
    end

    def loop(n) do
      receive do
        {from, :get_ticket} ->
            send(from, {__MODULE__,n})
            loop(n + 1)
        _ -> loop(n)
      end

    end

    def start() do
      pid = spawn(__MODULE__, :loop, [1])
      Process.register(pid, __MODULE__)
    end

    def get_ticket() do
      call(__MODULE__, :get_ticket)
    end

    defp call(pid_servidor, message) do
      send(pid_servidor, {self(), message})
      receive do
        {^pid_servidor, result} -> result
      end
    end
end
defmodule Concurrencia do

    def saludar(nombre) do
      Process.sleep(:rand.uniform(5000))
      pid = self() # PiD del proceso que se está ejecutando
      IO.puts("Hola! Me llamo #{nombre} y mi PiD es #{inspect(pid)}")
    end

    def recepcionista() do
      IO.puts("Soy el recepcionista")
      receive do
        0 -> IO.puts("He recibido un 0")
        1 -> IO.puts("He recibido un 1")
        {:ok, n} -> IO.puts("He recibido una tupla con #{n}")
        after 2000 -> IO.puts("No me ha llegado ningun mensaje")
      end
    end

    def suma_dos() do
      x = receive do
        :a -> 0
        :b -> 1
      end

      y = receive do
        :c -> 10
        :d -> 20
      end

      IO.puts("He terminado. La suma es #{x + y}")
    end

    def area_server() do
      receive do
        {from, {:circulo, r}} ->
            area = :math.pi() * r * r
            send(from, {self(), area})
            area_server()
        {from, {:rectangulo, l, a}} ->
            area = l * a
            send(from, {self(), area})
            area_server()
        :salir -> IO.puts("Adiós!")
        x -> IO.puts("He recibido un mensaje desconocido #{x}")
      end
    end
end

#for i <- 1..10 do
 #   spawn(Concurrencia, :saludar, ["Proceso #{i}"])
#end
