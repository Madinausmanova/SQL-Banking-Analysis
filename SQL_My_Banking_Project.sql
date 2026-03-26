create database banking_system
go
use banking_system
go

create table Departments (
    departmentid int primary key identity(1,1),
    departmentname varchar(100),
    managerid int null)

create table Branches (
    branchid int primary key identity(1,1),
    branchname varchar(100) not null,
    address varchar(200),
    city varchar(100),
    state varchar(100),
    country varchar(100),
    managerid int null,
    contactnumber varchar(20))

create table Employees (
    employeeid int primary key identity(1,1),
    branchid int,
    fullname varchar(100),
    position varchar(100),
    department varchar(100),
    salary decimal(18,2),
    hiredate date,
    status varchar(50),
    foreign key (branchid) references branches(branchid))

alter table branches
add constraint fk_branch_manager
foreign key (managerid) references employees(employeeid)

alter table departments
add constraint fk_department_manager
foreign key (managerid) references employees(employeeid)

create table Customers (
    customerid int primary key identity(1,1),
    fullname varchar(100),
    dob date,
    email varchar(100) unique,
    phonenumber varchar(20),
    address varchar(200),
    nationalid varchar(50),
    taxid varchar(50),
    employmentstatus varchar(50),
    annualincome decimal(18,2),
    createdat datetime default getdate(),
    updatedat datetime)

create table Accounts (
    accountid int primary key identity(1,1),
    customerid int,
    accounttype varchar(50),
    balance decimal(18,2) check (balance >= 0),
    currency varchar(10),
    status varchar(50),
    branchid int,
    createddate datetime default getdate(),
    foreign key (customerid) references customers(customerid),
    foreign key (branchid) references branches(branchid))

	create table Transactions (
    transactionid int primary key identity(1,1),
    accountid int,
    transactiontype varchar(50),
    amount decimal(18,2),
    currency varchar(10),
    date datetime default getdate(),
    status varchar(50),
    referenceno varchar(100),
    foreign key (accountid) references accounts(accountid))

create table Creditcards (
    cardid int primary key identity(1,1),
    customerid int,
    cardnumber varchar(20),
    cardtype varchar(50),
    cvv varchar(5),
    expirydate date,
    creditlimit decimal(18,2),
    status varchar(50),
    foreign key (customerid) references customers(customerid))

	create table Creditcardtransactions (
    transactionid int primary key identity(1,1),
    cardid int,
    merchant varchar(100),
    amount decimal(18,2),
    currency varchar(10),
    date datetime default getdate(),
    status varchar(50),
    foreign key (cardid) references creditcards(cardid))

create table Onlinebankingusers (
    userid int primary key identity(1,1),
    customerid int,
    username varchar(100),
    passwordhash varchar(200),
    lastlogin datetime,
    foreign key (customerid) references customers(customerid))

create table Billpayments (
    paymentid int primary key identity(1,1),
    customerid int,
    billername varchar(100),
    amount decimal(18,2),
    date datetime default getdate(),
    status varchar(50),
    foreign key (customerid) references customers(customerid))

create table Mobilebankingtransactions (
    transactionid int primary key identity(1,1),
    customerid int,
    deviceid varchar(100),
    appversion varchar(50),
    transactiontype varchar(50),
    amount decimal(18,2),
    date datetime default getdate(),
    foreign key (customerid) references customers(customerid))

	create table Loans (
    loanid int primary key identity(1,1),
    customerid int,
    loantype varchar(50),
    amount decimal(18,2),
    interestrate decimal(5,2),
    startdate date,
    enddate date,
    status varchar(50),
    foreign key (customerid) references customers(customerid))

	create table Loanpayments (
    paymentid int primary key identity(1,1),
    loanid int,
    amountpaid decimal(18,2),
    paymentdate date,
    remainingbalance decimal(18,2),
    foreign key (loanid) references loans(loanid))

create table Creditscores (
    customerid int primary key,
    creditscore int,
    updatedat datetime,
    foreign key (customerid) references customers(customerid))

create table Debtcollection (
    debtid int primary key identity(1,1),
    customerid int,
    amountdue decimal(18,2),
    duedate date,
    collectorassigned varchar(100),
    foreign key (customerid) references customers(customerid))

create table Kyc (
    kycid int primary key identity(1,1),
    customerid int,
    documenttype varchar(100),
    documentnumber varchar(100),
    verifiedby int,
    foreign key (customerid) references customers(customerid),
    foreign key (verifiedby) references employees(employeeid))

create table Frauddetection (
    fraudid int primary key identity(1,1),
    customerid int,
    transactionid int,
    risklevel varchar(50),
    reporteddate datetime,
    foreign key (customerid) references customers(customerid),
    foreign key (transactionid) references transactions(transactionid))

