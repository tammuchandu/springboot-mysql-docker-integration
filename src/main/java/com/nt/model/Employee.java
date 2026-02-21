package com.nt.model;

import jakarta.persistence.*;
import jakarta.validation.constraints.*;

@Entity
@Table(name = "emp")
public class Employee {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Integer empno;

    @NotNull(message = "Department number is required")
    private Integer deptno;

    @NotBlank(message = "Employee name is required")
    @Size(max = 50, message = "Employee name must be at most 50 characters")
    private String ename;

    @NotBlank(message = "Job is required")
    @Size(max = 50, message = "Job must be at most 50 characters") // increased from 20 to 50
    @Column(length = 50) // ensures DB column length matches
    private String job;

    @NotNull(message = "Salary is required")
    private Float sal;

    // Getters and Setters
    public Integer getEmpno() { return empno; }
    public void setEmpno(Integer empno) { this.empno = empno; }

    public Integer getDeptno() { return deptno; }
    public void setDeptno(Integer deptno) { this.deptno = deptno; }

    public String getEname() { return ename; }
    public void setEname(String ename) { this.ename = ename; }

    public String getJob() { return job; }
    public void setJob(String job) { this.job = job; }

    public Float getSal() { return sal; }
    public void setSal(Float sal) { this.sal = sal; }
}
