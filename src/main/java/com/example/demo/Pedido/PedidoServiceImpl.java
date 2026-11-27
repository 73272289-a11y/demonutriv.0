package com.example.demo.Pedido;

import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.List;

import org.springframework.stereotype.Service;

import com.example.demo.Complemento.Complemento;
import com.example.demo.Complemento.ComplementoService;
import com.example.demo.MetodoPago.MetodoPago;
import com.example.demo.MetodoPago.MetodoPagoService;
import com.example.demo.Producto.Producto;
import com.example.demo.Producto.ProductoService;

@Service
public class PedidoServiceImpl implements PedidoService {

    private final PedidoRepository repository;
    private final MetodoPagoService metodoPagoService;
    private final ProductoService productoService;
    private final ComplementoService complementoService;

    public PedidoServiceImpl(PedidoRepository repository, MetodoPagoService metodoPagoService,
                             ProductoService productoService, ComplementoService complementoService) {
        this.repository = repository;
        this.metodoPagoService = metodoPagoService;
        this.productoService = productoService;
        this.complementoService = complementoService;
    }

    public boolean hayProductos(List<Integer> cantidad) {
        for (Integer c : cantidad) {
            if (c != null && c > 0) {
                return true;
            }
        }
        return false;
    }

    // Total que se muestra en el paso de pago: lo calcula el sistema con los precios de la base de datos.
    public BigDecimal calcularTotal(List<Integer> idProducto, List<Integer> cantidad) {
        BigDecimal total = BigDecimal.ZERO;
        for (int i = 0; i < idProducto.size(); i++) {
            if (cantidad.get(i) != null && cantidad.get(i) > 0) {
                Producto producto = productoService.obtenerPorId(idProducto.get(i));
                if (producto == null) {
                    continue;
                }
                total = total.add(producto.getPrecio().multiply(BigDecimal.valueOf(cantidad.get(i))));
            }
        }
        return total;
    }

    public List<String> resumen(List<Integer> idProducto, List<Integer> cantidad) {
        List<String> lineas = new ArrayList<>();
        for (int i = 0; i < idProducto.size(); i++) {
            if (cantidad.get(i) != null && cantidad.get(i) > 0) {
                Producto producto = productoService.obtenerPorId(idProducto.get(i));
                if (producto == null) {
                    continue;
                }
                lineas.add(cantidad.get(i) + " x " + producto.getNombre());
            }
        }
        return lineas;
    }

    public int registrar(Pedido pedido, List<Integer> idProducto, List<Integer> cantidad) {
        if (!hayProductos(cantidad)) {
            return 0;
        }
        MetodoPago metodoPago = metodoPagoService.obtenerPorId(pedido.getIdMetodoPago());
        if (metodoPago == null || !metodoPago.isActivo()) {
            return 0;
        }

        // El kit de cubiertos es opcional; si se elige, debe existir y estar activo
        if (pedido.getIdKitCubiertos() != null) {
            Complemento kit = complementoService.obtenerPorId(pedido.getIdKitCubiertos());
            if (kit == null || !kit.isActivo()) {
                return 0;
            }
        }

        repository.registrar(pedido);
        int codigo = repository.ultimoId();
        for (int i = 0; i < idProducto.size(); i++) {
            if (cantidad.get(i) != null && cantidad.get(i) > 0) {
                repository.registrarDetalle(codigo, idProducto.get(i), cantidad.get(i));
            }
        }
        repository.calcularTotal(codigo);
        return codigo;
    }

    public Pedido buscarSeguimiento(int codigo, String telefono) {
        return repository.buscarPorCodigoYTelefono(codigo, telefono);
    }

    public List<String> listarDetalle(int idPedido) {
        return repository.listarDetalle(idPedido);
    }

    public List<Pedido> listar() {
        return repository.listar();
    }

    public Pedido obtenerPorId(int id) {
        return repository.obtenerPorId(id);
    }

    public void asignar(int id, int idMotorizado) {
        repository.asignar(id, idMotorizado);
    }

    public List<Pedido> listarAsignados(int idMotorizado) {
        return repository.listarDeMotorizado(idMotorizado, "ASIGNADO");
    }

    public List<Pedido> listarEntregados(int idMotorizado) {
        return repository.listarDeMotorizado(idMotorizado, "ENTREGADO");
    }

    public void entregar(int id) {
        repository.entregar(id);
    }
}
