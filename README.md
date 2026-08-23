Spring MVC + JSP + DTO + JPA Validation
End-to-End Example
Employee Registration Application
1. Objective
Build an end-to-end Spring MVC application in which an employee registration form is submitted from JSP, validated using a DTO, processed by the controller and service layer, converted to a JPA entity, and finally persisted in MySQL.
2. Architecture
JSP Form → EmployeeDTO → @Valid → Controller → BindingResult → Service → Employee Entity → JPA Repository → MySQL
3. Why DTO for validation?
The DTO represents the data received from the user. It is the preferred place for request/input validation. The entity represents persistent database data. Database constraints such as nullable and unique should still be defined on the entity.
4. Project Structure
src/main/java
 └── com.example.employee
     ├── controller
     │   └── EmployeeController.java
     ├── dto
     │   └── EmployeeDTO.java
     ├── entity
     │   └── Employee.java
     ├── repository
     │   └── EmployeeRepository.java
     └── service
         ├── EmployeeService.java
         └── EmployeeServiceImpl.java

src/main/resources
 └── application.properties

src/main/webapp/WEB-INF/views
 ├── employee-form.jsp
 └── success.jsp
5. Maven Dependencies
For a modern Spring MVC application using Jakarta Validation:
<dependencies>

    <dependency>
        <groupId>org.springframework</groupId>
        <artifactId>spring-webmvc</artifactId>
        <version>6.2.9</version>
    </dependency>

    <dependency>
        <groupId>org.springframework.data</groupId>
        <artifactId>spring-data-jpa</artifactId>
        <version>3.5.2</version>
    </dependency>

    <dependency>
        <groupId>org.hibernate.orm</groupId>
        <artifactId>hibernate-core</artifactId>
        <version>6.6.22.Final</version>
    </dependency>

    <dependency>
        <groupId>jakarta.validation</groupId>
        <artifactId>jakarta.validation-api</artifactId>
        <version>3.1.1</version>
    </dependency>

    <dependency>
        <groupId>org.hibernate.validator</groupId>
        <artifactId>hibernate-validator</artifactId>
        <version>9.0.1.Final</version>
    </dependency>

    <dependency>
        <groupId>com.mysql</groupId>
        <artifactId>mysql-connector-j</artifactId>
        <version>9.4.0</version>
    </dependency>

</dependencies>
6. DTO – Input Validation
The DTO contains validation rules for data entered through the JSP form.
package com.example.employee.dto;

import jakarta.validation.constraints.Email;
import jakarta.validation.constraints.Max;
import jakarta.validation.constraints.Min;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Pattern;
import jakarta.validation.constraints.Size;

public class EmployeeDTO {

    @NotBlank(message = "Employee name is required")
    @Size(min = 3, max = 50,
          message = "Name must contain 3 to 50 characters")
    private String name;

    @NotBlank(message = "Email is required")
    @Email(message = "Invalid email format")
    private String email;

    @NotNull(message = "Age is required")
    @Min(value = 18, message = "Age must be at least 18")
    @Max(value = 60, message = "Age cannot exceed 60")
    private Integer age;

    @NotBlank(message = "Mobile number is required")
    @Pattern(
        regexp = "^[6-9][0-9]{9}$",
        message = "Invalid mobile number"
    )
    private String mobile;

    // Generate getters and setters
}
7. JPA Entity
The entity is responsible for persistence mapping. Database constraints are defined here rather than using the entity as the request object.
package com.example.employee.entity;

import jakarta.persistence.*;

@Entity
@Table(name = "employee")
public class Employee {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "name", nullable = false, length = 50)
    private String name;

    @Column(name = "email", nullable = false, unique = true)
    private String email;

    @Column(name = "age", nullable = false)
    private Integer age;

    @Column(name = "mobile", nullable = false, length = 10)
    private String mobile;

    // Generate getters and setters
}
8. Repository
package com.example.employee.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import com.example.employee.entity.Employee;

public interface EmployeeRepository
        extends JpaRepository<Employee, Long> {

    boolean existsByEmail(String email);
}
9. Service Layer
package com.example.employee.service;

import org.springframework.stereotype.Service;
import com.example.employee.dto.EmployeeDTO;
import com.example.employee.entity.Employee;
import com.example.employee.repository.EmployeeRepository;

@Service
public class EmployeeServiceImpl implements EmployeeService {

    private final EmployeeRepository repository;

    public EmployeeServiceImpl(EmployeeRepository repository) {
        this.repository = repository;
    }

    @Override
    public void save(EmployeeDTO dto) {

        if (repository.existsByEmail(dto.getEmail())) {
            throw new IllegalArgumentException(
                "Email already exists");
        }

        Employee employee = new Employee();

        employee.setName(dto.getName());
        employee.setEmail(dto.getEmail());
        employee.setAge(dto.getAge());
        employee.setMobile(dto.getMobile());

        repository.save(employee);
    }
}
10. Service Interface
package com.example.employee.service;

