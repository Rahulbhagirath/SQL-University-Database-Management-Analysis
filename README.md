****Assignment tables and columns****

1. COLLEGE	: College_ID, College_Name, College_Area	
2. DEPARTMENT :	Dept_ID, College_ID, Dept_Name, Dept_Facility	
3. PROFESSOR :	Professor_ID, Professor_Name, Professor_Subject, SALARY, dept_id	
4. STUDENT	: Student_ID, Professor_ID, Student_Name, Student_Stream, CONTECT_NO	

**Table relationships**

COLLEGE.College_ID → DEPARTMENT.College_ID

DEPARTMENT.Dept_ID → PROFESSOR.dept_id

PROFESSOR.Professor_ID → STUDENT.Professor_ID

<img width="1280" height="1024" alt="Screenshot (407)" src="https://github.com/user-attachments/assets/18653ece-5766-4137-8da6-a23423a6f29a" />

<img width="1280" height="1024" alt="Screenshot (408)" src="https://github.com/user-attachments/assets/575126fb-7d11-42f1-a13a-01fc4f398689" />

<img width="1280" height="1024" alt="Screenshot (409)" src="https://github.com/user-attachments/assets/fc7b9a2c-67e1-4fc2-81b7-aaf7b7eba7b6" />

<img width="1280" height="1024" alt="Screenshot (410)" src="https://github.com/user-attachments/assets/1b858717-495a-4432-a1f7-58f27f19c7b3" />

<img width="1280" height="1024" alt="Screenshot (411)" src="https://github.com/user-attachments/assets/4c3b3d46-bced-438a-bc24-95fe1d5fb2c6" />


**Task 1**
1. Create University Database give any University name you want
2. Under this University Create four tables 
3. Apply foreign key on Department key from College_table 
4. Apply foreign Key on Student_Table from Professor_Table 
5. Insert atleast 10 Records in each table

**Task 2** 

1. Give the information of College_ID and College_name from 
College_Table 
2. Show  Top 5 rows from Student table. 
3. What is the name of  professor  whose ID  is 5 
4. Convert the name of the Professor into Upper case  
5. Show me the names of those students whose name is start with a 
6. Give the name of those colleges whose end with a 
7.  Add one Salary Column in Professor_Table 
8. Add one Contact Column in Student_table 
9. Find the total Salary of Professor  
10. Change datatype of any one column of any one Table 

**Task 3**

1. Show first 5 records from Students table and Professor table Combine 
2. Apply Inner join on all 4 tables together(Syntax  is mandatory) 
3. Show Some null values from Department table and Professor table. 
4. Create a View from College Table  and give those records whose college 
name starts with C 
5. Create Stored Procedure  of Professor table whatever customer ID will be 
given by user it should show whole records of it. 
6. Rename the College_Table to College_Tables_Data .
