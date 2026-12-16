-- ===============================================
-- Library Management DB 
-- ===============================================

DROP DATABASE IF EXISTS LibraryManagementDB;
CREATE DATABASE LibraryManagementDB;
USE LibraryManagementDB;

DROP TABLE IF EXISTS
	book,
    publisher,
    bookcopies,
    loans,
    reservations,
    staff,
    students;
    
    
    
-- ===============================================
-- PUBLISHER
-- ===============================================
CREATE TABLE publisher(
publisher_id INT PRIMARY KEY AUTO_INCREMENT,
publisher VARCHAR(45)
);

INSERT INTO publisher
(publisher)

VALUES
('Scholastic Press'),
('Disney/Hyperion'),
('Miramax Books/Hyperion Books for Children'),
('Hyperion Books for Children'),
('Little, Brown and Company'),
('Daw Books, Inc.'),
('Scribner'),
('Grand Central Publisher'),
('W. W. Norton & Company'),
('Firebrand Books'),
('Doubleday & Company, Inc.'),
('Berkley & B'),
('Vintage Espanol'),
('The Library of America'),
('Tom Doherty Associates/Tor Publishing Group'),
('Psychopomp'),
('Milkweed Editions'),
('Henry Holt and Company'),
('William Morrow'),
('Berkley'),
('Knopf'),
('HarperCollins '),
('Harper'),
('MTV Books/Pocket Books'),
('University of Washington Press'),
('University Press of Kansas'),
('Tom Doherty Associates, LLC'),
('Minotauro'),
('Avery'),
('Beacon Press'),
('Pantheon Books'),
('Taylor and Francis');



-- ===============================================
-- BOOKS
-- ===============================================
CREATE TABLE book (
book_id INT PRIMARY KEY,
book_title VARCHAR(100),
book_author VARCHAR(45),
publication_date INT,
publisher VARCHAR(45),
genre VARCHAR(45),
language VARCHAR(45),
identifier VARCHAR(45) 
);

INSERT INTO book 
(book_id, book_title, book_author, publication_date, publisher, genre, language, identifier)

