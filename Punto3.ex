defmodule Punto3 do
  def main() do
    ingresar_datos_empleado(:texto)
    |> calcular_salario_neto()
    |>generar_mensaje()
    |>Util.mostrar_mensaje_java()
  end


  defp calcular_salario_neto({nombre, horas_trabajadas, valor_por_hora}) do
    salario_base = horas_trabajadas * valor_por_hora
    horas_extra = max(horas_trabajadas - 160, 0)
    pago_extra = horas_extra * valor_por_hora * 0.25
    {nombre, salario_base + pago_extra}
  end

  defp generar_mensaje({nombre, salario_neto}) do
    salario_str = :erlang.float_to_binary(salario_neto, decimals: 2)
    "El salario neto de #{nombre} es: #{salario_str}"
  end

  defp ingresar_datos_empleado(:texto) do
    # Llama al programa Java para ingresar texto y capturar la entrada
    case System.cmd("java", ["-cp", ".", "Ingresar_empleado", "input"]) do
      {output, 0} ->
        [nombre, horas_str, valor_str] = String.split(String.trim(output), ",")
        horas_trabajadas = String.to_integer(horas_str)
        valor_por_hora = String.to_float(valor_str)
        {nombre, horas_trabajadas, valor_por_hora}

      {error, code} ->
        IO.puts("Error al ingresar el texto. Código: #{code}")
        IO.puts("Detalles: #{error}")
        nil
    end
  end

end
Punto3.main()
