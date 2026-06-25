GO

CREATE DATABASE GPDATABASEdb;

----This Creates the Database that will be used----
GO


USE GPDATABASEdb;

----This ensures that the correct Databse is used----

GO

create table phone_number(
	phone_number_ID int identity(1000,1) not null,
	phone_number varchar (20) not null,

	CONSTRAINT PK_phone_number_ID PRIMARY KEY  CLUSTERED 
	(
	phone_number_ID
	)
);

create table email(
	email_ID int identity(1000,1)not null,
	email varchar (100)not null,

	CONSTRAINT PK_email_ID PRIMARY KEY  CLUSTERED 
	(
	email_ID
	)
);

create table emergency_contact(
	emergency_contact_ID int identity (1000,1)not null,
	contact_name varchar (100)not null,
	contact_number int not null,

	CONSTRAINT PK_emergency_contact_ID PRIMARY KEY  CLUSTERED 
	(
	emergency_contact_ID
	)
);

create table personal_details(
	personal_id int identity(1000,1)not null,
	first_name varchar (20)not null,
	surname varchar (20)not null,
	DOB date not null,
	home_address varchar(100) null,
	phone_number_ID int null,
	email_ID int null,
	emergency_contact_ID int not null,

	CONSTRAINT PK_personal_ID PRIMARY KEY  CLUSTERED 
	(
	personal_id
	),
	CONSTRAINT FK_phone_number_ID FOREIGN KEY 
	(
		phone_number_ID
	) REFERENCES dbo.phone_number(
		phone_number_ID
	),
	CONSTRAINT FK_email_ID FOREIGN KEY 
	(
		email_ID
	) REFERENCES dbo.email(
		email_ID
	),
	CONSTRAINT FK_emergency_contact_ID FOREIGN KEY 
	(
		emergency_contact_ID
	) REFERENCES dbo.emergency_contact(
		emergency_contact_ID
	)
);

create table jobs(
	job_ID int identity (1000,1) not null,
	job_Title varchar (100) not null,

	CONSTRAINT PK_job_ID PRIMARY KEY  CLUSTERED 
	(
	job_ID
	)
);

create table teams(
	team_ID int identity (1000,1) not null,
	team_name varchar (100) not null,

	CONSTRAINT PK_team_ID PRIMARY KEY  CLUSTERED 
	(
	team_ID
	)
);

create table products(
	product_ID int identity (1000,1) not null,
	product_name varchar (100) not null,
	product_price int null,

	CONSTRAINT PK_product_ID PRIMARY KEY  CLUSTERED 
	(
	product_ID
	)
);

create table company_details(
	company_ID int identity (1000,1) not null,
	company_name varchar (100) not null,
	company_industry varchar (100) null,
	company_phone_number int null,
	company_address varchar (100) null,
	company_email varchar (100) not null,

	CONSTRAINT PK_company_ID PRIMARY KEY  CLUSTERED 
	(
	company_ID
	)
);

create table customer_details(
	customer_ID int identity (1000,1) not null,
	first_name varchar(50)  not null,
	surname varchar (50) not null,
	phone_number int null,
	title varchar(20) null,
	customer_email varchar (100) not null,
	company_ID int null,

	CONSTRAINT PK_customer_ID PRIMARY KEY  CLUSTERED 
	(
	customer_ID
	),
		CONSTRAINT FK_company_ID FOREIGN KEY 
	(
		company_ID
	) REFERENCES dbo.company_Details(
		company_ID
	),
);

create table staff_details(
	staff_ID int identity (1000,1) not null,
	start_date_ date not null,
	work_email varchar (100) not null,
	work_phone int null,
	job_ID int not null,
	team_ID int not null,
	personal_ID int not null,

	CONSTRAINT PK_staff_ID PRIMARY KEY  CLUSTERED 
	(
	Staff_ID
	),

	CONSTRAINT FK_job_ID FOREIGN KEY 
	(
		job_ID
	) REFERENCES dbo.jobs(
		job_ID
	),

	CONSTRAINT FK_team_ID FOREIGN KEY 
	(
		team_ID
	) REFERENCES dbo.teams(
		team_ID
	),
	CONSTRAINT FK_personal_ID FOREIGN KEY 
	(
		personal_ID
	) REFERENCES dbo.personal_details(
		personal_ID
	)
);

create table sales(
	sales_ID int identity (1000,1) not null,
	sale_amount int not null,
	sale_date date not null,
	customer_ID int not null,
	staff_ID int not null,

	CONSTRAINT PK_sales_ID PRIMARY KEY  CLUSTERED 
	(
	sales_ID
	),

	CONSTRAINT FK_customer_ID FOREIGN KEY 
	(
		customer_ID
	) REFERENCES dbo.customer_details(
		customer_ID
	),

	CONSTRAINT FK_staff_ID FOREIGN KEY 
	(
		staff_ID
	) REFERENCES dbo.Staff_details(
		staff_ID
	)
);

