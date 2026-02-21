package com.nt.Controller;
import org.springframework.beans.BeanUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Sort;
import org.springframework.data.web.PageableDefault;
import org.springframework.stereotype.Controller;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.nt.model.Employee;
import com.nt.service.IEmployeeMgmtService;

import jakarta.validation.Valid;
import java.util.Map;

@Controller
public class EmployeeOperationsController {

    @Autowired
    private IEmployeeMgmtService empService;

    // 1. Home page
    @GetMapping("/")
    public String showHome() {
        return "home"; // home.jsp
    }

    // 2. Show employee registration form
    @GetMapping("/emp_add")
    public String showFormSaveEmployee(@ModelAttribute("emp") Employee emp) {
        return "register_employee"; // register_employee.jsp
    }

    //  3. Handle registration form submission
    @PostMapping("/emp_add")
    public String saveEmployee(
            @Valid @ModelAttribute("emp") Employee emp,
            BindingResult errors,
            RedirectAttributes attrs) {

        if (errors.hasErrors()) {
            return "register_employee";
        }

        String msg = empService.registerEmployee(emp);
        attrs.addFlashAttribute("resultMsg", msg);
        return "redirect:/emp_report";
    }

    @GetMapping("/emp_report")
    public String showEmployeeReport(
    		/*is a Spring annotation used in Spring Data (especially Spring Data JPA) 
    		 * to set default pagination values when handling pageable requests in a controller.*/
            @PageableDefault(page = 0, size = 3, sort = "empno", direction = Sort.Direction.ASC) Pageable pageable,
            Map<String, Object> map) {

        System.out.println("EmployeeOperationsController.showEmployeeReport() called...");

        //  Get paginated employees
        Page<Employee> page = empService.getAllEmployees(pageable);

        //  Add to model
        map.put("pageData", page);

        // No need to manually put or read 'resultMsg'
        // Spring automatically adds flash attributes to the model

        return "show_employee_report"; // show_employee_report.jsp
    }


    // 5. Show edit form
    @GetMapping("/emp_edit")
    public String showEditEmployeePage(@RequestParam("no") int no, @ModelAttribute("emp") Employee emp) {
        Employee emp1 = empService.getEmployeeByNo(no);
        BeanUtils.copyProperties(emp1, emp);
        return "update_employee"; // update_employee.jsp
    }

    // 6. Handle update form submission
    @PostMapping("/emp_update")
    public String updateEmployee(
            @Valid @ModelAttribute("emp") Employee emp,
            BindingResult errors,
            RedirectAttributes attrs) {

        if (errors.hasErrors()) {
            return "update_employee";
        }

        String msg = empService.updateEmployee(emp);
        attrs.addFlashAttribute("resultMsg", msg);
        return "redirect:/emp_report";
    }

    // 7. Delete employee
    @GetMapping("/emp_delete")
    public String deleteEmployee(@RequestParam("no") int no, RedirectAttributes attrs) {
        String msg = empService.deleteEmployeeByNo(no);
        attrs.addFlashAttribute("resultMsg", msg);
        return "redirect:/emp_report";
    }
}
