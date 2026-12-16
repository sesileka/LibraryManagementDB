-- ===============================================
-- Library Management DB 
-- ===============================================

DROP DATABASE IF EXISTS LibraryManagementDB;
CREATE DATABASE LibraryManagementDB;
USE LibraryManagementDB;

-- ===============================================
-- 1. PUBLISHER
-- ===============================================
CREATE TABLE publisher (
    publisher_id INT AUTO_INCREMENT PRIMARY KEY,
    publisher VARCHAR(100) NOT NULL UNIQUE
);

INSERT INTO publisher (publisher) VALUES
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
    ('HarperCollins'),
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
-- 2. BOOK
-- ===============================================
CREATE TABLE book (
    book_id INT PRIMARY KEY,
    book_title VARCHAR(150) NOT NULL,
    book_author VARCHAR(100) NOT NULL,
    book_format VARCHAR(45) NOT NULL DEFAULT 'Print',
    publication_date INT,
    publisher_id INT NOT NULL,
    genre VARCHAR(60),
    language VARCHAR(45),
    identifier_isbn VARCHAR(45),
    CONSTRAINT fk_book_publisher
        FOREIGN KEY (publisher_id) REFERENCES publisher (publisher_id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
);

INSERT INTO book (book_id, book_title, book_author, book_format, publication_date, publisher_id, genre, language, identifier_isbn) VALUES
    (1, 'Twilight', 'Meyer, Stephanie', 'Hardcover', 2008, 5, 'Young Adult Fiction', 'English', '9.78032E+12'),
    (2, 'The Hunger Games', 'Collins, Suzanne', 'Hardcover', 2008, 1, 'Dystopian Fiction', 'English', '9.78141E+12'),
    (3, 'The Lightning Thief', 'Riordan, Rick', 'Paperback', 2005, 2, 'Fantasy', 'English', '9.78148E+12'),
    (4, 'The Sea of Monsters', 'Riordan, Rick', 'Paperback', 2006, 2, 'Fantasy', 'English', '9.78142E+12'),
    (5, 'The Titans Curse', 'Riordan, Rick', 'Paperback', 2007, 3, 'Fantasy', 'English', '9.78142E+12'),
    (6, 'The Battle of the Labyrinth', 'Riordan, Rick', 'Paperback', 2008, 4, 'Fantasy', 'English', '9.78142E+12'),
    (7, 'The Last Olympian', 'Riordan, Rick', 'Paperback', 2009, 2, 'Fantasy', 'English', '9.78142E+12'),
    (8, 'Make Believe: On Telling Stories to Children', 'Barnett, Mac', 'Hardcover', 2026, 5, 'Essay', 'English', '9.78032E+12'),
    (9, 'Noor', 'Okorafor, Nnedi', 'Paperback', 2021, 6, 'Science Fiction', 'English', '9.78076E+12'),
    (10, 'Big Swiss', 'Beagin, Jen', 'Hardcover', 2023, 7, 'Literary Fiction', 'English', '9.78198E+12'),
    (11, 'Parable of the Sower', 'Butler, Octavia', 'Paperback', 1993, 8, 'Dystopian Fiction', 'English', '9.78154E+12'),
    (12, 'American Bulk: Essays on Excess', 'Mester, Emily', 'Paperback', 2025, 9, 'Essay', 'English', '9.78132E+12'),
    (13, 'Stone Butch Blues', 'Feinberg, Leslie', 'Paperback', 1993, 10, 'LGBTQ+ Fiction', 'English', '9.78156E+12'),
    (14, 'Kindred', 'Butler, Octavia', 'Paperback', 1979, 11, 'Science Fiction', 'English', '9.78081E+12'),
    (15, 'Vampires of El Norte', 'Canas, Isabel', 'Hardcover', 2023, 12, 'Historical Fiction', 'English', '9.78059E+12'),
    (16, 'Vampiros en El Norte', 'Canas, Isabel', 'Paperback', 2024, 13, 'Historical Fiction', 'Spanish', '9.79889E+12'),
    (17, 'Liliths brood: the Xenogenesis triology', 'Butler, Octavia', 'Hardcover', 2005, 14, 'Science Fiction', 'English', '9.7816E+12'),
    (18, 'The girl with a thousand faces', 'Dean, Sunyi', 'Hardcover', 2026, 15, 'Fantasy', 'English', '9.78125E+12'),
    (19, 'One Message Remains', 'Mohamed, Premee', 'Paperback', 2025, 16, 'Speculative Fiction', 'English', '9.79889E+12'),
    (20, 'Braiding Sweetgrass', 'Kimmerer, Robin Wall', 'Paperback', 2013, 17, 'Non-fiction', 'English', '9.78157E+12'),
    (21, 'Children of Blood and Bone', 'Adeyemi, Tomi', 'Hardcover', 2018, 18, 'Fantasy', 'English', '9.78125E+12'),
    (22, 'Children of Virtue and Vengeance', 'Adeyemi, Tomi', 'Hardcover', 2019, 18, 'Fantasy', 'English', '9.78125E+12'),
    (23, 'Children of Anguish and Anarchy', 'Adeyemi, Tomi', 'Hardcover', 2024, 18, 'Fantasy', 'English', '9.78125E+12'),
    (24, 'All About Love', 'hooks, bell', 'Paperback', 2018, 19, 'Non-fiction', 'English', '9.78006E+12'),
    (25, 'The Bone Thief', 'Lillie, Vanessa', 'Hardcover', 2025, 20, 'Thriller', 'English', '9.78059E+12'),
    (26, 'Blood Sisters', 'Lillie, Vanessa', 'Paperback', 2023, 20, 'Thriller', 'English', '9.78059E+12'),
    (27, 'Sense and Sensibility', 'Austen, Jane', 'Paperback', 1992, 21, 'Romance', 'English', 'ocm07322260'),
    (28, 'Where the Sidewalk Ends', 'Silverstein, Shel', 'Hardcover', 2004, 22, 'Childrens Poetry', 'English', '9.78006E+12'),
    (29, 'The Giving Tree', 'Silverstein, Shel', 'Hardcover', 1964, 22, 'Childrens Poetry', 'English', '9.78006E+12'),
    (30, 'A Light in the Attic', 'Silverstein, Shel', 'Hardcover', 2009, 23, 'Childrens Poetry', 'English', '9.78006E+12'),
    (31, 'The Perks of Being a Wallflower', 'Chbosky, Stephen', 'Paperback', 1999, 24, 'Young Adult Fiction', 'English', '9.78067E+12'),
    (32, 'The River That Made Seattle', 'Cummings, B.J', 'Paperback', 2020, 25, 'Non-fiction', 'English', '9.7803E+12'),
    (33, 'The Hanford Plaintiffs: Voices from the Fight for Atomic Justice', 'Pritikin, Trisha', 'Paperback', 2020, 26, 'Non-fiction', 'English', '9.7807E+12'),
    (34, 'Binti', 'Okorafor, Nnedi', 'Paperback', 2018, 27, 'Science Fiction', 'English', '9.78125E+12'),
    (35, 'Gotico', 'Moreno-Garcia, Silvia', 'Paperback', 2021, 28, 'Horror', 'Spanish', '9.78607E+12'),
    (36, 'El embrujo', 'Moreno-Garcia, Silvia', 'Hardcover', 2026, 28, 'Horror', 'Spanish', '9.78607E+12'),
    (37, 'Plastic Inc.', 'Gardiner, Beth', 'Hardcover', 2026, 29, 'Non-fiction', 'English', '9.78059E+12'),
    (38, 'No Human Involved', 'Neely, Cheryl L.', 'Paperback', 2025, 30, 'Non-fiction', 'English', '9.78081E+12'),
    (39, 'The Dream Hotel', 'Lalami, Laila', 'Hardcover', 2025, 31, 'Dystopian Fiction', 'English', '9.78059E+12'),
    (40, 'Belonging: A Culture of Place', 'hooks, bell', 'Paperback', 2008, 32, 'Essay', 'English', '9.78042E+12');

-- ===============================================
-- 3. STUDENTS
-- ===============================================
CREATE TABLE students (
    student_id INT PRIMARY KEY,
    first_name VARCHAR(60) NOT NULL,
    last_name VARCHAR(60) NOT NULL,
    email VARCHAR(100) UNIQUE
);

INSERT INTO students (student_id, first_name, last_name, email) VALUES
    (1010, 'Abel', 'Tesfaye', 'abel.tesfaye@seattlecolleges.edu'),
    (1011, 'Ayo', 'Edebiri', 'ayo.edebri@seattlescolleges.edu'),
    (1012, 'Rachel', 'Sennott', 'rachel.sennott@seattlecolleges.edu'),
    (1013, 'Ruby', 'Cruz', 'ruby.cruz@seattlecolleges.edu'),
    (1014, 'Havana', 'Liu', 'havana.liu@seattlecolleges.edu'),
    (1015, 'Kaia', 'Gerber', 'kaia.gerber@seattlecolleges.edu'),
    (1016, 'Marshawn', 'Lynch', 'marshawn.lynch@seattlecolleges.edu'),
    (1017, 'Zamani', 'Wilder', 'zamani.wilder@seattlecolleges.edu'),
    (1018, 'Lucia', 'Borges', 'lucia.borges@seattlecolleges.edu'),
    (1019, 'Macario', 'Valdes', 'macario.valdes@seattlecolleges.edu'),
    (1020, 'Michel', 'Brown', 'michel.brown@seattlecolleges.edu'),
    (1021, 'Angelique', 'Boyer', 'angelique.boyer@seattlecolleges.edu'),
    (1022, 'Alejandro', 'Nones', 'alejandro.nones@seattlecolleges.edu'),
    (1023, 'Arturo', 'Barba', 'arturo.barba@seattlecolleges.edu'),
    (1024, 'Beltran', 'Camacho', 'beltran.camacho@seattlecolleges.edu'),
    (1025, 'Macarena', 'Achaga', 'macarena.achaga@seattlecolleges.edu'),
    (1026, 'Valentina', 'Carvajal', 'valentina.carvajal@seattlecolleges.edu'),
    (1027, 'Claudia', 'Martin', 'claudia.martin@seattlecolleges.edu'),
    (1028, 'Eva', 'Carvajal', 'eva.carvajal@seattlecolleges.edu'),
    (1029, 'Lupita', 'Valdes', 'lupita.valdes@seattlecolleges.edu'),
    (1030, 'Gonzalo', 'Pena', 'gonzalo.pena@seattlecolleges.edu'),
    (1031, 'Barbara', 'Lopez', 'barbara.lopez@seattlecolleges.edu'),
    (1032, 'Cayetano', 'Aramburo', 'cayetano.aramburo@seattlecolleges.edu'),
    (1033, 'Mateo', 'Luna', 'mateo.luna@seattlecolleges.edu'),
    (1034, 'Nestor', 'Rodulfo', 'nestor.rodulfo@seattlecolleges.edu'),
    (1035, 'Marta', 'Zamora', 'marta.zamora@seattlecolleges.edu'),
    (1036, 'Lupita', 'Nyongo', 'lupita.nyongo@seattlecolleges.edu'),
    (1037, 'Winston', 'Duke', 'winston.duke@seattlecolleges.edu'),
    (1038, 'Elizabeth', 'Moss', 'elizabeth.moss@seattlecolleges.edu'),
    (1039, 'Tim', 'Heidecker', 'tim.heidecker@seattlecolleges.edu'),
    (1040, 'Shahadi', 'Wright Joseph', 'shahadi.wrightjoseph@seattlecolleges.edu'),
    (1041, 'Yahya', 'Abdul-Mateen', 'yahra.abdulmateen@seattlecolleges.edu'),
    (1042, 'Issa', 'Rae', 'issa.rae@seattlecolleges.edu'),
    (1043, 'Yvonne', 'Orji', 'yvonne.orji@seattlecolleges.edu'),
    (1044, 'Jay', 'Ellis', 'jay.ellis@seattlecolleges.edu'),
    (1045, 'Natasha', 'Rothwell', 'natasha.rothwell@seattlecolleges.edu'),
    (1046, 'Amanda', 'Seales', 'amanda.seales@seattlecolleges.edu'),
    (1047, 'Veronica', 'Ngo', 'veronica.ngo@seattlecolleges.edu'),
    (1048, 'Kieu', 'Chinh', 'kieu.chinh@seattlecolleges.edu'),
    (1049, 'Ke Huy', 'Quan', 'kehuy.quan@seattlecolleges.edu');

-- ===============================================
-- 4. STAFF
-- ===============================================
CREATE TABLE staff (
    staff_id INT PRIMARY KEY,
    email VARCHAR(100) UNIQUE,
    first_name VARCHAR(60) NOT NULL,
    last_name VARCHAR(60) NOT NULL
);

INSERT INTO staff (staff_id, first_name, last_name, email) VALUES
    (123000, 'Nina', 'Dobrev', 'staff.123000@seattlecolleges.edu'),
    (123001, 'Paul', 'Wesley', 'staff.123001@seattlecolleges.edu'),
    (123002, 'Ian', 'Somerhalder', 'staff.123002@seattlecolleges.edu'),
    (123003, 'Kat', 'Graham', 'staff.123003@seattlecolleges.edu'),
    (123004, 'Candice', 'King', 'staff.123004@seattlecolleges.edu'),
    (123005, 'Zach', 'Roerig', 'staff.123005@seattlecolleges.edu'),
    (123006, 'Michael', 'Trevino', 'staff.123006@seattlecolleges.edu'),
    (123007, 'Steven', 'McQueen', 'staff.123007@seattlecolleges.edu'),
    (123008, 'Matthew', 'Davis', 'staff.123008@seattlecolleges.edu'),
    (123009, 'Michael', 'Malarkey', 'staff.123009@seattlecolleges.edu'),
    (123010, 'Joseph', 'Morgan', 'staff.123010@seattlecolleges.edu'),
    (123011, 'Marguerite', 'MacIntyre', 'staff.123011@seattlecolleges.edu'),
    (123012, 'Sara', 'Canning', 'staff.123012@seattlecolleges.edu'),
    (123013, 'Claire', 'Holt', 'staff.123013@seattlecolleges.edu'),
    (123014, 'Susan', 'Walters', 'staff.123014@seattlecolleges.edu'),
    (123015, 'Daniel', 'Gillies', 'staff.123015@seattlecolleges.edu'),
    (123016, 'Kristina', 'Bogic', 'staff.123016@seattlecolleges.edu'),
    (123017, 'Geena', 'Meszaros', 'staff.123017@seattlecolleges.edu'),
    (123018, 'Sara', 'Boustany', 'staff.123018@seattlecolleges.edu'),
    (123019, 'Elise', 'Zakaria', 'staff.123019@seattlecolleges.edu'),
    (123020, 'Leo', 'Anderson', 'staff.123020@seattlecolleges.edu');

-- ===============================================
-- 5. BOOKCOPIES
-- ===============================================
CREATE TABLE bookcopies (
    copy_id VARCHAR(45) PRIMARY KEY,
    book_copies INT NOT NULL,
    book_condition VARCHAR(45) NOT NULL DEFAULT 'okay',
    barcode VARCHAR(45) NOT NULL UNIQUE,
    CONSTRAINT fk_bookcopies_book
        FOREIGN KEY (book_copies) REFERENCES book (book_id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
);

INSERT INTO bookcopies (copy_id, book_copies, book_condition, barcode) VALUES
    ('c1', 3, 'poor', 'abc-abc-123'),
    ('c2', 3, 'excellent', 'abc-abc-124'),
    ('c3', 3, 'excellent', 'abc-abc-125'),
    ('c4', 3, 'poor', 'abc-abc-126'),
    ('c5', 3, 'okay', 'abc-abc-127'),
    ('c6', 3, 'okay', 'abc-abc-128'),
    ('c7', 3, 'okay', 'abc-abc-129'),
    ('c8', 3, 'okay', 'abc-abc-130'),
    ('c9', 3, 'poor', 'abc-abc-131'),
    ('c10', 3, 'excellent', 'abc-abc-132'),
    ('c11', 3, 'excellent', 'abc-abc-133'),
    ('c12', 3, 'poor', 'abc-abc-134'),
    ('c13', 3, 'okay', 'abc-abc-135'),
    ('c14', 3, 'okay', 'abc-abc-136'),
    ('c15', 3, 'okay', 'abc-abc-137'),
    ('c16', 3, 'okay', 'abc-abc-138'),
    ('c17', 3, 'poor', 'abc-abc-139'),
    ('c18', 3, 'excellent', 'abc-abc-140'),
    ('c19', 3, 'excellent', 'abc-abc-141'),
    ('c20', 3, 'poor', 'abc-abc-142'),
    ('c21', 3, 'okay', 'abc-abc-143'),
    ('c22', 3, 'okay', 'abc-abc-144'),
    ('c23', 3, 'okay', 'abc-abc-145'),
    ('c24', 3, 'okay', 'abc-abc-146'),
    ('c25', 3, 'poor', 'abc-abc-147'),
    ('c26', 3, 'excellent', 'abc-abc-148'),
    ('c27', 3, 'excellent', 'abc-abc-149'),
    ('c28', 3, 'poor', 'abc-abc-150'),
    ('c29', 3, 'okay', 'abc-abc-151'),
    ('c30', 3, 'okay', 'abc-abc-152'),
    ('c31', 3, 'okay', 'abc-abc-153'),
    ('c32', 3, 'okay', 'abc-abc-154'),
    ('c33', 3, 'poor', 'abc-abc-155'),
    ('c34', 3, 'excellent', 'abc-abc-156'),
    ('c35', 3, 'excellent', 'abc-abc-157'),
    ('c36', 3, 'poor', 'abc-abc-158'),
    ('c37', 3, 'okay', 'abc-abc-159'),
    ('c38', 3, 'okay', 'abc-abc-160'),
    ('c39', 3, 'okay', 'abc-abc-161'),
    ('c40', 3, 'okay', 'abc-abc-162');

-- ===============================================
-- 6. RESERVATIONS
-- ===============================================
CREATE TABLE reservations (
    reservation_id VARCHAR(10) PRIMARY KEY,
    book_id INT NOT NULL,
    student_id INT NOT NULL,
    reservation_status VARCHAR(45),
    reservation_date DATE,
    CONSTRAINT fk_reservations_book
        FOREIGN KEY (book_id) REFERENCES book (book_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    CONSTRAINT fk_reservations_student
        FOREIGN KEY (student_id) REFERENCES students (student_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

INSERT INTO reservations (reservation_id, book_id, student_id, reservation_status, reservation_date) VALUES
    ('r1', 1, 1010, 'overdue', '2026-11-01'),
    ('r2', 3, 1011, NULL, '2026-11-13'),
    ('r3', 5, 1012, NULL, '2026-11-13'),
    ('r4', 6, 1013, 'overdue', '2026-11-01'),
    ('r5', 7, 1014, NULL, '2026-11-09'),
    ('r6', 8, 1015, NULL, '2026-11-09'),
    ('r7', 31, 1016, 'overdue', '2026-11-01'),
    ('r8', 32, 1017, NULL, '2026-11-09'),
    ('r10', 34, 1019, 'overdue', '2026-11-01'),
    ('r11', 39, 1020, NULL, '2026-11-04'),
    ('r12', 40, 1021, NULL, '2026-11-04'),
    ('r13', 37, 1022, NULL, '2026-11-05'),
    ('r14', 37, 1023, 'overdue', '2026-11-01'),
    ('r15', 2, 1024, NULL, '2026-11-13'),
    ('r16', 2, 1025, NULL, '2026-11-13'),
    ('r17', 2, 1026, 'overdue', '2026-11-01'),
    ('r18', 22, 1027, NULL, '2026-11-09'),
    ('r19', 22, 1028, NULL, '2026-11-09'),
    ('r20', 22, 1029, 'overdue', '2026-11-01'),
    ('r21', 21, 1030, NULL, '2026-11-09'),
    ('r22', 21, 1031, NULL, '2026-11-09'),
    ('r23', 21, 1032, 'overdue', '2026-11-01'),
    ('r24', 20, 1033, NULL, '2026-11-04'),
    ('r25', 20, 1034, NULL, '2026-11-04'),
    ('r26', 20, 1035, NULL, '2026-11-05'),
    ('r27', 6, 1036, 'overdue', '2026-11-01'),
    ('r28', 6, 1037, NULL, '2026-11-13'),
    ('r29', 6, 1038, NULL, '2026-11-13'),
    ('r30', 39, 1039, 'overdue', '2026-11-01'),
    ('r31', 39, 1040, NULL, '2026-11-09'),
    ('r32', 39, 1041, NULL, '2026-11-09'),
    ('r33', 40, 1042, 'overdue', '2026-11-01'),
    ('r34', 40, 1043, NULL, '2026-11-09'),
    ('r35', 40, 1044, NULL, '2026-11-09'),
    ('r36', 7, 1045, 'overdue', '2026-11-01'),
    ('r37', 7, 1046, NULL, '2026-11-04'),
    ('r38', 7, 1047, NULL, '2026-11-04'),
    ('r39', 7, 1048, NULL, '2026-11-05'),
    ('r40', 7, 1049, NULL, '2026-11-13');

-- ===============================================
-- 7. LOANS
-- ===============================================
CREATE TABLE loans (
    loan_id VARCHAR(45) PRIMARY KEY,
    copy_id VARCHAR(45) NOT NULL,
    student_id INT NOT NULL,
    staff_id INT NOT NULL,
    checkout_date DATE NOT NULL,
    return_date DATE NULL,
    CONSTRAINT fk_loans_copy
        FOREIGN KEY (copy_id) REFERENCES bookcopies (copy_id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,
    CONSTRAINT fk_loans_student
        FOREIGN KEY (student_id) REFERENCES students (student_id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,
    CONSTRAINT fk_loans_staff
        FOREIGN KEY (staff_id) REFERENCES staff (staff_id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,
    CONSTRAINT chk_loans_dates
        CHECK (return_date IS NULL OR return_date >= checkout_date)
);

INSERT INTO loans (loan_id, copy_id, student_id, staff_id, checkout_date, return_date) VALUES
    ('l1', 'c1', 1010, 123000, '2026-11-01', '2026-11-15'),
    ('l2', 'c2', 1011, 123001, '2026-11-13', '2026-11-27'),
    ('l3', 'c3', 1012, 123002, '2026-11-13', '2026-11-27'),
    ('l4', 'c4', 1013, 123003, '2026-11-01', '2026-11-15'),
    ('l5', 'c5', 1014, 123004, '2026-11-09', '2026-11-23'),
    ('l6', 'c6', 1015, 123005, '2026-11-09', '2026-11-23'),
    ('l7', 'c7', 1016, 123006, '2026-11-01', '2026-11-15'),
    ('l8', 'c8', 1017, 123007, '2026-11-09', '2026-11-23'),
    ('l9', 'c9', 1018, 123008, '2026-11-09', '2026-11-23'),
    ('l10', 'c10', 1019, 123009, '2026-11-01', '2026-11-16'),
    ('l11', 'c11', 1020, 123010, '2026-11-04', '2026-11-18'),
    ('l12', 'c12', 1021, 123011, '2026-11-04', '2026-11-18'),
    ('l13', 'c13', 1022, 123012, '2026-11-05', '2026-11-19'),
    ('l14', 'c14', 1023, 123013, '2026-11-01', '2026-11-15'),
    ('l15', 'c15', 1024, 123014, '2026-11-13', '2026-11-27'),
    ('l16', 'c16', 1025, 123015, '2026-11-13', '2026-11-27'),
    ('l17', 'c17', 1026, 123016, '2026-11-01', '2026-11-15'),
    ('l18', 'c18', 1027, 123017, '2026-11-09', '2026-11-23'),
    ('l19', 'c19', 1028, 123018, '2026-11-09', '2026-11-12'),
    ('l20', 'c20', 1029, 123019, '2026-11-01', '2026-11-15'),
    ('l21', 'c21', 1030, 123020, '2026-11-09', '2026-11-23'),
    ('l22', 'c22', 1031, 123000, '2026-11-09', '2026-11-23'),
    ('l23', 'c23', 1032, 123001, '2026-11-01', '2026-11-16'),
    ('l24', 'c24', 1033, 123002, '2026-11-04', '2026-11-18'),
    ('l25', 'c25', 1034, 123003, '2026-11-04', '2026-11-18'),
    ('l26', 'c26', 1035, 123004, '2026-11-05', '2026-11-19'),
    ('l28', 'c28', 1037, 123006, '2026-11-13', '2026-11-27'),
    ('l29', 'c29', 1038, 123007, '2026-11-13', '2026-11-27'),
    ('l30', 'c30', 1039, 123008, '2026-11-01', '2026-11-15'),
    ('l31', 'c31', 1040, 123009, '2026-11-09', '2026-11-23'),
    ('l32', 'c32', 1041, 123010, '2026-11-09', '2026-11-23'),
    ('l33', 'c33', 1042, 123011, '2026-11-01', '2026-11-15'),
    ('l34', 'c34', 1043, 123012, '2026-11-09', '2026-11-23'),
    ('l35', 'c35', 1044, 123013, '2026-11-09', '2026-11-23'),
    ('l36', 'c36', 1045, 123014, '2026-11-01', '2026-11-16'),
    ('l37', 'c37', 1046, 123015, '2026-11-04', '2026-11-18'),
    ('l38', 'c38', 1047, 123016, '2026-11-04', NULL),
    ('l39', 'c39', 1048, 123017, '2026-11-05', NULL),
    ('l40', 'c40', 1049, 123018, '2026-11-13', NULL);

-- ===============================================
-- 8. INDEXES
-- ===============================================
CREATE INDEX idx_book_publisher ON book (publisher_id);
CREATE INDEX idx_bookcopies_book ON bookcopies (book_copies);
CREATE INDEX idx_reservations_book_student ON reservations (book_id, student_id);
CREATE INDEX idx_loans_student ON loans (student_id);
CREATE INDEX idx_loans_copy ON loans (copy_id);
CREATE INDEX idx_loans_staff ON loans (staff_id);

-- ===============================================
-- 9. SAMPLE QUERIES 
-- ===============================================

-- Query 1: Which books are available right now?
SELECT
    b.book_id,
    b.book_title,
    b.book_author,
    COUNT(DISTINCT bc.copy_id) AS total_copies,
    COUNT(DISTINCT CASE WHEN l.loan_id IS NOT NULL AND l.return_date IS NULL THEN bc.copy_id END) AS currently_borrowed_copies,
    COUNT(DISTINCT bc.copy_id)
        - COUNT(DISTINCT CASE WHEN l.loan_id IS NOT NULL AND l.return_date IS NULL THEN bc.copy_id END) AS available_copies
FROM book b
LEFT JOIN bookcopies bc ON b.book_id = bc.book_copies
LEFT JOIN loans l ON bc.copy_id = l.copy_id
GROUP BY b.book_id, b.book_title, b.book_author
ORDER BY available_copies DESC, b.book_title;

-- Query 2: Which books have not been returned yet?
SELECT
    l.loan_id,
    b.book_id,
    b.book_title,
    bc.copy_id,
    bc.barcode,
    s.student_id,
    CONCAT(s.first_name, ' ', s.last_name) AS student_name,
    s.email AS student_email,
    l.checkout_date,
    l.return_date
FROM loans l
JOIN bookcopies bc ON l.copy_id = bc.copy_id
JOIN book b ON bc.book_copies = b.book_id
JOIN students s ON l.student_id = s.student_id
WHERE l.return_date IS NULL
ORDER BY l.checkout_date ASC, l.loan_id;

-- Query 3: Which books are borrowed the most?
SELECT
    b.book_id,
    b.book_title,
    b.book_author,
    COUNT(l.loan_id) AS times_borrowed
FROM book b
LEFT JOIN bookcopies bc ON b.book_id = bc.book_copies
LEFT JOIN loans l ON bc.copy_id = l.copy_id
GROUP BY b.book_id, b.book_title, b.book_author
ORDER BY times_borrowed DESC, b.book_title;

-- Query 4: What is the status of each reservation?
SELECT
    r.reservation_id,
    r.reservation_date,
    COALESCE(r.reservation_status, 'pending') AS reservation_status,
    s.student_id,
    CONCAT(s.first_name, ' ', s.last_name) AS student_name,
    s.email AS student_email,
    b.book_id,
    b.book_title
FROM reservations r
JOIN students s ON r.student_id = s.student_id
JOIN book b ON r.book_id = b.book_id
ORDER BY r.reservation_date DESC, r.reservation_id;

-- ===============================================
-- 10. VIEWS (ActiveLoansView + Catalog Overview View)
-- ===============================================

-- View 1: ActiveLoansView (4 tables: Loans, BookCopies, Book, Students)
CREATE OR REPLACE VIEW ActiveLoansView AS
SELECT
    l.loan_id,
    b.book_id,
    b.book_title,
    b.identifier_isbn,
    bc.copy_id,
    bc.barcode,
    bc.book_condition,
    s.student_id,
    CONCAT(s.first_name, ' ', s.last_name) AS borrower_name,
    s.email AS borrower_email,
    l.checkout_date,
    l.return_date
FROM loans l
JOIN bookcopies bc ON l.copy_id = bc.copy_id
JOIN book b ON bc.book_copies = b.book_id
JOIN students s ON l.student_id = s.student_id
WHERE l.return_date IS NULL;

-- View 2: Book availability & loan summary view
CREATE OR REPLACE VIEW v_book_availability_summary AS
SELECT
    b.book_id,
    b.book_title,
    b.book_author,
    COUNT(DISTINCT bc.copy_id) AS total_copies,
    COUNT(DISTINCT CASE WHEN l.loan_id IS NOT NULL AND l.return_date IS NULL THEN bc.copy_id END) AS active_loans,
    COUNT(DISTINCT bc.copy_id)
        - COUNT(DISTINCT CASE WHEN l.loan_id IS NOT NULL AND l.return_date IS NULL THEN bc.copy_id END) AS available_copies
FROM book b
LEFT JOIN bookcopies bc ON b.book_id = bc.book_copies
LEFT JOIN loans l ON bc.copy_id = l.copy_id
GROUP BY b.book_id, b.book_title, b.book_author;
