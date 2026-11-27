package com.example.demo.Complemento;

public class Complemento {

    private int id;
    private String opcion;
    private boolean activo;

    public Complemento() {
    }

    public Complemento(int id, String opcion, boolean activo) {
        this.id = id;
        this.opcion = opcion;
        this.activo = activo;
    }

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getOpcion() { return opcion; }
    public void setOpcion(String opcion) { this.opcion = opcion; }

    public boolean isActivo() { return activo; }
    public void setActivo(boolean activo) { this.activo = activo; }
}