VALUES
('1' ,'Twilight', 'Meyer, Stephanie', '2008', 'Little, Brown and Company', 'Young Adult Fiction', 'English', '9.78032E+12'),
('2', 'The Hunger Games', 'Collins, Suzanne', '2008', 'Scholastic Press', 'Dystopian Fiction', 'English', '9.78141E+12'),
('3', 'The Lightning Thief', 'Riordan, Rick', '2005',	'Disney/Hyperion'	,'Fantasy',	'English',	'9.78148E+12'),
('4',	'The Sea of Monsters','Riordan, Rick',	'2006',	'Disney/Hyperion',	'Fantasy',	'English',	'9.78142E+12'),
('5',	'The Titans Curse',	'Riordan, Rick',	'2007',	'Miramax Books/Hyperion Books for Children',	'Fantasy',	'English',	'9.78142E+12'),
('6',	'The Battle of the Labyrinth'	,'Riordan, Rick','2008',	'Hyperion Books for Children',	'Fantasy',	'English',	'9.78142E+12'),
('7',	'The Last Olympian',	'Riordan, Rick', '2009',	'Disney/Hyperion',	'Fantasy',	'English',	'9.78142E+12'),
('8',	'Make Believe: On Telling Stories to Children',	'Barnett, Mac'	,'2026',	'Little, Brown and Company',	'Essay',	'English',	'9.78032E+12'),
('9',	'Noor',	'Okorafor, Nnedi',	'2021',	'Daw Books, Inc.',	'Science Fiction',	'English',	'9.78076E+12'),
('10',	'Big Swiss'	,'Beagin, Jen',	'2023',	'Scribner',	'Literary Fiction',	'English', '9.78198E+12'),
('11','Parable of the Sower','Butler, Octavia',	'1993',	'Grand Central Publisher',	'Dystopian Fication',	'English',	'9.78154E+12'),
('12',	'American Bulk: Essays on Excess' ,'Mester, Emily'	,'2025',	'W. W. Norton & Company'	,'Essay',	'English',	'9.78132E+12'),
('13',	'Stone Butch Blues'	,'Feinberg, Leslie'	,'1993',	'Firebrand Books','LGBTQ+ Fiction','English','9.78156E+12'),
('14',	'Kindred',	'Butler, Octavia',	'1979',	'Doubleday & Company Inc.', 'Science Fiction',	'English',	'9.78081E+12'),
('15',	'Vampires of El Norte'	,'Canas, Isabel'	,'2023',	'Berkley & B'	,'Historical Fiction',	'English'	,'9.78059E+12'),
('16','Vampiros en El Norte','Canas, Isabel'	,'2024',	'Vintage Espanol','Historical Fiction','Spanish', '9.79889E+12'),
('17','Liliths brood: the Xenogenesis triology','Butler, Octavia','2005','The Library of America','Science Fiction'	,'English',	'9.7816E+12'),
('18','The girl with a thousand faces',	'Dean, Sunyi',	'2026','Tom Doherty Associates/Tor Publishing Group',	'Fantasy',	'English',	'9.78125E+12'),
('19',	'One Message Remains',	'Mohamed, Premee','2025',	'Psychopomp',	'Speculative Fiction'	,'English','9.79889E+12'),
('20',	'Braiding Sweetgrass',	'Kimmerer, Robin Wall','	2013',	'Milkweed Editions',	'Non-fiction',	'English',	'9.78157E+12'),
('21',	'Children of Blood and Bone',	'Adeyemi, Tomi',	'2018',	'Henry Holt and Company',	'Fantasy',	'English',	'9.78125E+12'),
('22',	'Children of Virtue and Vengeance'	,'Adeyemi, Tomi','	2019','	Henry Holt and Company','	Fantasy','	English',	'9.78125E+12'),
('23',	'Children of Anguish and Anarchy',	'Adeyemi, Tomi','	2024',	'Henry Holt and Company',	'Fantasy',	'English',	'9.78125E+12'),
('24',	'All About Love','hooks, bell','2018',	'William Morrow',	'Non-fiction',	'English',	'9.78006E+12'),
('25',	'The Bone Thief',	'Lillie, Vanessa',	'2025',	'Berkley', 'Thriller',	'English',	'9.78059E+12'),
('26',	'Blood Sisters', 'Lillie, Vanessa','	2023',	'Berkley'	,'Thriller',	'English',	'9.78059E+12'),
('27',	'Sense and Sensibility',	'Austen, Jane','1992',	'Knopf',	'Romance',	'English',	'ocm07322260'),
('28',	'Where the Sidewalk Ends', 'Silverstein, Shel',	'2004',	'HarperCollins', 	'Childrens Poetry',	'English',	'9.78006E+12'),
('29',	'The Giving Tree'	,'Silverstein, Shel'	,'1964'	,'HarperCollins' ,'Childrens Poetry'	,'English',	'9.78006E+12'),
('30',	'A Light in the Attic'	,'Silverstein, Shel'	,'2009'	,'Harper'	,'Childrens Poetry'	,'English',	'9.78006E+12'),
('31',	'The Perks of Being a Wallflower','Chbosky, Stephen','1999','MTV Books/Pocket Books','Young Adult Fiction','English',	'9.78067E+12'),
('32',	'The River That Made Seattle'	,'Cummings, B.J',	'2020',	'University of Washington Press',	'Non-fiction',	'English',	'9.7803E+12'),
('33',	 'The Hanford Plaintiffs: Voices from the Fight for Atomic Justice',	'Pritikin, Trisha',	'2020',	'University Press of Kansas',	'Non-fiction','	English',	'9.7807E+12'),
('34',	'Binti',	'Okorafor, Nnedi',	'2018','	Tom Doherty Associates, LLC	','Science Fiction	','English',	'9.78125E+12'),
('35','Gotico',	'Moreno-Garcia, Silvia',2021,	'Minotauro	','Horror','	Spanish','	9.78607E+12'),
('36',	'El embrujo',	'Moreno-Garcia, Silvia','	2026','	Minotauro','	Horror',	'Spanish',	'9.78607E+12'),
('37',	'Plastic Inc.','Gardiner, Beth',	'2026',	'Avery',	'Non-fiction',	'English',	'9.78059E+12'),
('38',	'No Human Involved',	'Neely, Cheryl L.','	2025','	Beacon Press','	Non-fiction',	'English',	'9.78081E+12'),
('39',	'The Dream Hotel',	'Lalami, Laila','2025','Pantheon Books','Dystopian Fiction','English','9.78059E+12'),
('40', 'Belonging: A Culture of Place',	'hooks, bell',	'2008',	'Taylor and Francis','Essay','English','9.78042E+12');

