USE master;
GO
IF DB_ID(N'UP02Materials') IS NULL CREATE DATABASE [UP02Materials];
GO
USE [UP02Materials];
GO
SET XACT_ABORT ON;
IF OBJECT_ID('dbo.Products') IS NOT NULL THROW 51000, N'База уже заполнена', 1;
BEGIN TRANSACTION;
CREATE TABLE Roles (Id int IDENTITY(1,1) PRIMARY KEY, Name nvarchar(300) NOT NULL UNIQUE);
INSERT INTO Roles VALUES
(N'Администратор'),
(N'Менеджер'),
(N'Клиент');
CREATE TABLE Users (Id int IDENTITY(1,1) PRIMARY KEY, RoleId int NOT NULL REFERENCES Roles(Id), FullName nvarchar(150) NOT NULL, Login nvarchar(150) NOT NULL UNIQUE, Salt char(32) NOT NULL, Digest char(64) NOT NULL);
INSERT INTO Users VALUES
(1, N'Ворсин Петр Евгеньевич', N'94d5ous@gmail.com', N'afe5d46b4d2f2f5aae64a20886374018', N'132070578fe62b3ee7afbd6774496f5747f78164eea443e215017ef9456ab7ee'),
(1, N'Старикова Елена Павловна', N'uth4iz@mail.com', N'69a2d7ec8dfd4f64ffc2a488f4fdcc23', N'faad9ac5da98619d329c9e501b82c11629962f93156468b24d513aadc0b420a0'),
(1, N'Одинцов Серафим Артёмович', N'yzls62@outlook.com', N'9d624a66c88c03496e7caee0f66981d2', N'a78b781f364663be2f82ab56816f1a9290f6e887f88571d8b882ea2e4e4a9009'),
(2, N'Степанов Михаил Артёмович', N'1diph5e@tutanota.com', N'a6565955be2bf5e6aa72ad9fa88045a5', N'8ac2dfd79fccb3d0444219c8f064165f16d9a8600dd6596e3e289db351c029bb'),
(2, N'Ворсин Петр Евгеньевич', N'tjde7c@yahoo.com', N'ccaad87fa9f96bfecbc64661b90123e8', N'd2f30f21c57c80e01f7e780f7add16f4a6d7f5004e1072eccb8936b0014190bc'),
(2, N'Старикова Елена Павловна', N'wpmrc3do@tutanota.com', N'797c5eb9de0a688a2fe66c1ffbd4ef7b', N'14f34553ce2a13ed0c4beef0c152a450fc1330fe87aa23d9596ad196ac8ac33d'),
(3, N'Михайлюк Анна Вячеславовна', N'5d4zbu@tutanota.com', N'25b4846c8e084b611879cda41cdb089a', N'fbdfe829a49639937709a22aba9d36c3df404e299d0e72d593199878dbbf56be'),
(3, N'Ситдикова Елена Анатольевна', N'ptec8ym@yahoo.com', N'3e4e4ab15da5106ddcd3c60fb6d39181', N'5d4d22308b7675c241ceb15634224a032d4b20eb2769366f25aa42b9c1ff45c7'),
(3, N'Никифорова Весения Николаевна', N'1qz4kw@mail.com', N'1c4ec1842af3dd9ecacb27aea7ae0fb2', N'163fd1bea8ad52f346b3dbb1fc5920a5cd1ccabad14ce88d6e07e3d8b14ca6d4'),
(3, N'Сазонов Руслан Германович', N'4np6se@mail.com', N'13b29f93c0ea8ac7807f4d5db409d1fd', N'c0c21e9089568a3be30a68ce0e4eaebe166d6fa4f4015db8ed2d6e61b086ee91');
CREATE TABLE Points (Id int IDENTITY(1,1) PRIMARY KEY, Name nvarchar(300) NOT NULL UNIQUE);
INSERT INTO Points VALUES
(N'420151, г. Лесной, ул. Вишневая, 32'),
(N'125061, г. Лесной, ул. Подгорная, 8'),
(N'630370, г. Лесной, ул. Шоссейная, 24'),
(N'400562, г. Лесной, ул. Зеленая, 32'),
(N'614510, г. Лесной, ул. Маяковского, 47'),
(N'410542, г. Лесной, ул. Светлая, 46'),
(N'620839, г. Лесной, ул. Цветочная, 8'),
(N'443890, г. Лесной, ул. Коммунистическая, 1'),
(N'603379, г. Лесной, ул. Спортивная, 46'),
(N'603721, г. Лесной, ул. Гоголя, 41'),
(N'410172, г. Лесной, ул. Северная, 13'),
(N'614611, г. Лесной, ул. Молодежная, 50'),
(N'454311, г.Лесной, ул. Новая, 19'),
(N'660007, г.Лесной, ул. Октябрьская, 19'),
(N'603036, г. Лесной, ул. Садовая, 4'),
(N'394060, г.Лесной, ул. Фрунзе, 43'),
(N'410661, г. Лесной, ул. Школьная, 50'),
(N'625590, г. Лесной, ул. Коммунистическая, 20'),
(N'625683, г. Лесной, ул. 8 Марта'),
(N'450983, г.Лесной, ул. Комсомольская, 26'),
(N'394782, г. Лесной, ул. Чехова, 3'),
(N'603002, г. Лесной, ул. Дзержинского, 28'),
(N'450558, г. Лесной, ул. Набережная, 30'),
(N'344288, г. Лесной, ул. Чехова, 1'),
(N'614164, г.Лесной,  ул. Степная, 30'),
(N'394242, г. Лесной, ул. Коммунистическая, 43'),
(N'660540, г. Лесной, ул. Солнечная, 25'),
(N'125837, г. Лесной, ул. Шоссейная, 40'),
(N'125703, г. Лесной, ул. Партизанская, 49'),
(N'625283, г. Лесной, ул. Победы, 46'),
(N'614753, г. Лесной, ул. Полевая, 35'),
(N'426030, г. Лесной, ул. Маяковского, 44'),
(N'450375, г. Лесной ул. Клубная, 44'),
(N'625560, г. Лесной, ул. Некрасова, 12'),
(N'630201, г. Лесной, ул. Комсомольская, 17'),
(N'190949, г. Лесной, ул. Мичурина, 26');
CREATE TABLE Makers (Id int IDENTITY(1,1) PRIMARY KEY, Name nvarchar(300) NOT NULL UNIQUE);
INSERT INTO Makers VALUES
(N'М500'),
(N'Изостронг'),
(N'Knauf'),
(N'MixMaster'),
(N'ЛСР'),
(N'ВОЛМА'),
(N'Vinylon'),
(N'Павловский завод'),
(N'Weber'),
(N'Hesler'),
(N'Armero'),
(N'Wenzo Roma'),
(N'KILIMGRIN'),
(N'Исток'),
(N'RUIZ'),
(N'Husqvarna'),
(N'Delta');
CREATE TABLE Suppliers (Id int IDENTITY(1,1) PRIMARY KEY, Name nvarchar(300) NOT NULL UNIQUE);
INSERT INTO Suppliers VALUES
(N'М500'),
(N'Изостронг'),
(N'Knauf'),
(N'MixMaster'),
(N'ЛСР'),
(N'ВОЛМА'),
(N'Vinylon'),
(N'Павловский завод'),
(N'Weber'),
(N'Hesler'),
(N'Armero'),
(N'Wenzo Roma'),
(N'KILIMGRIN'),
(N'Исток'),
(N'RUIZ'),
(N'Husqvarna'),
(N'Delta');
CREATE TABLE Categories (Id int IDENTITY(1,1) PRIMARY KEY, Name nvarchar(300) NOT NULL UNIQUE);
INSERT INTO Categories VALUES
(N'Общестроительные материалы'),
(N'Стеновые и фасадные материалы'),
(N'Сухие строительные смеси и гидроизоляция'),
(N'Ручной инструмент'),
(N'Защита лица, глаз, головы');
CREATE TABLE Products (Id int IDENTITY(1,1) PRIMARY KEY, Sku nvarchar(40) NOT NULL UNIQUE, Name nvarchar(500) NOT NULL,
 Unit nvarchar(30) NOT NULL, Price decimal(12,2) NOT NULL CHECK(Price>=0),
 SupplierId int NOT NULL REFERENCES Suppliers(Id), MakerId int NOT NULL REFERENCES Makers(Id),
 CategoryId int NOT NULL REFERENCES Categories(Id), Discount int NOT NULL CHECK(Discount BETWEEN 0 AND 100),
 Stock int NOT NULL CHECK(Stock>=0), Description nvarchar(max) NOT NULL, Photo nvarchar(255));
