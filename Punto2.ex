defmodule Punto2 do
  def main() do
    "Ingrese la palabra: "
    |>Util.ingresar_java(:texto)
    |>generar_mensaje()
    |>Util.mostrar_mensaje_java
  end

  defp generar_mensaje(mensaje)do
    "La longitud de la palabra es: #{String.length(mensaje)}"
  end
end
Punto2.main()