-- ===============================================
-- STUDENTS
-- ===============================================
CREATE TABLE students (
student_id INT PRIMARY KEY,
first_name VARCHAR(45) NOT NULL,
last_name VARCHAR(45)  NOT NULL,
email VARCHAR(45)
);

INSERT INTO students
(student_id, first_name, last_name, email)

VALUES
('1010','Abel',	'Tesfaye',	'abel.tesfaye@seattlecolleges.edu'),
('1011','Ayo','Edebiri',	'ayo.edebri@seattlescolleges.edu'),
('1012','Rachel','Sennott','	rachel.sennott@seattlecolleges.edu'),
('1013','Ruby','Cruz','	ruby.cruz@seattlecolleges.edu'),
('1014','Havana','	Liu	','havana.liu@seattlecolleges.edu'),
('1015','Kaia',' 	Gerber','	kaia.gerber@seattlecolleges.edu'),
('1016','Marshawn','	Lynch','	marshawn.lynch@seattlecolleges.edu'),
('1017','Zamani	','Wilder','	zamani.wilder@seattlecolleges.edu'),
('1018','Lucia',' 	Borges','	lucia.borges@seattlecolleges.edu'),
('1019','Macario','	Valdes','	macario.valdes@seattlecolleges.edu'),
('1020','Michel	','Brown','	michel.brown@seattlecolleges.edu'),
('1021','Angelique','	Boyer','	angelique.boyer@seattlecolleges.edu'),
('1022','Alejandro','	Nones','	alejandro.nones@seattlecolleges.edu'),
('1023','Arturo','	Barba','	arturo.barba@seattlecolleges.edu'),
('1024','Beltran','	Camacho','	beltran.camacho@seattlecolleges.edu'),
('1025','Macarena','	Achaga','	macarena.achaga@seattlecolleges.edu'),
('1026','Valentina','	Carvajal','	valentina.carvajal@seattlecolleges.edu'),
('1027','Claudia','	Martin','	claudia.martin@seattlecolleges.edu'),
('1028','Eva','	Carvajal','	eva.carvajal@seattlecolleges.edu'),
('1029','Lupita','	Valdes','	lupita.valdes@seattlecolleges.edu'),
('1030','Gonzalo	','Pena','	gonzalo.pena@seattlecolleges.edu'),
('1031','Barbara','	Lopez','	barbara.lopez@seattlecolleges.edu'),
('1032','Cayetano','	Aramburo','	cayetano.aramburo@seattlecolleges.edu'),
('1033','Mateo','	Luna','	mateo.luna@seattlecolleges.edu'),
('1034','Nestor','	Rodulfo	','nestor.rodulfo@seattlecolleges.edu'),
('1035','Marta','	Zamora','	marta.zamora@seattlecolleges.edu'),
('1036','Lupita	','Nyongo','	lupita.nyongo@seattlecolleges.edu'),
('1037','Winston	','Duke	','winston.duke@seattlecolleges.edu'),
('1038','Elizabeth','	Moss','	elizabeth.moss@seattlecolleges.edu'),
('1039','Tim','	Heidecker','	tim.heidecker@seattlecolleges.edu'),
('1040','Shahadi','	Wright Joseph','	shahadi.wrightjoseph@seattlecolleges.edu'),
('1041','Yahya','	Abdul-Mateen','	yahra.abdulmateen@seattlecolleges.edu'),
('1042','Issa	','Rae','	issa.rae@seattlecolleges.edu'),
('1043','Yvonne','	Orji','	yvonne.orji@seattlecolleges.edu'),
('1044','Jay','	Ellis	','jay.ellis@seattlecolleges.edu'),
('1045','Natasha	','Rothwell','	natasha.rothwell@seattlecolleges.edu'),
('1046','Amanda	','Seales','	amanda.seales@seattlecolleges.edu'),
('1047','Veronica','	Ngo	','veronica.ngo@seattlecolleges.edu'),
('1048','Kieu	','Chinh	','kieu.chinh@seattlecolleges.edu'),
('1049','Ke Huy','	Quan','	kehuy.quan@seattlecolleges.edu');

