package com.nt.service;

import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import com.nt.model.Employee;

public interface IEmployeeMgmtService {

    //  For pagination
    Page<Employee> getAllEmployees(Pageable pageable);

    //  Existing CRUD operations
    String registerEmployee(Employee emp);
    Employee getEmployeeByNo(int empno);
    String updateEmployee(Employee emp);
    String deleteEmployeeByNo(int empno);
}

