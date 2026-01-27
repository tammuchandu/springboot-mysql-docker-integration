package com.nt.model;
import jakarta.persistence.*;
import jakarta.validation.constraints.*;
import lombok.Data;
@Entity
@Table(name = "emp")
@Data
public class Employee {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Integer empno;

    @Column(length = 20, nullable = false)
    @NotBlank(message = "Employee name is required")
    @Size(min = 3, max = 20, message = "Name must be between 3 and 20 characters")
    private String ename;

    @Column(length = 20, nullable = false)
    @NotBlank(message = "Job title is required")
    private String job;

    @NotNull(message = "Salary is required")
    @Min(value = 1000, message = "Salary must be at least 1000")
    private Float sal;

    @NotNull(message = "Department number is required")
    private Integer deptno;
}