-- ===============================================
-- STAFF
-- ===============================================
CREATE TABLE staff (
staff_id INT PRIMARY KEY,
email VARCHAR(100),
first_name VARCHAR(45) NOT NULL,
last_name VARCHAR(45)  NOT NULL
);

INSERT INTO staff
(staff_id, first_name,last_name,email)

VALUES
('123000','		staff.123000@seattlecolleges.edu','		Nina','		Dobrev'),
('123001','		staff.123001@seattlecolleges.edy	','	Paul','		Wesley'),
('123002','		staff.123002@seattlecolleges.edu	','	Ian','		Somerhalder'),
('123003','		staff.123003@seattlecolleges.edu	','	Kat	','	Graham'),
('123004','	staff.123004@seattlecolleges.edu','		Candice	','	King'),
('123005','		staff.123005@seattlecolleges.edu','		Zach','		Roerig'),
('123006','		staff.123006@seattlecolleges.edu	','	Michael	','	Trevino'),
('123007','		staff.123007@seattlecolleges.edu','		Steven','		McQueen'),
('123008','		staff.123008@seattlecolleges.edu','		Matthew','		Davis'),
('123009','		staff.123009@seattlecolleges.edu	','	Michael','		Malarkey'),
('123010','		staff.123010@seattlecolleges.edu	','	Joseph	','	Morgan'),
('123011','		staff.123001@seattlecolleges.edy	','	Marguerite	','	MacIntyre'),
('123012','		staff.123012@seattlecolleges.edu	','	Sara','		Canning'),
('123013','		staff.123013@seattlecolleges.edu	','Claire','	Holt'),
('123014','		staff.123014@seattlecolleges.edu	','Susan','	Walters'),
('123015','		staff.123015@seattlecolleges.edu	','Daniel	','Gillies'),
('123016','		staff.123016@seattlecolleges.edu','	Kristina','	Bogic'),
('123017','		staff.123017@seattlecolleges.edu','	Geena	','Meszaros'),
('123018','	staff.123018@seattlecolleges.edu','	Sara','	Boustany'),
('123019','		staff.123019@seattlecolleges.edu','	Elise','	Zakaria'),
('123020','	staff.123020@seattlecolleges.edu','	Leo','	Anderson');

-- ===============================================
-- RESERVATIONS
-- ===============================================
CREATE TABLE reservations(
reservation_id VARCHAR(10) PRIMARY KEY,
book_id INT,
FOREIGN KEY(book_id) references book(book_id),
student_id INT,
FOREIGN KEY(student_id) references students(student_id),
reservation_status VARCHAR(45),
reservation_date VARCHAR(45)
);

INSERT INTO reservations
(reservation_id, book_id, student_id, reservation_status, reservation_date)

