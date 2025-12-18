--
-- PostgreSQL database dump
--

\restrict ihbr5dHOaNF7tCp6cdoSwL88H4Ka8dCU3JzxNDtOmQk3nSoajxNMXpD3KJOfzaK

-- Dumped from database version 17.7
-- Dumped by pg_dump version 17.7

-- Started on 2025-12-18 13:38:03

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- TOC entry 233 (class 1259 OID 16470)
-- Name: Attendances; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Attendances" (
);


ALTER TABLE public."Attendances" OWNER TO postgres;

--
-- TOC entry 222 (class 1259 OID 16426)
-- Name: Courses; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Courses" (
);


ALTER TABLE public."Courses" OWNER TO postgres;

--
-- TOC entry 225 (class 1259 OID 16436)
-- Name: Departments; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Departments" (
);


ALTER TABLE public."Departments" OWNER TO postgres;

--
-- TOC entry 228 (class 1259 OID 16446)
-- Name: Enrollment; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Enrollment" (
);


ALTER TABLE public."Enrollment" OWNER TO postgres;

--
-- TOC entry 236 (class 1259 OID 16480)
-- Name: Fees; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Fees" (
);


ALTER TABLE public."Fees" OWNER TO postgres;

--
-- TOC entry 219 (class 1259 OID 16416)
-- Name: Teachers; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Teachers" (
);


ALTER TABLE public."Teachers" OWNER TO postgres;

--
-- TOC entry 232 (class 1259 OID 16460)
-- Name: attendance; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.attendance (
    attendance_id integer NOT NULL,
    student_name character varying(100),
    course_name character varying(100),
    attendance_date date,
    status character varying(10),
    remarks character varying(100)
);


ALTER TABLE public.attendance OWNER TO postgres;

--
-- TOC entry 231 (class 1259 OID 16459)
-- Name: attendance_attendance_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.attendance_attendance_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.attendance_attendance_id_seq OWNER TO postgres;

--
-- TOC entry 4997 (class 0 OID 0)
-- Dependencies: 231
-- Name: attendance_attendance_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.attendance_attendance_id_seq OWNED BY public.attendance.attendance_id;


--
-- TOC entry 235 (class 1259 OID 16474)
-- Name: attendances; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.attendances (
    attendance_id integer NOT NULL,
    student_name character varying(100),
    course_name character varying(100),
    attendance_date date,
    status character varying(10),
    remarks character varying(100)
);


ALTER TABLE public.attendances OWNER TO postgres;

--
-- TOC entry 234 (class 1259 OID 16473)
-- Name: attendances_attendance_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.attendances_attendance_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.attendances_attendance_id_seq OWNER TO postgres;

--
-- TOC entry 4998 (class 0 OID 0)
-- Dependencies: 234
-- Name: attendances_attendance_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.attendances_attendance_id_seq OWNED BY public.attendances.attendance_id;


--
-- TOC entry 224 (class 1259 OID 16430)
-- Name: courses; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.courses (
    course_id integer NOT NULL,
    course_name character varying(100),
    course_code character varying(20),
    credits integer,
    semester character varying(10),
    duration_months integer
);


ALTER TABLE public.courses OWNER TO postgres;

--
-- TOC entry 223 (class 1259 OID 16429)
-- Name: courses_course_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.courses_course_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.courses_course_id_seq OWNER TO postgres;

--
-- TOC entry 4999 (class 0 OID 0)
-- Dependencies: 223
-- Name: courses_course_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.courses_course_id_seq OWNED BY public.courses.course_id;


--
-- TOC entry 227 (class 1259 OID 16440)
-- Name: departments; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.departments (
    department_id integer NOT NULL,
    department_name character varying(100),
    hod_name character varying(100),
    building character varying(50),
    contact_email character varying(100),
    contact_phone character varying(15)
);


ALTER TABLE public.departments OWNER TO postgres;

--
-- TOC entry 226 (class 1259 OID 16439)
-- Name: departments_department_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.departments_department_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.departments_department_id_seq OWNER TO postgres;

--
-- TOC entry 5000 (class 0 OID 0)
-- Dependencies: 226
-- Name: departments_department_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.departments_department_id_seq OWNED BY public.departments.department_id;


--
-- TOC entry 230 (class 1259 OID 16450)
-- Name: enrollment; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.enrollment (
    enrollment_id integer NOT NULL,
    student_name character varying(100),
    course_name character varying(100),
    enrollment_date date,
    status character varying(20),
    grade character varying(5)
);


ALTER TABLE public.enrollment OWNER TO postgres;