INSERT INTO Products VALUES
(N'PMEZMH', N'Цемент', N'шт.', 440, 1, 1, 1, 8, 34, N'Цемент Евроцемент М500 Д0 ЦЕМ I 42,5 50 кг', N'PMEZMH.jpg'),
(N'BPV4MM', N'Пленка техническая', N'шт.', 8, 2, 2, 1, 8, 2, N'Пленка техническая полиэтиленовая Изостронг 60 мк 3 м рукав 1,5 м, пог.м', N'BPV4MM.jpg'),
(N'JVL42J', N'Пленка техническая', N'шт.', 13, 2, 2, 1, 4, 34, N'Пленка техническая полиэтиленовая Изостронг 100 мк 3 м рукав 1,5 м, пог.м', N'JVL42J.jpg'),
(N'F895RB', N'Песок строительный', N'шт.', 102, 3, 3, 1, 6, 7, N'Песок строительный 50 кг', N'F895RB.jpg'),
(N'3XBOTN', N'Керамзит фракция', N'шт.', 110, 4, 4, 1, 5, 21, N'Керамзит фракция 10-20 мм 0,05 куб.м', N'3XBOTN.jpg'),
(N'3L7RCZ', N'Газобетон', N'шт.', 7400, 5, 5, 2, 2, 20, N'Газобетон ЛСР 100х250х625 мм D400', N'3L7RCZ.jpg'),
(N'S72AM3', N'Пазогребневая плита', N'шт.', 500, 6, 6, 2, 5, 35, N'Пазогребневая плита ВОЛМА Гидро 667х500х80 мм полнотелая', N'S72AM3.jpg'),
(N'2G3280', N'Угол наружный', N'шт.', 795, 7, 7, 2, 9, 20, N'Угол наружный Vinylon 3050 мм серо-голубой', N'2G3280.jpg'),
(N'MIO8YV', N'Кирпич', N'шт.', 30, 6, 6, 2, 9, 31, N'Кирпич рядовой Боровичи полнотелый М150 250х120х65 мм 1NF', N'MIO8YV.jpg'),
(N'UER2QD', N'Скоба для пазогребневой плиты', N'шт.', 25, 3, 3, 2, 8, 27, N'Скоба для пазогребневой плиты Knauf С1 120х100 мм', N'UER2QD.jpg'),
(N'ZR70B4', N'Кирпич', N'шт.', 16, 8, 8, 2, 3, 0, N'Кирпич рядовой силикатный Павловский завод полнотелый М200 250х120х65 мм 1NF', NULL),
(N'LPDDM4', N'Штукатурка гипсовая', N'шт.', 500, 3, 3, 3, 6, 38, N'Штукатурка гипсовая Knauf Ротбанд 30 кг', NULL),
(N'LQ48MW', N'Штукатурка гипсовая', N'шт.', 462, 9, 9, 3, 6, 33, N'Штукатурка гипсовая Knauf МП-75 машинная 30 кг', NULL),
(N'O43COU', N'Шпаклевка', N'шт.', 750, 6, 6, 3, 1, 16, N'Шпаклевка полимерная Weber.vetonit LR + для сухих помещений белая 20 кг', NULL),
(N'M26EXW', N'Клей для плитки, керамогранита и камня', N'шт.', 340, 3, 3, 3, 8, 0, N'Клей для плитки, керамогранита и камня Крепс Усиленный серый (класс С1) 25 кг', NULL),
(N'K0YACK', N'Смесь цементно-песчаная', N'шт.', 160, 4, 4, 3, 8, 19, N'Смесь цементно-песчаная (ЦПС) 300 по ТУ MixMaster Универсал 25 кг', NULL),
(N'ASPXSG', N'Ровнитель', N'шт.', 711, 9, 9, 3, 10, 20, N'Ровнитель (наливной пол) финишный Weber.vetonit 4100 самовыравнивающийся высокопрочный 20 кг', NULL),
(N'ZKQ5FF', N'Лезвие для ножа', N'шт.', 65, 10, 10, 4, 6, 6, N'Лезвие для ножа Hesler 18 мм прямое (10 шт.)', NULL),
(N'4WZEOT', N'Лезвие для ножа', N'шт.', 110, 11, 11, 4, 6, 17, N'Лезвие для ножа Armero 18 мм прямое (10 шт.)', NULL),
(N'4JR1HN', N'Шпатель', N'шт.', 26, 10, 10, 4, 6, 7, N'Шпатель малярный 100 мм с пластиковой ручкой', NULL),
(N'Z3XFSP', N'Нож строительный', N'шт.', 63, 10, 10, 4, 8, 5, N'Нож строительный Hesler 18 мм с ломающимся лезвием пластиковый корпус', NULL),
(N'I6MH89', N'Валик', N'шт.', 326, 12, 12, 4, 12, 3, N'Валик Wenzo Roma полиакрил 250 мм ворс 18 мм для красок грунтов и антисептиков на водной основе с рукояткой', NULL),
(N'83M5ME', N'Кисть', N'шт.', 122, 11, 11, 4, 9, 26, N'Кисть плоская смешанная щетина 100х12 мм для красок и антисептиков на водной основе', NULL),
(N'61PGH3', N'Очки защитные', N'шт.', 184, 13, 13, 5, 6, 25, N'Очки защитные Delta Plus KILIMANDJARO (KILIMGRIN) открытые с прозрачными линзами', NULL),
(N'GN6ICZ', N'Каска защитная', N'шт.', 154, 14, 14, 5, 15, 8, N'Каска защитная Исток (КАС001О) оранжевая', NULL),
(N'Z3LO0U', N'Очки защитные', N'шт.', 228, 15, 15, 5, 9, 11, N'Очки защитные Delta Plus RUIZ (RUIZ1VI) закрытые с прозрачными линзами', NULL),
(N'QHNOKR', N'Маска защитная', N'шт.', 251, 14, 14, 5, 2, 22, N'Маска защитная Исток (ЩИТ001) ударопрочная и термостойкая', NULL),
(N'EQ6RKO', N'Подшлемник', N'шт.', 36, 16, 16, 5, 17, 22, N'Подшлемник для каски одноразовый', NULL),
(N'81F1WG', N'Каска защитная', N'шт.', 1500, 17, 17, 5, 2, 13, N'Каска защитная Delta Plus BASEBALL DIAMOND V UP (DIAM5UPBCFLBS) белая', NULL),
(N'0YGHZ7', N'Очки защитные', N'шт.', 700, 16, 16, 5, 9, 36, N'Очки защитные Husqvarna Clear (5449638-01) открытые с прозрачными линзами', NULL);
CREATE TABLE Statuses (Id int IDENTITY(1,1) PRIMARY KEY, Name nvarchar(300) NOT NULL UNIQUE);
INSERT INTO Statuses VALUES
(N'Новый'),
(N'В обработке'),
(N'Готов к выдаче'),
(N'Завершен'),
(N'Отменён');
CREATE TABLE Orders (Id int IDENTITY(1,1) PRIMARY KEY, UserId int NOT NULL REFERENCES Users(Id), PointId int NOT NULL REFERENCES Points(Id),
 Placed date NOT NULL, Delivery date NOT NULL, Code int NOT NULL, StatusId int NOT NULL REFERENCES Statuses(Id), CHECK(Delivery>=Placed));