create table payments(
	invoice_ID int identity (1000,1) not null,
	customer_ID int not null,
	sales_ID int not null,

	CONSTRAINT PK_invoice_ID PRIMARY KEY  CLUSTERED 
	(
	invoice_ID
	),

	CONSTRAINT FK_customer_sale_ID FOREIGN KEY 
	(
		customer_ID
	) REFERENCES dbo.customer_Details(
		customer_ID
	),

	CONSTRAINT FK_Sale_ID FOREIGN KEY 
	(
		sales_ID
	) REFERENCES dbo.sales(
		sales_ID
	)
);

create table product_sales(
product_ID int not null,
sales_ID int not null,
	CONSTRAINT PK_product_sales PRIMARY KEY  CLUSTERED 
	(
	product_ID, sales_ID
	),

	CONSTRAINT FK_product_sales_product FOREIGN KEY 
	(
		product_ID
	) REFERENCES dbo.products(
		product_ID
	),

	CONSTRAINT FK_product_sales_sales FOREIGN KEY 
	(
		sales_ID
	) REFERENCES dbo.sales(
		sales_ID
	)
);

GO

----Test Data was used to fill the entities for the purposes of testing----

insert into phone_number(phone_number)
values ('33449959'),('084557321'),('0133982963'),('34598712356'),('884423'),('20252025'),('083522299')

insert into Email(Email)
values ('ben@gmail.com'),('newemail@dbs.com'),('fantasticidea@dbs.ie'),('Helloworld@gmail.hotmail'),
('AislingJones@yahoo.com'),('Dean.Smith@gmail.com'),('alienfinder@gmail.com')

insert into Emergency_Contact(contact_name, contact_number)
values ('John Green','0882323400'),('Ann Miller','0913320201'),('Beth Midler','0110010022'),
('Alfred Beaker','44335688'),('Mohamed Elneny','0249776323'),('John Blue','7739364'),
('Amber Jones','12129864'),('Peter Parker','9911834')

insert into personal_details(first_name, surname, DOB, home_address,phone_number_ID,email_ID,emergency_contact_ID)
values ('Alison','Jones','11-4-1991','10 new road',1006,1004,1006),('Dean','Smith','1-12-1999','100 newer road',1000,1005,1007),
('Shohei','Ohtani','2-6-1992','15b New Block Apartments',null,1003,1005),('Ben','Benson','3-16-2002','22 Bing Street',1002,1000,1003),
('Bukayi','Saka','7-12-1984','Old Court House',1005,1001,1001),('Mohamad','Singh','2-25-1984','5 Olde Town Road',1001,1002,1002),
('Katie','McCabe','11-29-1998','13 The View',1004,null,1000),('Declan','Rice','12-7-1977','Road 2 Nowhere',1003,1001,1004)

insert into Jobs(Job_Title)
values ('Sales Assistant'),('CEO'),('Collections Agent'),('Sales Team Lead'),('HR Manager'),('Website Manager')

insert into Teams(team_name)
values ('Sales'),('HR'),('Executive'),('Collections'),('IT')

insert into Products(product_name,product_price)
values ('Google Adwords Package 1',100),('Google Adwords Package 2',350),
('Google Adwords Package 3',600),('360 Virtual Tour',275),
('Social Media Management',450),('Golden Pages Listing',140)

insert into Company_Details(company_name,company_industry,company_phone_number,company_address,company_email)
values ('Cola Cola','Beverages','014455993','100 Cola Road','Colacola@cola.ie'),
('Bepsi Co','Beverage','014455994','101 Cola Road','BepsiCo@cola.ie'),
('BP','Oil','010000101','24 Oildale street','BPoil@gmail.com'),
('Burger King','Restaurants','019293484','Burger King Ranch','BurgerKing@gmail.com'),
('Sony Ireland','Electronics','100334455','1 Electric City','SonyIreland@Yahoo.com')

insert into Customer_Details(first_name,surname,phone_number,title,customer_email,Company_ID)
values ('Paul','Spark','4523875','CEO','PaulSpark@Gmail.com','1004'),
('Brianne','Paulista','24875893','CEO','Paulista@oilmail.com','1002'),
('Bert','Cola','3344562','CFO','Cola@Colamail.com','1000'),
('Bepsi','Cola','11345433','Owner','epsi@myspace.ie','1001'), 
('Lord','Burger','32456','Marketing Manager','Marketing@Burger.com','1003')

insert into Staff_Details(start_date_,work_email,work_phone,Job_ID,Team_ID,Personal_ID)
values ('7-27-2024','1000@goldenpages.ie','08001000','1002','1003','1000'),
('9-2-2008','1001@goldenpages.ie','08001001','1005','1004','1001'),
('12-11-2018','1002@goldenpages.ie','08001002','1002','1003','1002'),
('3-28-2008','1003@goldenpages.ie','08001003','1004','1001','1003'),
('6-17-2012','1004@goldenpages.ie','08001004','1003','1000','1004'),
('1-5-2015','1005@goldenpages.ie',null,'1000','1000','1005'),
('4-25-2020','1006@goldenpages.ie',null,'1000','1000','1006'),
('1-1-2007','CEO@GoldenPages.ie','0800','1001','1002','1007')