--
-- TOC entry 229 (class 1259 OID 16449)
-- Name: enrollment_enrollment_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.enrollment_enrollment_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.enrollment_enrollment_id_seq OWNER TO postgres;

--
-- TOC entry 5001 (class 0 OID 0)
-- Dependencies: 229
-- Name: enrollment_enrollment_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.enrollment_enrollment_id_seq OWNED BY public.enrollment.enrollment_id;


--
-- TOC entry 238 (class 1259 OID 16484)
-- Name: fees; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.fees (
    fee_id integer NOT NULL,
    student_name character varying(100),
    amount numeric(10,2),
    payment_date date,
    payment_mode character varying(20),
    payment_status character varying(20)
);


ALTER TABLE public.fees OWNER TO postgres;

--
-- TOC entry 237 (class 1259 OID 16483)
-- Name: fees_fee_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.fees_fee_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.fees_fee_id_seq OWNER TO postgres;

--
-- TOC entry 5002 (class 0 OID 0)
-- Dependencies: 237
-- Name: fees_fee_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.fees_fee_id_seq OWNED BY public.fees.fee_id;


--
-- TOC entry 218 (class 1259 OID 16410)
-- Name: students; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.students (
    student_id integer NOT NULL,
    first_name character varying(50),
    last_name character varying(50),
    email character varying(100),
    phone character varying(15),
    city character varying(50)
);


ALTER TABLE public.students OWNER TO postgres;

--
-- TOC entry 217 (class 1259 OID 16409)
-- Name: students_student_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.students_student_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.students_student_id_seq OWNER TO postgres;

--
-- TOC entry 5003 (class 0 OID 0)
-- Dependencies: 217
-- Name: students_student_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.students_student_id_seq OWNED BY public.students.student_id;


--
-- TOC entry 221 (class 1259 OID 16420)
-- Name: teachers; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.teachers (
    teacher_id integer NOT NULL,
    first_name character varying(50),
    last_name character varying(50),
    email character varying(100),
    phone character varying(15),
    subject character varying(50)
);


ALTER TABLE public.teachers OWNER TO postgres;

--
-- TOC entry 220 (class 1259 OID 16419)
-- Name: teachers_teacher_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.teachers_teacher_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.teachers_teacher_id_seq OWNER TO postgres;

--
-- TOC entry 5004 (class 0 OID 0)
-- Dependencies: 220
-- Name: teachers_teacher_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.teachers_teacher_id_seq OWNED BY public.teachers.teacher_id;


--
-- TOC entry 4806 (class 2604 OID 16463)
-- Name: attendance attendance_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.attendance ALTER COLUMN attendance_id SET DEFAULT nextval('public.attendance_attendance_id_seq'::regclass);


--
-- TOC entry 4807 (class 2604 OID 16477)
-- Name: attendances attendance_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.attendances ALTER COLUMN attendance_id SET DEFAULT nextval('public.attendances_attendance_id_seq'::regclass);


--
-- TOC entry 4803 (class 2604 OID 16433)
-- Name: courses course_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.courses ALTER COLUMN course_id SET DEFAULT nextval('public.courses_course_id_seq'::regclass);


--
-- TOC entry 4804 (class 2604 OID 16443)
-- Name: departments department_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.departments ALTER COLUMN department_id SET DEFAULT nextval('public.departments_department_id_seq'::regclass);


--
-- TOC entry 4805 (class 2604 OID 16453)
-- Name: enrollment enrollment_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.enrollment ALTER COLUMN enrollment_id SET DEFAULT nextval('public.enrollment_enrollment_id_seq'::regclass);


--
-- TOC entry 4808 (class 2604 OID 16487)
-- Name: fees fee_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.fees ALTER COLUMN fee_id SET DEFAULT nextval('public.fees_fee_id_seq'::regclass);


--
-- TOC entry 4801 (class 2604 OID 16413)
-- Name: students student_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.students ALTER COLUMN student_id SET DEFAULT nextval('public.students_student_id_seq'::regclass);


--
-- TOC entry 4802 (class 2604 OID 16423)
-- Name: teachers teacher_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.teachers ALTER COLUMN teacher_id SET DEFAULT nextval('public.teachers_teacher_id_seq'::regclass);


--
-- TOC entry 4986 (class 0 OID 16470)
-- Dependencies: 233
-- Data for Name: Attendances; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Attendances"  FROM stdin;
\.


--
-- TOC entry 4975 (class 0 OID 16426)
-- Dependencies: 222
-- Data for Name: Courses; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Courses"  FROM stdin;
\.


--
-- TOC entry 4978 (class 0 OID 16436)
-- Dependencies: 225
-- Data for Name: Departments; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Departments"  FROM stdin;
\.


