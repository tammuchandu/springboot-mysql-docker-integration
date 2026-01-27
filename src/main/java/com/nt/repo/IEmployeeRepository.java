package com.nt.repo;

import org.springframework.data.jpa.repository.JpaRepository;
import com.nt.model.Employee;

public interface IEmployeeRepository extends JpaRepository<Employee, Integer> {
    // No need to add anything — findAll(Pageable pageable) is built-in
}
