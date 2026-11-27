
`default_nettype none

module tt_um_example (
    input wire [7:0] ui_in,  // Pines de entrada dedicados
    output wire [7:0] uo_out, // Pines de salida dedicados
    input wire [7:0] uio_in, // Pines bidireccionales (Entrada)
    output wire [7:0] uio_out, // Pines bidireccionales (Salida)
    output wire [7:0] uio_oe, // Pines bidireccionales (Habilitador de salida)
    input wire   ena
    input wire   clk,   // Señal de reloj del sistema
    input wire   rst_n  // Reinicio global (Activo en bajo)
);
    // Pines bidireccionales no utilizados en esta práctica; se configuran como entradas flotantes
    assign uio_out = 8'b00000000;
    assign uio_oe = 8'b00000000;
 
    // Asignación de nombres lógicos a los pines físicos de entrada de Tiny Tapeout
    wire [3:0] dato_entrada = ui_in[3:0]; // Usamos los primeros 4 pines de entrada para el dato
    wire   enable_sum = ui_in[4]; // El pin 4 activa la operación de suma
 
    // Registro interno del acumulador médico
    reg [3:0] acumulador;
    // Lógica secuencial del microchip
    always @(posedge clk) begin
        if (!rst_n) begin
            // Reinicio síncrono: Limpia el acumulador a cero
            acumulador <= 4'b0000;
        end else if (enable_sum) begin
            // Si el habilitador está activo, suma el nuevo dato al acumulador
            acumulador <= acumulador + dato_entrada;
        end
        // Si enable_sum es 0, el acumulador mantiene su valor actual de manera implícita
    end
 
    // Mapeo del registro acumulador a los primeros 4 pines de salida físicos de Tiny Tapeout
    // Los 4 pines superiores de salida se dejan fijos en cero
    assign uo_out = {4'b0000, acumulador};
 
endmodule