--
-- TOC entry 4981 (class 0 OID 16446)
-- Dependencies: 228
-- Data for Name: Enrollment; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Enrollment"  FROM stdin;
\.


--
-- TOC entry 4989 (class 0 OID 16480)
-- Dependencies: 236
-- Data for Name: Fees; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Fees"  FROM stdin;
\.


--
-- TOC entry 4972 (class 0 OID 16416)
-- Dependencies: 219
-- Data for Name: Teachers; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Teachers"  FROM stdin;
\.


--
-- TOC entry 4985 (class 0 OID 16460)
-- Dependencies: 232
-- Data for Name: attendance; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.attendance (attendance_id, student_name, course_name, attendance_date, status, remarks) FROM stdin;
1	Amit Sharma	DBMS	2024-02-01	Present	Good
2	Riya Verma	Java	2024-02-01	Present	
3	Rahul Singh	OS	2024-02-01	Absent	Sick
4	Neha Patel	CN	2024-02-01	Present	
5	Karan Mehta	AI	2024-02-01	Absent	Late
6	Pooja Nair	SE	2024-02-01	Present	
7	Amit Sharma	DBMS	2024-02-01	Present	Good
8	Riya Verma	Java	2024-02-01	Present	Good
9	Rahul Singh	OS	2024-02-01	Absent	Sick
10	Neha Patel	CN	2024-02-01	Present	Good
11	Karan Mehta	AI	2024-02-01	Absent	Late
12	Pooja Nair	SE	2024-02-01	Present	Sick
\.


--
-- TOC entry 4988 (class 0 OID 16474)
-- Dependencies: 235
-- Data for Name: attendances; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.attendances (attendance_id, student_name, course_name, attendance_date, status, remarks) FROM stdin;
1	Amit Sharma	DBMS	2024-02-01	Present	Good
2	Riya Verma	Java	2024-02-01	Present	Good
3	Rahul Singh	OS	2024-02-01	Absent	Sick
4	Neha Patel	CN	2024-02-01	Present	Good
5	Karan Mehta	AI	2024-02-01	Absent	Late
6	Pooja Nair	SE	2024-02-01	Present	Good
\.


--
-- TOC entry 4977 (class 0 OID 16430)
-- Dependencies: 224
-- Data for Name: courses; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.courses (course_id, course_name, course_code, credits, semester, duration_months) FROM stdin;
1	Database Systems	CS301	4	SEM5	6
2	Java Programming	CS302	4	SEM4	6
3	Operating Systems	CS303	3	SEM5	6
4	Computer Networks	CS304	3	SEM6	6
5	Artificial Intelligence	CS305	4	SEM7	6
6	Software Engineering	CS306	3	SEM6	6
\.


--
-- TOC entry 4980 (class 0 OID 16440)
-- Dependencies: 227
-- Data for Name: departments; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.departments (department_id, department_name, hod_name, building, contact_email, contact_phone) FROM stdin;
1	CSE	Dr. Rao	Block A	cse@clg.com	8000000001
2	ECE	Dr. Mehta	Block B	ece@clg.com	8000000002
3	ME	Dr. Singh	Block C	me@clg.com	8000000003
4	CE	Dr. Patel	Block D	ce@clg.com	8000000004
5	EEE	Dr. Iyer	Block E	eee@clg.com	8000000005
6	IT	Dr. Shah	Block F	it@clg.com	8000000006
\.


--
-- TOC entry 4983 (class 0 OID 16450)
-- Dependencies: 230
-- Data for Name: enrollment; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.enrollment (enrollment_id, student_name, course_name, enrollment_date, status, grade) FROM stdin;
1	Amit Sharma	DBMS	2024-01-10	Active	A
2	Riya Verma	Java	2024-01-11	Active	A
3	Rahul Singh	OS	2024-01-12	Active	B
4	Neha Patel	CN	2024-01-13	Completed	A
5	Karan Mehta	AI	2024-01-14	Active	B
6	Pooja Nair	SE	2024-01-15	Completed	A
\.


--
-- TOC entry 4991 (class 0 OID 16484)
-- Dependencies: 238
-- Data for Name: fees; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.fees (fee_id, student_name, amount, payment_date, payment_mode, payment_status) FROM stdin;
1	Amit Sharma	50000.00	2024-03-01	UPI	Paid
2	Riya Verma	50000.00	2024-03-02	Card	Paid
3	Rahul Singh	50000.00	2024-03-03	Cash	Pending
4	Neha Patel	50000.00	2024-03-04	UPI	Paid
5	Karan Mehta	50000.00	2024-03-05	Card	Paid
6	Pooja Nair	50000.00	2024-03-06	Cash	Pending
\.