create table Amlcases (
    caseid int primary key identity(1,1),
    customerid int,
    casetype varchar(100),
    status varchar(50),
    investigatorid int,
    foreign key (customerid) references customers(customerid),
    foreign key (investigatorid) references employees(employeeid))

create table Regulatoryreports (
    reportid int primary key identity(1,1),
    reporttype varchar(100),
    submissiondate date)

	create table Salaries (
    salaryid int primary key identity(1,1),
    employeeid int,
    basesalary decimal(18,2),
    bonus decimal(18,2),
    deductions decimal(18,2),
    paymentdate date,
    foreign key (employeeid) references employees(employeeid))

create table Employeeattendance (
    attendanceid int primary key identity(1,1),
    employeeid int,
    checkintime datetime,
    checkouttime datetime,
    totalhours decimal(5,2),
    foreign key (employeeid) references employees(employeeid))

create table Investments (
    investmentid int primary key identity(1,1),
    customerid int,
    investmenttype varchar(100),
    amount decimal(18,2),
    roi decimal(5,2),
    maturitydate date,
    foreign key (customerid) references customers(customerid))

	create table Stocktradingaccounts (
    accountid int primary key identity(1,1),
    customerid int,
    brokeragefirm varchar(100),
    totalinvested decimal(18,2),
    currentvalue decimal(18,2),
    foreign key (customerid) references customers(customerid))

create table Foreignexchange (
    fxid int primary key identity(1,1),
    customerid int,
    currencypair varchar(20),
    exchangerate decimal(10,4),
    amountexchanged decimal(18,2),
    foreign key (customerid) references customers(customerid))

create table Insurancepolicies (
    policyid int primary key identity(1,1),
    customerid int,
    insurancetype varchar(100),
    premiumamount decimal(18,2),
    coverageamount decimal(18,2),
    foreign key (customerid) references customers(customerid))

	create table Claims (
    claimid int primary key identity(1,1),
    policyid int,
    claimamount decimal(18,2),
    status varchar(50),
    fileddate date,
    foreign key (policyid) references insurancepolicies(policyid))

create table Useraccesslogs (
    logid int primary key identity(1,1),
    userid int,
    actiontype varchar(100),
    timestamp datetime default getdate(),
    foreign key (userid) references onlinebankingusers(userid))

create table Cybersecurityincidents (
    incidentid int primary key identity(1,1),
    affectedsystem varchar(100),
    reporteddate date,
    resolutionstatus varchar(50))

create table Merchants (
    merchantid int primary key identity(1,1),
    merchantname varchar(100),
    industry varchar(100),
    location varchar(100),
    customerid int,
    foreign key (customerid) references customers(customerid))

	create table Merchanttransactions (
    transactionid int primary key identity(1,1),
    merchantid int,
    amount decimal(18,2),
    paymentmethod varchar(50),
    date datetime default getdate(),
    foreign key (merchantid) references merchants(merchantid))

	select * from Branches
	select * from Customers
	select * from Accounts
	select * from Loans
	select * from Transactions
	select * from Frauddetection

create table numbers (
    n int primary key
)

;with cte as (
    select 1 as n
    union all
    select n + 1
    from cte
    where n < 100000
)
insert into numbers
select n from cte
option (maxrecursion 0)

select count(*) from numbers

select top 5000 n from numbers

insert into Branches (branchname, address, city, state, country, contactnumber)
select top 35
    'branch ' + cast(n as varchar),
    'street ' + cast(n as varchar),
    case 
        when n % 5 = 1 then 'tashkent'
        when n % 5 = 2 then 'samarkand'
        when n % 5 = 3 then 'bukhara'
        when n % 5 = 4 then 'andijan'
        else 'namangan'
    end,
    'uzbekistan',
    'uzbekistan',
    '99890' + right('0000000' + cast(n as varchar),7)
from numbers
order by n


insert into customers
(fullname, dob, email, phonenumber, address, nationalid, taxid, employmentstatus, annualincome, createdat, updatedat)
select top 5000
    'customer ' + cast(n as varchar),
    dateadd(year, -(18 + n % 40), getdate()), 
    'customer' + cast(n as varchar) + '@mail.com',
    '9989' + right('0000000' + cast(n as varchar),7),
    'tashkent, uzbekistan',
    cast(1000000000 + n as varchar),
    cast(2000000000 + n as varchar),
    case 
        when n % 3 = 0 then 'employed'
        when n % 3 = 1 then 'self-employed'
        else 'unemployed'
    end,
    3000 + (n % 20) * 1000,
    getdate(),
    getdate()
from numbers
order by n

select * from Customers


insert into accounts (customerid, accounttype, balance, currency, status, branchid, createddate)
select 
    c.customerid,
    case when v.n = 1 then 'savings' else 'checking' end,
    abs(checksum(newid())) % 70000 + 1000,
    'usd',
    'active',
    (abs(checksum(newid())) % 35) + 1,
    getdate()
from customers c
cross join (select 1 as n union all select 2) v
order by c.customerid, v.n


