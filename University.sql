create table chairs
(
    id   int identity
        constraint chairs_pk
            primary key,
    name nvarchar(60)
)
go

create table faculties
(
    id   int identity
        constraint faculties_pk
            primary key,
    name nvarchar(50) not null
)
go

create table specialties
(
    id   int identity
        constraint specialties_pk
            primary key,
    name nvarchar(70) not null
)
go

create table groups
(
    id           int identity
        constraint groups_pk
            primary key,
    name         nvarchar(20) not null,
    faculty_id   int          not null
        constraint groups_faculties_id_fk
            references faculties,
    specialty_id int          not null
        constraint groups_specialties_id_fk
            references specialties,
    course       int          not null
)
go

create table students
(
    id       int identity
        constraint students_pk
            primary key,
    name     nvarchar(70) not null,
    group_id int          not null
        constraint students_groups_id_fk
            references groups
)
go

create table subjects
(
    id   int identity
        constraint subjects_pk
            primary key,
    name nvarchar(50) not null
)
go

create table teachers
(
    id                 int identity
        constraint teachers_pk
            primary key,
    name               nvarchar(70) not null,
    chair_id           int          not null
        constraint teachers_chairs_id_fk
            references chairs,
    teachingSubject_id int          not null
        constraint teachers_subjects_id_fk
            references subjects
)
go

create table points
(
    id         int identity
        constraint points_pk
            primary key,
    student_id int  not null
        constraint points_students_id_fk
            references students,
    subject_id int  not null
        constraint points_subjects_id_fk
            references subjects,
    teacher_id int  not null
        constraint points_teachers_id_fk
            references teachers,
    points     int  not null,
    date       date not null
)
go

