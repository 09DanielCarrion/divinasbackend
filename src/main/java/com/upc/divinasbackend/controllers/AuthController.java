package com.upc.divinasbackend.controllers;

import com.upc.divinasbackend.config.SecurityConfig;
import com.upc.divinasbackend.dtos.ClienteResponseDTO;
import com.upc.divinasbackend.dtos.LoginRequestDTO;
import com.upc.divinasbackend.dtos.LoginResponseDTO;
import com.upc.divinasbackend.dtos.RegistroClienteDTO;
import com.upc.divinasbackend.dtos.TiendaPublicaDTO;
import com.upc.divinasbackend.entities.Cliente;
import com.upc.divinasbackend.entities.Tienda;
import com.upc.divinasbackend.exceptions.RecursoNoEncontradoException;
import com.upc.divinasbackend.serviceinterfaces.AuthService;
import com.upc.divinasbackend.serviceinterfaces.ClienteService;
import com.upc.divinasbackend.serviceinterfaces.OperacionService;
import com.upc.divinasbackend.serviceinterfaces.TiendaService;
import jakarta.validation.Valid;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/auth")
public class AuthController {

    @Autowired
    private AuthService aS;

    @Autowired
    private TiendaService tS;

    @Autowired
    private ClienteService cS;

    @Autowired
    private OperacionService oS;

    @PostMapping("/login")
    public LoginResponseDTO login(@Valid @RequestBody LoginRequestDTO dto) {
        return aS.login(dto);
    }

    // El cliente se inscribe con usuario y clave, y queda pendiente hasta que la tienda lo apruebe
    @PostMapping("/registro/cliente/{idTienda}")
    public ResponseEntity<ClienteResponseDTO> registrarCliente(@PathVariable("idTienda") int idTienda,
                                                               @Valid @RequestBody RegistroClienteDTO dto) {
        Tienda tienda = tS.listId(idTienda);
        if (tienda == null || !Boolean.TRUE.equals(tienda.getEstado())) {
            throw new RecursoNoEncontradoException("La tienda no existe o está dada de baja.");
        }
        Cliente cliente = new Cliente();
        cliente.setTienda(tienda);
        cliente.setNombreCliente(dto.nombreCliente());
        cliente.setUsuarioCliente(dto.usuarioCliente());
        cliente.setPasswordCliente(dto.passwordCliente());
        cS.registrarPendiente(cliente);
        oS.registrar(cliente.getUsuarioCliente(), SecurityConfig.ROL_CLIENTE, idTienda,
                "Solicitud de registro de cliente", "POST", "/api/auth/registro/cliente/" + idTienda, 201);
        return ResponseEntity.status(HttpStatus.CREATED).body(new ClienteResponseDTO(cliente.getIdCliente(),
                idTienda, cliente.getNombreCliente(), null, null, null, cliente.getMoneda(), null, null, null,
                null, cliente.getUsuarioCliente(), cliente.getEstado(), true));
    }

    @GetMapping("/tiendas")
    public List<TiendaPublicaDTO> tiendas() {
        return tS.list().stream()
                .filter(t -> Boolean.TRUE.equals(t.getEstado()))
                .map(t -> new TiendaPublicaDTO(t.getIdTienda(), t.getNombreTienda()))
                .toList();
    }
}
