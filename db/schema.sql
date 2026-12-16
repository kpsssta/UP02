USE master;
GO
IF DB_ID(N'UP02Toys') IS NULL CREATE DATABASE [UP02Toys];
GO
USE [UP02Toys];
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
(1, N'Ворсин Петр Евгеньевич', N'94d5ous@gmail.com', N'ed2ecc7a89bd7ae2643845be1de96bcd', N'7596c83a423922bed51e56d704b077daf39501cc6a615a6fd2ae90516bbdacf7'),
(1, N'Старикова Елена Павловна', N'uth4iz@mail.com', N'13e5e79013ec50ea67e05d6fe51795f1', N'a671b515c57724371ab298c86e4c3ac40d5675d85e1bcff1a51038cb231b79f2'),
(1, N'Одинцов Серафим Артёмович', N'yzls62@outlook.com', N'99c5c50ae1af58fceac4e9a5e643554f', N'b6e9412e193e5d6996e5a3824359371a7228441008567be14a9cb1fbb077d7e8'),
(2, N'Михайлюк Анна Вячеславовна', N'1diph5e@tutanota.com', N'35ca76d1fea351fe3c87705bed1e1f3e', N'2a7a39d017255e67dc0f9ce2e24dfa0679d1895c39705f40454da208e3fdd4eb'),
(2, N'Ситдикова Елена Анатольевна', N'tjde7c@yahoo.com', N'b6fda031fb2ac6ab66e082baf9fa9492', N'550f4f0f803db09d6b1357a3e70adfa10d802c75d8433ed629a476361b41f717'),
(2, N'Никифорова Весения Николаевна', N'wpmrc3do@tutanota.com', N'd330f88db1a97a816810f9db5d9d2b68', N'7b29694ddf8a1afd8f40bc29205e2780863ce10ca858347b620f1f448b636952'),
(3, N'Степанов Михаил Артёмович', N'5d4zbu@tutanota.com', N'97b533ac896d4b5f5cb71865c701690f', N'f47e8250e92aae6bd2f4718c29e286298d69e9264eb214f553a4b5f8b26c1440'),
(3, N'Ворсин Петр Евгеньевич', N'ptec8ym@yahoo.com', N'828e7c557cfc3bad3121b18c39e5ca6f', N'fb86c4d8b66aeebe05ff7d1236acb4527c34f182e0d06d13b4892653d5ba8325'),
(3, N'Старикова Елена Павловна', N'1qz4kw@mail.com', N'a83966dea553b795164f81873b41304b', N'b0b73b8005d41d5b6678bda17d47d937d0b0a6d8b9180ba7ece5dd721ea26b65'),
(3, N'Сазонов Руслан Германович', N'4np6se@mail.com', N'b21a8646260e89197e134d92015a1934', N'6a294aa3be1bbef3a14a118fc59b8eac3a7375053b8b78f2a1655299b37d38d1');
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
(N'ABSпластик'),
(N'BambiniFelici'),
(N'Junion');
CREATE TABLE Suppliers (Id int IDENTITY(1,1) PRIMARY KEY, Name nvarchar(300) NOT NULL UNIQUE);
INSERT INTO Suppliers VALUES
(N'Pikeshop'),
(N'Playbig'),
(N'Knauf'),
(N'CHILITOY'),
(N'Vinylon');
CREATE TABLE Categories (Id int IDENTITY(1,1) PRIMARY KEY, Name nvarchar(300) NOT NULL UNIQUE);
INSERT INTO Categories VALUES
(N'Игровой набор'),
(N'Конструктор'),
(N'Детский музыкальный инструмент'),
(N'Машинка');
CREATE TABLE Products (Id int IDENTITY(1,1) PRIMARY KEY, Sku nvarchar(40) NOT NULL UNIQUE, Name nvarchar(500) NOT NULL,
 Unit nvarchar(30) NOT NULL, Price decimal(12,2) NOT NULL CHECK(Price>=0),
 SupplierId int NOT NULL REFERENCES Suppliers(Id), MakerId int NOT NULL REFERENCES Makers(Id),
 CategoryId int NOT NULL REFERENCES Categories(Id), Discount int NOT NULL CHECK(Discount BETWEEN 0 AND 100),
 Stock int NOT NULL CHECK(Stock>=0), Description nvarchar(max) NOT NULL, Photo nvarchar(255));
