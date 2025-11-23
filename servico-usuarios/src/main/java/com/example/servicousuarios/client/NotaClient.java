package com.example.servicousuarios.client;

import com.example.servicousuarios.model.NotaDTO;
import org.springframework.cloud.openfeign.FeignClient;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;

import java.util.List;

@FeignClient(name = "servico-notas")
public interface NotaClient {
    
    @GetMapping("/notas/aluno/{alunoId}")
    List<NotaDTO> getNotasPorAluno(@PathVariable("alunoId") Long alunoId);
    
    @GetMapping("/notas/disciplina/{disciplina}")
    List<NotaDTO> getNotasPorDisciplina(@PathVariable("disciplina") String disciplina);
    
    @GetMapping("/notas/professor/{professorId}")
    List<NotaDTO> getNotasLancadasPorProfessor(@PathVariable("professorId") Long professorId);
}