VALUES
('r1','	1','1010','overdue','11/1/26'),
('r2','3','1011','NULL','11/13/26'),
('r3','5','1012','NULL','	11/13/26'),
('r4','6','1013','overdue','11/1/26'),
('r5','	7','1014','NULL','11/9/26'),
('r6','8','1015','NULL','11/9/26'),
('r7','31','1016','overdue','11/1/26'),
('r8','	32','1017','NULL','11/9/26'),
('r10','34','1019','overdue','11/1/26'),
('r11','39','1020','NULL','	11/4/26'),
('r12','40','1021','NULL','	11/4/26'),
('r13','37','1022','NULL','11/5/26'),
('r14','37','1023','overdue','11/1/26'),
('r15','2','1024','	NULL','	11/13/26'),
('r16','2','1025','NULL	','	11/13/26'),
('r17','2','1026','	overdue	','11/1/26'),
('r18','22','1027','NULL','	11/9/26'),
('r19','22','1028','NULL','11/9/26'),
('r20','22','1029','overdue','11/1/26'),
('r21','21','1030','NULL','	11/9/26'),
('r22','21','1031','NULL','11/9/26'),
('r23','21','1032','overdue','11/1/26'),
('r24','20','1033','NULL','11/4/26'),
('r25','20','1034','NULL','	11/4/26'),
('r26','20','1035','NULL','11/5/26'),
('r27','6','1036','	overdue','11/1/26'),
('r28','6','1037','	NULL','	11/13/26'),
('r29','6','1038','	NULL','11/13/26'),
('r30','39','1039','overdue	','11/1/26'),
('r31','39','1040','NULL','11/9/26'),
('r32','39','1041','NULL','11/9/26'),
('r33','40	','	1042','overdue','11/1/26'),
('r34','40','1043','NULL','11/9/26'),
('r35','40','1044','NULL','11/9/26'),
('r36','7','1045','	overdue	','11/1/26'),
('r37','7','1046','	NULL','11/4/26'),
('r38','7','1047','NULL','11/4/26'),
('r39','7','1048','NULL	','11/5/26'),
('r40','7','1049','	NULL','11/13/26');


-- ===============================================
-- BOOKCOPIES
-- ===============================================
CREATE TABLE bookcopies(
copy_id VARCHAR(45) PRIMARY KEY,
book_copies INT,
book_condition VARCHAR(45),
barcode VARCHAR(45) UNIQUE
);

INSERT INTO bookcopies
(copy_id, book_copies, book_condition, barcode)
VALUES
('c1','3','poor	','abc-abc-123'),
('c2','3','excellent','abc-abc-124'),
('c3','3','excellent','abc-abc-125'),
('c4','3','	poor','abc-abc-126'),
('c5','3','	okay','abc-abc-127'),
('c6','3','	okay','abc-abc-128'),
('c7','3','	okay','abc-abc-129'),
('c8',	'3','okay','abc-abc-130'),
('c9',	'3','poor','abc-abc-131'),
('c10',	'3','excellent','abc-abc-132'),
('c11',	'3	','excellent','	abc-abc-133'),
('c12',	'3','poor','abc-abc-134'),
('c13',	'3','okay','abc-abc-135'),
('c14',	'3','okay','abc-abc-136'),
('c15','3','okay','abc-abc-137'),
('c16',	'3	','okay','	abc-abc-138'),
('c17',	'3	','poor	','abc-abc-139'),
('c18',	'3','	excellent','	abc-abc-140'),
('c19',	'3	','excellent','	abc-abc-141'),
('c20',	'3	','poor	','abc-abc-142'),
('c21',	'3	','okay','	abc-abc-143'),
('c22',	'3	','okay','	abc-abc-144'),
('c23',	'3','okay','abc-abc-145'),
('c24',	'3','okay','abc-abc-146'),
('c25',	'3','poor','	abc-abc-147'),
('c26',	'3','excellent','abc-abc-148'),
('c27',	'3','excellent','	abc-abc-149'),
('c28',	'3','poor','abc-abc-150'),
('c29',	'3','okay','abc-abc-151'),
('c30',	'3	','okay	','abc-abc-152'),
('c31',	'3','okay','	abc-abc-153'),
('c32',	'3	','okay','	abc-abc-154'),
('c33',	'3	','poor','	abc-abc-155'),
('c34',	'3','excellent','abc-abc-156'),
('c35',	'3','excellent','abc-abc-157'),
('c36',	'3	','poor	','abc-abc-158'),
('c37',	'3','okay','abc-abc-159'),
('c38',	'3','okay','	abc-abc-160'),
('c39',	'3	','okay','	abc-abc-161'),
('c40',	'3	','okay','	abc-abc-162');