insert into loans (customerid, loantype, amount, interestrate, startdate, enddate, status)
select top 1500
    c.customerid,
    'personal',
    abs(checksum(newid())) % 50000 + 5000,
    18,
    dateadd(year, -1, getdate()),
    dateadd(year, 3, getdate()),
    'active'
from customers c
order by newid()


select top 10 * from loans order by newid()

insert into transactions (accountid, transactiontype, amount, currency, date, status, referenceno)
select top 10000
    a.accountid,
    case abs(checksum(newid())) % 4
        when 0 then 'deposit'
        when 1 then 'withdrawal'
        when 2 then 'transfer'
        else 'payment'
    end,
    abs(checksum(newid())) % 29951 + 50,  -- 50–30000
    'usd',
    dateadd(minute, -(abs(checksum(newid())) % 525600), getdate()), -- so‘nggi 1 yil
    'completed',
    'ref' + cast(a.accountid as varchar) + cast(row_number() over (order by newid()) as varchar)
from accounts a
cross join (select top 2 n from numbers order by n) v
order by newid()


insert into frauddetection (customerid, transactionid, risklevel, reporteddate)
select top 15
    a.customerid,           
    t.transactionid,
    case abs(checksum(newid())) % 2
        when 0 then 'high'
        else 'medium'
    end,
    dateadd(day, abs(checksum(newid())) % 7 + 1, t.date)
from transactions t
join accounts a on t.accountid = a.accountid
order by newid()

select * from frauddetection

-- 1️ Top 3 Customers with the Highest Total Balance Across All Accounts

select top 3 
    c.customerid,
    c.fullname,
    sum(a.balance) as total_balance
from customers c
join accounts a on c.customerid = a.customerid
group by c.customerid, c.fullname
order by sum(a.balance) desc


-- 2 Customers Who Have More Than One Active Loan

select 
    c.customerid,
    c.fullname,
    count(l.loanid) as active_loan_count
from customers c
join loans l on c.customerid = l.customerid
where l.status = 'active'
group by c.customerid, c.fullname
having count(l.loanid) > 1
order by active_loan_count desc

-- 3️ Transactions That Were Flagged as Fraudulent

select 
    f.fraudid,
    c.customerid,
    c.fullname,
    t.transactionid,
    t.transactiontype,
    t.amount,
    t.currency,
    t.date as transaction_date,
    f.risklevel,
    f.reporteddate
from frauddetection f
join transactions t on f.transactionid = t.transactionid
join customers c on f.customerid = c.customerid
order by f.reporteddate desc

select count(*) from frauddetection


-- 4 Total Loan Amount Issued Per Branch

select 
    b.branchid,
    b.branchname,
    sum(l.amount) as total_loan_amount
from loans l
join accounts a on l.customerid = a.customerid
join branches b on a.branchid = b.branchid
group by b.branchid, b.branchname
order by total_loan_amount desc


-- Eng ko‘p loan berilgan branchlar 

select top 10 b.branchid, b.branchname, sum(l.amount) as total_loan
from loans l
join accounts a on l.customerid = a.customerid
join branches b on a.branchid = b.branchid
group by b.branchid, b.branchname
order by total_loan desc

-- 5 Customers with Multiple Large Transactions < 1 Hour Apart

with large_txns as (
    select 
        t.transactionid,
        a.customerid,
        t.amount,
        t.date as txn_date,
        lead(t.date) over(partition by a.customerid order by t.date) as next_txn_date
    from transactions t
    join accounts a on t.accountid = a.accountid
    where t.amount > 10000
)
select 
    l.customerid,
    c.fullname,
    l.transactionid,
    l.amount,
    l.txn_date,
    l.next_txn_date,
    datediff(minute, l.txn_date, l.next_txn_date) as diff_minutes
from large_txns l
join customers c on l.customerid = c.customerid
where datediff(minute, l.txn_date, l.next_txn_date) < 60
order by l.customerid, l.txn_date

-- 6 Customers who have made transactions from different 
-- countries within 10 minutes, a common red flag for fraud 

with customer_txns as (
    select 
        t.transactionid,
        a.customerid,
        t.country,
        t.date as txn_date,
        lead(t.date) over(partition by a.customerid order by t.date) as next_txn_date,
        lead(t.country) over(partition by a.customerid order by t.date) as next_country
    from transactions t
    join accounts a on t.accountid = a.accountid
)
select 
    ct.customerid,
    c.fullname,
    ct.transactionid,
    ct.txn_date,
    ct.country,
    ct.next_txn_date,
    ct.next_country,
    datediff(minute, ct.txn_date, ct.next_txn_date) as diff_minutes
from customer_txns ct
join customers c on ct.customerid = c.customerid
where ct.country <> ct.next_country
  and datediff(minute, ct.txn_date, ct.next_txn_date) <= 10
order by ct.customerid, ct.txn_date


