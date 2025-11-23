package com.example.serviconotas.repository;

import com.example.serviconotas.model.Nota;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface NotaRepository extends JpaRepository<Nota, Long> {
    List<Nota> findByAlunoId(Long alunoId);
    List<Nota> findByDisciplina(String disciplina);
    List<Nota> findByProfessorId(Long professorId);
}