INSERT INTO Orders VALUES
(7, 1, N'20250227', N'20250420', 901, 4),
(8, 11, N'20240928', N'20250421', 902, 4),
(9, 2, N'20250321', N'20250422', 903, 4),
(10, 11, N'20250220', N'20250423', 904, 4),
(7, 2, N'20250317', N'20250424', 905, 4),
(8, 15, N'20250301', N'20250425', 906, 4),
(9, 3, N'20250228', N'20250426', 907, 4),
(10, 19, N'20250331', N'20250427', 908, 1),
(9, 5, N'20250402', N'20250428', 909, 1),
(10, 19, N'20250403', N'20250429', 910, 1);
CREATE TABLE Items (OrderId int NOT NULL REFERENCES Orders(Id) ON DELETE CASCADE,
 ProductId int NOT NULL REFERENCES Products(Id), Quantity int NOT NULL CHECK(Quantity>0),
 PRIMARY KEY(OrderId,ProductId));
INSERT INTO Items VALUES
(1, 1, 2),
(1, 2, 2),
(2, 3, 1),
(2, 4, 1),
(3, 5, 10),
(3, 6, 10),
(4, 7, 5),
(4, 8, 4),
(5, 9, 2),
(5, 10, 2),
(6, 11, 1),
(6, 12, 1),
(7, 13, 10),
(7, 14, 10),
(8, 15, 5),
(8, 16, 4),
(9, 17, 5),
(9, 18, 1),
(10, 19, 5),
(10, 20, 5);
COMMIT;