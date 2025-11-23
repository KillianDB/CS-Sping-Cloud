package com.example.servicousuarios.model;

import jakarta.persistence.*;

@Entity
@Table(name = "professores")
@PrimaryKeyJoinColumn(name = "usuario_id")
public class Professor extends Usuario {
    private String departamento;
    private String siape;
    
    public Professor() {
        setTipo("PROFESSOR");
    }
    
    // getters e setters
    public String getDepartamento() { return departamento; }
    public void setDepartamento(String departamento) { this.departamento = departamento; }
    
    public String getSiape() { return siape; }
    public void setSiape(String siape) { this.siape = siape; }
}