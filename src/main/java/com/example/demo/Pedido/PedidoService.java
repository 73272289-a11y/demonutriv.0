package com.example.demo.Pedido;

import java.math.BigDecimal;
import java.util.List;

public interface PedidoService {

    boolean hayProductos(List<Integer> cantidad);
    BigDecimal calcularTotal(List<Integer> idProducto, List<Integer> cantidad);
    List<String> resumen(List<Integer> idProducto, List<Integer> cantidad);
    int registrar(Pedido pedido, List<Integer> idProducto, List<Integer> cantidad);
    Pedido buscarSeguimiento(int codigo, String telefono);
    List<String> listarDetalle(int idPedido);

    List<Pedido> listar();
    Pedido obtenerPorId(int id);
    void asignar(int id, int idMotorizado);

    List<Pedido> listarAsignados(int idMotorizado);
    List<Pedido> listarEntregados(int idMotorizado);
    void entregar(int id);
}
