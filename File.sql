create table employees(
                          emp_id serial primary key,

                          emp_name varchar(100),
                          job_level int,
    salary numeric

);
insert into employees (emp_name, job_level, salary)
values
    ('Nguyen Van An', 1, 8000000),
    ('Tran Thi Mai', 2, 12000000),
    ('Le Hoang Nam', 3, 18000000),
    ('Pham Quoc Bao', 2, 13500000),
    ('Do Thi Lan', 1, 9000000),
    ('Hoang Minh Duc', 4, 25000000),
    ('Bui Gia Huy', 3, 20000000),
    ('Nguyen Thi Huong', 2, 14000000),
    ('Tran Van Khoa', 5, 32000000),
    ('Le Thi Ngoc', 1, 8500000),
    ('Pham Minh Quan', 4, 27000000),
    ('Vo Thanh Tung', 3, 19500000),
    ('Dang Thu Ha', 2, 15000000),
    ('Ngo Quang Hieu', 5, 35000000),
    ('Phan Gia Linh', 1, 7800000);
--Tạo Procedure adjust_salary(p_emp_id INT, OUT p_new_salary NUMERIC) để:
-- Nhận emp_id của nhân viên
-- Cập nhật lương theo quy tắc trên
-- Trả về p_new_salary (lương mới) sau khi cập nhật
-- cách 1
create or replace procedure adjust_salary(p_emp_id INT, OUT p_new_salary NUMERIC)
language plpgsql
as
    $$
    declare
    begin
        update employees
        set salary = salary*1.05
        where emp_id = p_emp_id and employees.job_level=1;
        update employees
        set salary = salary*1.1
        where emp_id = p_emp_id and employees.job_level=2;
        update employees
        set salary = salary*1.15
        where emp_id = p_emp_id and employees.job_level=3;
        select salary into p_new_salary from employees where emp_id = p_emp_id;
        raise notice 'Lương mới cập nhật của nhân viên có id % là: %',p_emp_id,p_new_salary;
    end;
$$;

call adjust_salary(1,null);
do
$$
    declare
        p_new_salary numeric;
    begin

        call adjust_salary(3, p_new_salary);

        raise notice 'Lương mới là: %', p_new_salary;

    end;
$$;


-- cách 2
create or replace procedure adjust_salary_1(p_emp_id INT, OUT p_new_salary NUMERIC)
    language plpgsql
as
$$
declare
    v_salary numeric;
    v_level int;
begin
    select employees.salary into v_salary from employees where emp_id= p_emp_id;
    select employees.job_level into v_level from employees where emp_id= p_emp_id;

    if v_level = 1 then
        p_new_salary=v_salary*1.05;
        elsif v_level =2 then
            p_new_salary=v_salary*1.1;
    elsif v_level =3 then
        p_new_salary=v_salary*1.15;
        else
        raise notice 'Bạn nhập sai mức lương';
    end if;
    raise notice 'Lương mới cập nhật của nhân viên có id % là: %',p_emp_id,p_new_salary;
end;
$$;
call adjust_salary_1(2,null);

do
$$
    declare
        p_new_salary numeric;
    begin

        call adjust_salary_1(3, p_new_salary);

        raise notice 'Lương mới là: %', p_new_salary;

    end;
$$;