insert into Sales(sale_amount,sale_date,Customer_ID,Staff_ID)
values (100,'5-29-2025','1001','1004'),(600,'5-29-2025','1002','1006'),
(590,'5-29-2025','1000','1004'),(740,'5-29-2025','1004','1005'),
(275,'5-29-2025','1000','1005'),(140,'5-29-2025','1003','1004')

insert into Payments(sales_ID,Customer_ID)
values ('1000','1001'),('1001','1002'),('1002','1000'),('1003','1004'),('1004','1000'),('1005','1003')

 insert into product_sales(product_ID,sales_ID)
 values ('1000','1000'),('1002','1001'),('1004','1002'),
 ('1005','1002'),('1005','1003'),('1002','1003'),
 ('1003','1004'),('1005','1004')

 GO

 ----views were created the make the reading and analysing of the data much easier----

create view vw_employee_start_date_and_job_title ----1
as
select  sd.start_date_ "Start Date", sd.staff_ID "Staff ID", jo.job_Title "Job Name"
from staff_details as sd left join jobs as jo
on sd.job_ID = jo.job_ID

GO

create view vw_personal_details_with_emergency_contact ----2
as
select pd.first_name "First Name", pd.surname "Surname", ec.contact_name "Contact Name", ec.contact_number "Contact Number"
from personal_details as pd left join  emergency_Contact as ec
on pd.emergency_contact_ID = ec.emergency_contact_ID

GO

create view vw_personal_details_with_personal_email ----3
as
select pd.first_name "First Name", pd.surname "Surname", em.email "Email Address"
from personal_details as pd left join email as em
on pd.email_ID = em.email_ID

GO

create view vw_personal_details_with_personal_phone_number ----4
as
select pd.first_name "First Name", pd.surname "Surname", ph.phone_number "Phone Number"
from personal_details as pd left join phone_number as ph
on pd.phone_number_ID = ph.phone_number_ID

GO

create view vw_personal_details_with_work_details ----5
as
select pd.first_name "First Name", pd.surname "Surname", pd.DOB "Date Of Birth", pd.home_address "Home Address",
sd.staff_ID "Staff ID", sd.start_date_ "Start Date"
from personal_details as pd left join staff_details as sd
on pd.personal_id = sd.personal_ID

GO

create view vw_product_price ----6
as
select product_ID, product_name, product_price
from products


GO

create view vw_sale_price ----7
as
select sales_ID "Sale ID", sale_amount "Sale Amount", customer_ID "Customer ID", staff_ID "Staff ID"
from sales

GO

create view vw_customer_and_company_details ----8
as
select cu.customer_ID "Customer ID", cu.title "Title", cu.first_name "First Name", cu.surname "Surname", 
cu.phone_number "Phone number", cu.customer_email "Customer Email", co.company_name "Company Name",
co.company_industry "Industry",co.company_address "Company Address",co.company_email "Company Email",
co.company_phone_number "Company Phone Number"
from customer_details as cu left join company_details as co
on cu.company_ID = co.company_ID

GO

create view vw_employee_team ----9
as
select sd.staff_ID "Staff ID", sd.start_date_ "Start Date",  team_name "Team Name"
from staff_details as sd left join teams as te
on sd.team_ID = te.team_ID

GO

create view vw_employee_jobs ----10
as
select sd.staff_ID "Staff ID", sd.start_date_ "Start Date", job_Title "Job Title"
from staff_details as sd left join jobs as jo
on sd.job_ID = jo.job_ID

GO

create view vw_customer_and_product_bought ----11
as
select sa.sales_ID "Sale ID", sa.sale_amount "Sale Amount", pd.product_ID
from sales as sa left join product_sales as pd 
on sa.sales_ID = pd.sales_ID

GO
create view vw_employee_ID_with_personal_details ----12
as
select sd.staff_ID "Staff ID", pd.first_name + ' ' + pd.surname "Full Name",pd.DOB"Date Of Birth"
,pd.home_address "Home Address",e.email "Email",pn.phone_number "Phone Number"
from email as e join personal_details as pd on e.email_ID = pd.email_ID
join phone_number as pn on pn.phone_number_ID = pd.phone_number_ID
join staff_details as sd on pd.personal_id = sd.personal_ID

GO

create view vw_team_with_employee_details ----13
as
select sd.staff_ID "Staff ID", pd.first_name + ' ' + pd.surname "Full Name", j.job_title "Job Title", t.team_name "Team Name"
from personal_details as pd join staff_details as sd on pd.personal_id = sd.staff_ID
join jobs as j on sd.job_ID = j.job_ID
join teams as t on sd.team_ID = t.team_ID

GO

create view vw_products_sales_and_customer ----14
as
SELECT s.sales_ID "Sale ID", cu.first_name + ' ' + surname "Customer Name", 
co.company_name "Company Name", p.product_name "Product Name"
FROM products as p join product_sales as ps 
on p.product_ID = ps.product_ID
JOIN sales as s 
on ps.sales_ID = s.sales_ID
JOIN customer_details as cu
on s.customer_id = cu.customer_id
join company_details co
on cu.company_ID = co.company_ID
