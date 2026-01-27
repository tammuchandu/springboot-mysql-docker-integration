package com.nt.service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;
import com.nt.model.Employee;
import com.nt.repo.IEmployeeRepository;

@Service("empService")
public class EmployeeMgmtServiceImpl implements IEmployeeMgmtService {

    @Autowired
    private IEmployeeRepository repo;

    @Override
    public Page<Employee> getAllEmployees(Pageable pageable) {
        return repo.findAll(pageable);  
    }

    @Override
    public String registerEmployee(Employee emp) {
        return "Employee saved with id: " + repo.save(emp).getEmpno();
    }

    @Override
    public Employee getEmployeeByNo(int empno) {
        return repo.findById(empno)
        		//Here:-.orElse:"If value is present, return it. If not present, return this default value."
                   .orElseThrow(() -> new IllegalArgumentException("Invalid Employee ID"));
    }

    @Override
    public String updateEmployee(Employee emp) {
        repo.save(emp);
        return "Employee updated with id: " + emp.getEmpno();
    }

    @Override
    public String deleteEmployeeByNo(int empno) {
        if (repo.existsById(empno)) {
            repo.deleteById(empno);
            return "Employee deleted successfully with id: " + empno;
        } else {
            return "Employee not found with id: " + empno;
        }
    }
}