-- ===============================================
-- LOANS
-- ===============================================
CREATE TABLE loans(
loan_id VARCHAR(45) PRIMARY KEY,
copy_id VARCHAR(45),
FOREIGN KEY(copy_id) references bookcopies(copy_id),
student_id INT,
FOREIGN KEY(student_id) references students(student_id),
staff_id INT,
FOREIGN KEY (staff_id) references staff(staff_id),
checkout_date date,
return_date date
);

INSERT INTO loans
(loan_id, copy_id, student_id, stafF_id, checkout_date,return_date)
VALUES
('l1','c1','1010','	123000	','2026-11-01','2026-11-15'),
('l2','c2','1011','123001','2026-11-13','2026-11-27'),
('l3','c3','1012','123002','2026-11-13','2026-11-27'),
('l4','c4','1013','123003','2026-11-01','2026-11-15'),
('l5','c5','1014','123004','2026-11-09','2026-11-23'),
('l6','c6','1015','123005','2026-11-09	','2026-11-23'),
('l7','c7','1016','123006','2026-11-01	','2026-11-15'),
('l8','c8','1017','123007','2026-11-09','2026-11-23'),
('l9','c9','1018','123008','2026-11-09','2026-11-23'),
('l10','c10','1019	','123009','2026-11-01','2026-11-16'),
('l11','c11','1020','123010','2026-11-04','2026-11-18'),
('l12','c12','1021','123011','2026-11-04','2026-11-18'),
('l13','c13','1022','123012','2026-11-05','2026-11-19'),
('l14','c14','1023	','123013','2026-11-01','2026-11-15'),
('l15','c15','1024','123014','2026-11-13','	2026-11-27'),
('l16','c16','1025','123015','2026-11-13','2026-11-27'),
('l17','c17','1026	','123016','2026-11-01','2026-11-15'),
('l18','c18','1027','123017','2026-11-09','	2026-11-23'),
('l19','c19','1028	','123018','2026-11-09','2026-11-12'),
('l20','c20','1029','123019','2026-11-01','2026-11-15'),
('l21','c21','1030','123020','2026-11-09','2026-11-23'),
('l22','c22','1031','123000','2026-11-09','2026-11-23'),
('l23','c23','1032','123001	','2026-11-01','2026-11-16'),
('l24','c24','1033','123002	','2026-11-04','2026-11-18'),
('l25','c25','1034	','123003	','2026-11-04','2026-11-18'),
('l26','c26','1035','123004	','2026-11-05','2026-11-19'),
('l28','c28','1037	','123006','2026-11-13','2026-11-27'),
('l29','c29','1038','123007','	2026-11-13','2026-11-27'),
('l30','c30','1039','123008	','2026-11-01','2026-11-15'),
('l31','c31','1040','123009','	2026-11-09','2026-11-23'),
('l32','c32','1041	','123010','2026-11-09','	2026-11-23'),
('l33','c33','1042','123011','2026-11-01','	2026-11-15'),
('l34','c34	','1043	','123012','2026-11-09	','2026-11-23'),
('l35','c35','1044','123013','	2026-11-09','2026-11-23'),
('l36','c36','1045	','123014','2026-11-01','	2026-11-16'),
('l37','c37','1046','123015','	2026-11-04	','2026-11-18'),
('l38','c38','1047','123016	','2026-11-04','2026-11-18'),
('l39','c39','1048','123017','	2026-11-05','	2026-11-19'),
('l40','c40','1049','123018','	2026-11-13	','2026-11-27');


