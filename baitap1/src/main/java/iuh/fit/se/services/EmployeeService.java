package iuh.fit.se.services;

import iuh.fit.se.entities.Employee;

import java.util.List;

public interface EmployeeService {
    public Employee save(Employee employee);

    public Employee findById(int id);

    public List<Employee> getList();
    public void deleteById(int id);
}
