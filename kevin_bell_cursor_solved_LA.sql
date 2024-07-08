-- cursor_example_1.sql
declare @emp_no int
declare @fname varchar(50)
declare @lname varchar(50)
declare @dept_no varchar(5)
declare employee_cursor cursor
for
select emp_no,emp_fname,emp_lname,dept_no from employee
where dept_no = 'd1' or dept_no = 'd2' or dept_no = 'd3'
open employee_cursor;
fetch next from employee_cursor
into @emp_no, @fname, @lname, @dept_no;
while @@FETCH_STATUS = 0
begin
print @fname + ' ' + @lname + ' ' + @dept_no
fetch next from employee_cursor
into @emp_no, @fname, @lname, @dept_no; end; close employee_cursor deallocate employee_cursor

-- cursor_example_function.sql
use sample;
GO
create function count_employee
(@project_no varchar(10))
returns int
as
begin
return (select count(*) from works_on
where project_no = @project_no);
end
use sample;
go
declare @temp_val int;
set @temp_val = dbo.count_employee('p3');
print @temp_val;
