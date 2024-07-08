-- cursor_example_2.sql
use sample;
GO
declare @pr_no varchar(20);
declare @pr_name varchar(20);
declare all_projects cursor
for
select project_no, project_name
from project;
open all_projects;
fetch next from all_projects
into @pr_no, @pr_name
while @@FETCH_STATUS = 0
begin
print @pr_no + ' ' + @pr_name;
declare @employee_count int;
set @employee_count = dbo.count_employee(@pr_no);
if(@pr_no = 'p2')
begin
print (@employee_count + 10);
end
else
begin
print (@employee_count + 5);
end
fetch next from all_projects
into @pr_no, @pr_name
end
close all_projects;
deallocate all_projects;