INSERT INTO Products VALUES
(N'PMEZMH', N'Детский игровой набор машинок Щенячий патруль / Dogs mini . 9 героев + 9 инерфионных машинок', N'шт.', 1414, 1, 1, 1, 22, 50, N'Детский набор машинок с героями мультсериала «Щенячий патруль» подойдет как для мальчиков, так и для девочек. В детский набор входит 9 фигурок щенков спасателей.', N'1.jpg'),
(N'BPV4MM', N'Конструктор Гарри Поттер Сова Букля 630 деталей совместим с lego harry potter, лего совместимый)', N'шт.', 771, 2, 1, 2, 15, 26, N'Коллекционная модель Букля состоит из множества потрясающих элементов, а также специального механизма внутри. С его помощью можно плавно поднимать-опускать крылья птицы.', N'2.jpg'),
(N'JVL42J', N'Музыкальные инструменты для детей, ксилофон, барабаны, развивающие игрушки, игрушки для детей', N'шт.', 2750, 2, 2, 3, 15, 0, N'Откройте мир музыки для вашего ребенка с этой уникальной игрушкой! Это многофункциональное музыкальное чудо объединяет в себе всё, что нужно для творческого развития.', N'3.jpg'),
(N'F895RB', N'Машинка игрушка диско шар светящаяся музыкальная', N'шт.', 368, 3, 1, 4, 6, 7, N'Светящаяся музыкальная машина с диско шаром переливается разными цветами, играет ритмичные мелодии, объезжает препятствия и крутится, поэтому с ней точно не будет скучно.', N'4.jpg'),
(N'3XBOTN', N'Игровой набор Hot Wheels Action Loop Cyclone Challenge Track, с машинкой и удобным хранением, HTK16', N'шт.', 3426, 3, 2, 1, 10, 21, N'Игровой набор Hot Wheels Action Loop Cyclone Challenge Track - это уникальная игра, которая позволит вам испытать себя и своих друзей в скорости и ловкости. Этот набор состоит из металлической дорожки с циклоном, которая создает потрясающий эффект и добавляет дополнительную сложность в игру.', N'5.jpg'),
(N'3L7RCZ', N'Игровой набор с деревянными машинками Стройплощадка Кран-Паркс, Junion', N'шт.', 7400, 3, 3, 1, 15, 0, N'Игровой набор «Стройплощадка Кран-Паркс Junion» — это большая игрушечная парковка с деревянными машинками и настоящим подъёмным краном, придуманная в Яндексе настоящими родителями.', N'6.jpg'),
(N'S72AM3', N'Синтезатор детский с микрофоном 61 клавиша', N'шт.', 1749, 4, 3, 3, 10, 35, N'Откройте для ребенка дверь в мир музыки с детским синтезатором! Этот компактный инструмент с микрофоном станет верным другом для юных музыкантов, помогая им развивать творческий потенциал и получать удовольствие от игры.', N'7.jpg'),
(N'2G3280', N'Деревянный игровой набор JUNION Стройплощадка "Кран-Паркс" с подъёмным, строительным краном и машинками, 18 предметов, подвижные элементы', N'шт.', 1624, 5, 3, 1, 9, 20, N'Игровой набор «Стройплощадка Кран-Паркс Junion» — это большая игрушечная парковка с деревянными машинками и настоящим подъёмным краном, придуманная в Яндексе настоящими родителями.', N'8.jpg'),
(N'MIO8YV', N'Музыкальная игрушка интерактивная Пульт, детский прорезыватель для малышей', N'шт.', 305, 5, 2, 3, 9, 31, N'Музыкальная игрушка интерактивная Пульт, детский прорезыватель для малышей', N'9.jpg'),
(N'UER2QD', N'Большой набор опытов и экспериментов для детей 14 в 1', N'шт.', 2506, 5, 2, 1, 8, 27, N'Большой набор опытов и экспериментов для детей 14 в 1', N'10.jpg');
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
(6, 1, 2),
(6, 2, 2),
(7, 3, 1),
(7, 4, 1),
(8, 5, 10),
(8, 6, 10),
(9, 7, 5),
(9, 8, 4),
(10, 9, 2),
(10, 10, 2);
COMMIT;