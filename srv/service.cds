using emp from '../db/schema';

service EmployeeService{
    entity Employee as projection on emp.Employee{
        name,
        location,
        dept
    };
    entity Department as projection on emp.Department;
    entity Locations as projection on emp.Locations;    
}