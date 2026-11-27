package com.example.demo.Complemento;

import java.util.List;

public interface ComplementoRepository {
    List<Complemento> listar();
    List<Complemento> listarActivos();
    Complemento obtenerPorId(int id);
    void registrar(Complemento complemento);
    void actualizar(Complemento complemento);
    void deshabilitar(int id);
    void habilitar(int id);
    boolean eliminar(int id);
}