--
-- TOC entry 4971 (class 0 OID 16410)
-- Dependencies: 218
-- Data for Name: students; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.students (student_id, first_name, last_name, email, phone, city) FROM stdin;
1	Amit	Sharma	amit@gmail.com	9000000001	Delhi
2	Riya	Verma	riya@gmail.com	9000000002	Mumbai
3	Rahul	Singh	rahul@gmail.com	9000000003	Pune
4	Neha	Patel	neha@gmail.com	9000000004	Ahmedabad
5	Karan	Mehta	karan@gmail.com	9000000005	Jaipur
6	Pooja	Nair	pooja@gmail.com	9000000006	Kochi
\.


--
-- TOC entry 4974 (class 0 OID 16420)
-- Dependencies: 221
-- Data for Name: teachers; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.teachers (teacher_id, first_name, last_name, email, phone, subject) FROM stdin;
1	Raj	Verma	raj@clg.com	9111111111	DBMS
2	Sunita	Iyer	sunita@clg.com	9222222222	Java
3	Anil	Kumar	anil@clg.com	9333333333	OS
4	Meena	Joshi	meena@clg.com	9444444444	CN
5	Suresh	Rao	suresh@clg.com	9555555555	AI
6	Kavita	Shah	kavita@clg.com	9666666666	Maths
\.


--
-- TOC entry 5005 (class 0 OID 0)
-- Dependencies: 231
-- Name: attendance_attendance_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.attendance_attendance_id_seq', 12, true);


--
-- TOC entry 5006 (class 0 OID 0)
-- Dependencies: 234
-- Name: attendances_attendance_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.attendances_attendance_id_seq', 6, true);


--
-- TOC entry 5007 (class 0 OID 0)
-- Dependencies: 223
-- Name: courses_course_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.courses_course_id_seq', 6, true);


--
-- TOC entry 5008 (class 0 OID 0)
-- Dependencies: 226
-- Name: departments_department_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.departments_department_id_seq', 6, true);


--
-- TOC entry 5009 (class 0 OID 0)
-- Dependencies: 229
-- Name: enrollment_enrollment_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.enrollment_enrollment_id_seq', 6, true);


--
-- TOC entry 5010 (class 0 OID 0)
-- Dependencies: 237
-- Name: fees_fee_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.fees_fee_id_seq', 6, true);


--
-- TOC entry 5011 (class 0 OID 0)
-- Dependencies: 217
-- Name: students_student_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.students_student_id_seq', 6, true);


--
-- TOC entry 5012 (class 0 OID 0)
-- Dependencies: 220
-- Name: teachers_teacher_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.teachers_teacher_id_seq', 6, true);


--
-- TOC entry 4820 (class 2606 OID 16465)
-- Name: attendance attendance_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.attendance
    ADD CONSTRAINT attendance_pkey PRIMARY KEY (attendance_id);


--
-- TOC entry 4822 (class 2606 OID 16479)
-- Name: attendances attendances_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.attendances
    ADD CONSTRAINT attendances_pkey PRIMARY KEY (attendance_id);


--
-- TOC entry 4814 (class 2606 OID 16435)
-- Name: courses courses_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.courses
    ADD CONSTRAINT courses_pkey PRIMARY KEY (course_id);


--
-- TOC entry 4816 (class 2606 OID 16445)
-- Name: departments departments_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.departments
    ADD CONSTRAINT departments_pkey PRIMARY KEY (department_id);


--
-- TOC entry 4818 (class 2606 OID 16455)
-- Name: enrollment enrollment_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.enrollment
    ADD CONSTRAINT enrollment_pkey PRIMARY KEY (enrollment_id);


--
-- TOC entry 4824 (class 2606 OID 16489)
-- Name: fees fees_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.fees
    ADD CONSTRAINT fees_pkey PRIMARY KEY (fee_id);


--
-- TOC entry 4810 (class 2606 OID 16415)
-- Name: students students_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.students
    ADD CONSTRAINT students_pkey PRIMARY KEY (student_id);


--
-- TOC entry 4812 (class 2606 OID 16425)
-- Name: teachers teachers_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.teachers
    ADD CONSTRAINT teachers_pkey PRIMARY KEY (teacher_id);


-- Completed on 2025-12-18 13:38:03

--
-- PostgreSQL database dump complete
--

\unrestrict ihbr5dHOaNF7tCp6cdoSwL88H4Ka8dCU3JzxNDtOmQk3nSoajxNMXpD3KJOfzaK

