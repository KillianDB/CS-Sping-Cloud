package com.example.servicousuarios.model;

import java.util.List;

public class PerfilAlunoCompleto {
    private Aluno aluno;
    private List<NotaDTO> notas;
    private Double mediaGeral;
    
    public PerfilAlunoCompleto() {}
    
    public PerfilAlunoCompleto(Aluno aluno, List<NotaDTO> notas) {
        this.aluno = aluno;
        this.notas = notas;
        this.mediaGeral = calcularMedia(notas);
    }
    
    private Double calcularMedia(List<NotaDTO> notas) {
        if (notas == null || notas.isEmpty()) return 0.0;
        return notas.stream().mapToDouble(NotaDTO::getValor).average().orElse(0.0);
    }
    
    // getters e setters
    public Aluno getAluno() { return aluno; }
    public void setAluno(Aluno aluno) { this.aluno = aluno; }
    
    public List<NotaDTO> getNotas() { return notas; }
    public void setNotas(List<NotaDTO> notas) { this.notas = notas; }
    
    public Double getMediaGeral() { return mediaGeral; }
    public void setMediaGeral(Double mediaGeral) { this.mediaGeral = mediaGeral; }
}