package iuh.fit.se.entities;

import jakarta.persistence.*;
import jakarta.validation.constraints.Email;
import jakarta.validation.constraints.NotEmpty;
import jakarta.validation.constraints.Past;
import jakarta.validation.constraints.Pattern;
import lombok.*;

import java.time.LocalDate;
import java.time.LocalDateTime;


@AllArgsConstructor
@Getter
@Setter
@ToString
@Entity
public class Employee {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Integer id;

    @NotEmpty(message = "First Name Khong duoc phep rong")
    @Column(name = "first_name")
    private String firstName;

    @NotEmpty(message = "Last Name Khong duoc phep rong")
    @Column(name = "last_name")
    private String lastName;
    @NotEmpty(message = "Email không được phép rỗng")
    @Email(message = "Email không hợp lệ")
    @Column(name = "email", unique = true)
    private String email;

    @Past(message = "Ngày sinh phải nhỏ hơn ngày hiện tại")
    @Column(name = "date_of_birth")
    private LocalDate dateOfBirth;

    @NotEmpty(message = "Số điện thoại không được phép rỗng")
    @Pattern(regexp = "^\\(\\d{3}\\)\\d{3}-\\d{4}$", message = "Định dạng số điện thoại không hợp lệ. VD: (123)456-7890")
    @Column(name = "phone")
    private String phone;

    @NotEmpty(message = "Giới tính không được phép rỗng")
    @Column(name = "gender")
    private String gender;

    @NotEmpty(message = "Địa chỉ không được phép rỗng")
    @Column(name = "address")
    private String address;

    // --- Constructors ---
    public Employee() {}

//    public Employee() {
//    }
//
//    public Employee(Integer id, String firstName, String lastName) {
//        this.id = id;
//        this.firstName = firstName;
//        this.lastName = lastName;
//    }
//
//    public Integer getId() {
//        return id;
//    }
//
//    public void setId(Integer id) {
//        this.id = id;
//    }
//
//    public String getFirstName() {
//        return firstName;
//    }
//
//    public void setFirstName(String firstName) {
//        this.firstName = firstName;
//    }
//
//    public String getLastName() {
//        return lastName;
//    }
//
//    public void setLastName(String lastName) {
//        this.lastName = lastName;
//    }
//
//    @Override
//    public String toString() {
//        return "Employee{" +
//                "id=" + id +
//                ", firstName='" + firstName + '\'' +
//                ", lastName='" + lastName + '\'' +
//                '}';
//    }
}
