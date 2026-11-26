package com.upc.divinasbackend.dtos;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Size;


public record RegistroClienteDTO(
        @NotBlank(message = "El nombre del cliente es obligatorio.")
        @Size(max = 100, message = "El nombre no puede pasar de 100 caracteres.")
        String nombreCliente,

        @NotBlank(message = "El usuario del cliente es obligatorio.")
        @Size(max = 30, message = "El usuario no puede pasar de 30 caracteres.")
        String usuarioCliente,

        @NotBlank(message = "La contraseña es obligatoria.")
        @Size(min = 8, max = 72, message = "La contraseña debe tener entre 8 y 72 caracteres.")
        String passwordCliente
) {
}
