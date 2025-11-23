package com.example.servicousuarios.model;

import jakarta.persistence.*;

@Entity
@Table(name = "alunos")
@PrimaryKeyJoinColumn(name = "usuario_id")
public class Aluno extends Usuario {
    private String matricula;
    private String curso;
    
    public Aluno() {
        setTipo("ALUNO");
    }
    
    // getters e setters
    public String getMatricula() { return matricula; }
    public void setMatricula(String matricula) { this.matricula = matricula; }
    
    public String getCurso() { return curso; }
    public void setCurso(String curso) { this.curso = curso; }
}