 defmodule Util do
   def mostrar_mensaje_java(mensaje) do
    System.cmd("C:/Program Files/Eclipse Adoptium/jdk-21.0.8.9-hotspot/bin/java.exe",["-cp", ".", "Mensaje", mensaje])
  end

  def ingresar_java(mensaje,:texto) do
# Llama al programa Java para ingresar texto y capturar la entrada
      case System.cmd("C:/Program Files/Eclipse Adoptium/jdk-21.0.8.9-hotspot/bin/java.exe", ["-cp", ".", "Ingresar","input", mensaje]) do
        {output, 0} ->
          IO.puts("Texto ingresado correctamente.")
          IO.puts("Entrada: #{output}")
          String.trim(output) # Retorna la entrada sin espacios extra
        {error, code} ->
          IO.puts("Error al ingresar el texto. Código: #{code}")
          IO.puts("Detalles: #{error}")
          nil
      end
  end

  def mostrar_mensaje (mensaje)do
    mensaje
    |>IO.puts()
  end

  def ingresar(mensaje, :texto) do
     mensaje
      |> IO.gets()
      |> String.trim()
  end

 end