import com.example.employee.dto.EmployeeDTO;

public interface EmployeeService {
    void save(EmployeeDTO dto);
}
11. Spring MVC Controller
The controller uses @Valid to trigger DTO validation. BindingResult must be placed immediately after the validated object.
package com.example.employee.controller;

import jakarta.validation.Valid;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.*;

import com.example.employee.dto.EmployeeDTO;
import com.example.employee.service.EmployeeService;

@Controller
@RequestMapping("/employees")
public class EmployeeController {

    private final EmployeeService service;

    public EmployeeController(EmployeeService service) {
        this.service = service;
    }

    @GetMapping("/register")
    public String showForm(Model model) {

        model.addAttribute("employee", new EmployeeDTO());

        return "employee-form";
    }

    @PostMapping("/save")
    public String saveEmployee(
            @Valid @ModelAttribute("employee") EmployeeDTO dto,
            BindingResult result) {

        if (result.hasErrors()) {
            return "employee-form";
        }

        try {
            service.save(dto);
        } catch (IllegalArgumentException ex) {
            result.rejectValue("email", "duplicate",
                    ex.getMessage());
            return "employee-form";
        }

        return "redirect:/employees/success";
    }

    @GetMapping("/success")
    public String success() {
        return "success";
    }
}
12. JSP Form
The JSP uses Spring form tags to bind fields to EmployeeDTO and display server-side validation messages.
<%@ taglib prefix="form"
    uri="http://www.springframework.org/tags/form" %>

<html>
<head>
    <title>Employee Registration</title>
    <style>
        .error {
            color: red;
            font-size: 13px;
        }
    </style>
</head>

<body>

<h2>Employee Registration</h2>

<form:form method="post"
           modelAttribute="employee"
           action="${pageContext.request.contextPath}/employees/save">

    <label>Name:</label>
    <form:input path="name"/>
    <form:errors path="name" cssClass="error"/>
    <br><br>

    <label>Email:</label>
    <form:input path="email"/>
    <form:errors path="email" cssClass="error"/>
    <br><br>

    <label>Age:</label>
    <form:input path="age"/>
    <form:errors path="age" cssClass="error"/>
    <br><br>

    <label>Mobile:</label>
    <form:input path="mobile"/>
    <form:errors path="mobile" cssClass="error"/>
    <br><br>

    <input type="submit" value="Register"/>

</form:form>

</body>
</html>
13. Success JSP
<html>
<head>
    <title>Success</title>
</head>
<body>

    <h2>Employee registered successfully!</h2>

</body>
</html>
14. Database Table
CREATE DATABASE employee_db;

USE employee_db;

CREATE TABLE employee (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    age INT NOT NULL,
    mobile VARCHAR(10) NOT NULL
);
15. application.properties
spring.datasource.url=jdbc:mysql://localhost:3306/employee_db
spring.datasource.username=root
spring.datasource.password=root

spring.jpa.hibernate.ddl-auto=update
spring.jpa.show-sql=true
spring.jpa.properties.hibernate.format_sql=true
16. End-to-End Validation Scenarios
Input	Validation	Result	Layer
Name = empty	@NotBlank	Error	DTO
Name = AB	@Size(min=3)	Error	DTO
Email = abc	@Email	Error	DTO
Age = 15	@Min(18)	Error	DTO
Mobile = 12345	@Pattern	Error	DTO
Existing email	existsByEmail()	Error	Service
email = NULL	nullable=false	DB constraint	Entity/DB
Duplicate email	unique=true	DB constraint	Entity/DB
17. Important Point: BindingResult
Correct: @Valid EmployeeDTO dto, BindingResult result. Incorrect: @Valid EmployeeDTO dto, Model model, BindingResult result. BindingResult should immediately follow the model attribute whose validation result it represents.
18. Validation Responsibilities
Layer	Responsibility	Example
JSP	Display form and validation errors	<form:errors>
DTO	Validate incoming user data	@Email, @NotBlank
Controller	Trigger validation and handle errors	@Valid, BindingResult
Service	Business validation	Duplicate email check
Entity	Persistence mapping and DB constraints	@Column
Repository	Database access	JpaRepository
Database	Final integrity enforcement	NOT NULL, UNIQUE
19. Final Recommendation
For Spring MVC + JSP + JPA, use DTOs for request validation, @Valid and BindingResult in the controller, service-layer validation for business rules, and JPA/database constraints for persistence integrity. Avoid using the JPA entity directly as the JSP form object when the application has different create, update, and response requirements.
