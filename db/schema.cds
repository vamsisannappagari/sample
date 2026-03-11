namespace emp;
using {cuid,managed,temporal} from '@sap/cds/common';
type Location : String;

type Address{
    street : String;
    city : String;
    state : String;
    country : String;
}

type Gender: String enum{
    Male='m';
    Female='f';
    others='o'
}

entity Employee{
    key ID : Integer;
    key name : String;
    location : Location;
    address : Address;
    designation : String;
    dept : Association to Department;
}


view EmployeeView as select from Employee{
    ID,
    name,
    location
}

entity Department{
    key ID : Integer;
    name : String;
    employees : Association to many Employee on employees.dept=$self;
}

entity Locations :cuid,managed,temporal{
        name : String;
        deescription : String;
}