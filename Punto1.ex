defmodule Punto1 do
  def main do
    "Ingresar el mensaje: "
    |>Util.ingresar_java(:texto)
    |>generar_mensaje()
    |>Util.mostrar_mensaje_java()
  end


  defp generar_mensaje(mensaje)do
    "El mensaje en mayuscula es #{String.upcase(mensaje)}"
  end

end
Punto1.main()
