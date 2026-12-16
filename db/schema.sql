USE master;
GO
IF DB_ID(N'UP02Bikes') IS NULL CREATE DATABASE [UP02Bikes];
GO
USE [UP02Bikes];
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
(1, N'Никифорова Весения Николаевна', N'94d5ous@gmail.com', N'2151e52772bed47fdb69f81da4d17e37', N'0ac38fcdd71ebda25477ad3e12552fe2cad92bd05e3ee07e1782092dfe7effe2'),
(1, N'Сазонов Руслан Германович', N'uth4iz@mail.com', N'38de88d5046abc431137ffb4bdd1cc6d', N'61037323779ac3dab2ea17cb8072f7d2625e3f7b85a692cffc066a0cf1ebdef6'),
(1, N'Одинцов Серафим Артёмович', N'5d4zbu@tutanota.com', N'a5e8733238f46b9b9b855383858ee860', N'd2283b911cc43870423a39051f172936e35ee89e0cb811fb00267e1aa7e4d9bb'),
(2, N'Ситдикова Елена Анатольевна', N'ptec8ym@yahoo.com', N'9430815ef00e56dda45f717c150ec09b', N'6b804cd1c7d165faedfcd0e06221e8bbed76b56ad2e0f17ce1a402c20c705241'),
(2, N'Ворсин Петр Евгеньевич', N'1qz4kw@mail.com', N'343c6ecc970a3793dd1a02e5582b1499', N'05ac1f7b6c6b1d1307f67c700ce0f4b1d7d01c8faf8c396766d204bc78c8d216'),
(2, N'Старикова Елена Павловна', N'4np6se@mail.com', N'a1437bcb831de944f4c0597ed64b0042', N'7729a8e5dc18fd8e7db424377d56c1d4c6775f08d2e7fceccf3b0d77dd76f905'),
(3, N'Никифорова Анна Семеновна', N'yzls62@outlook.com', N'0331ee85af9e317966c38caf2875caf4', N'3c82f9c141b036b978fe500647b97915c0c90bc1f67750c821b0a95b46eaf956'),
(3, N'Стелина Евгения Петровна', N'1diph5e@tutanota.com', N'd6c37b6fe04951852e09f05e3b48c62c', N'125e3c31c5d50004f579dbbe98bf194346254e028bbedf3b183b1f5fc1d720db'),
(3, N'Михайлюк Анна Вячеславовна', N'tjde7c@yahoo.com', N'7a54f3c3dcd062fbbdbb411f9524935c', N'9d3fe924f2c02f1cbc54b730ab633e1a7c2fb280596f5da6b1fd8a15f4a95c7b'),
(3, N'Степанов Михаил Артёмович', N'wpmrc3do@tutanota.com', N'ad6319f50badffb3521f40de7e8f2671', N'd471b8426154bc978a16192ee79bbf64ad980ae5aee6fd9c163eda30ce822d05');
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
(N'Slash'),
(N'Shimano'),
(N'Skill bike'),
(N'NEXT'),
(N'Aero'),
(N'Fizard'),
(N'kari');
CREATE TABLE Suppliers (Id int IDENTITY(1,1) PRIMARY KEY, Name nvarchar(300) NOT NULL UNIQUE);
INSERT INTO Suppliers VALUES
(N'ВелоСтрана'),
(N'ЯндексМаркет'),
(N'Скилс'),
(N'ПерспективаГрупп'),
(N'kari');
CREATE TABLE Categories (Id int IDENTITY(1,1) PRIMARY KEY, Name nvarchar(300) NOT NULL UNIQUE);
INSERT INTO Categories VALUES
(N'Велосипед взрослый горный'),
(N'Велосипед городской подростковый'),
(N'Велосипед городской взрослый'),
(N'Велосипед детский горный'),
(N'Велосипед детский городской');
CREATE TABLE Products (Id int IDENTITY(1,1) PRIMARY KEY, Sku nvarchar(40) NOT NULL UNIQUE, Name nvarchar(500) NOT NULL,
 Unit nvarchar(30) NOT NULL, Price decimal(12,2) NOT NULL CHECK(Price>=0),
 SupplierId int NOT NULL REFERENCES Suppliers(Id), MakerId int NOT NULL REFERENCES Makers(Id),
 CategoryId int NOT NULL REFERENCES Categories(Id), Discount int NOT NULL CHECK(Discount BETWEEN 0 AND 100),
 Stock int NOT NULL CHECK(Stock>=0), Description nvarchar(max) NOT NULL, Photo nvarchar(255));
INSERT INTO Products VALUES
(N'А112Т4', N'Велосипед взрослый горный Slash Stream 27.5 колеса (2025) 17" Черный (162-172 см)', N'шт.', 19775, 1, 1, 1, 30, 15, N'Горный велосипед Slash Stream 27.5 (2025) – легкий и надежный компаньон для поездок по пересеченной местности. Мощные шатуны интенсивно передают усилия мышц на вал каретки.', N'1.jpg'),
(N'G843H5', N'Велосипед взрослый горный Slash Stream 27.5 колеса (2025) 19" Синий (172-182 см)', N'шт.', 19791, 1, 1, 1, 30, 9, N'В комплектацию включены дисковые механические тормоза RPT DSC-310. Особый упор разработчики рамы данной модели сделали на увеличение прочности мест наибольшей нагрузки.', N'2.jpg'),
(N'D325D4', N'Велосипед городской подростковый серый', N'шт.', 9919, 2, 2, 2, 5, 12, N'Городской подростковый велосипед - идеальный выбор для активного образа жизни!
Откройте для себя комфорт и свободу передвижения с нашим стильным городским велосипедом.', N'3.jpg'),
(N'S432T5', N'Велосипед Skill Bike 3051, городской, 21 скорость, сталь, 29" колеса, черно-красный', N'шт.', 16442, 3, 3, 3, 15, 15, N'SKILL BIKE модель 3051 - горный велосипед на спицах, обеспечивающий уверенную и комфортную езду как по городским улицам, так и по горной местности.', N'4.jpg'),
(N'F325D4', N'Велосипед Skillbike 3052, горный, складной, рама 17 дюймов, колеса 26 дюймов, 21 скорость', N'шт.', 17985, 3, 3, 1, 18, 50, N'SKILL BIKE модель 3052 - велосипед складной, предназначен для тех, кто ценит комфорт, стиль и максимальную мобильность. Горный велосипед легко помещается в багажник и идеально подходит для активных поездок в городской суете.', N'5.jpg'),
(N'G432G6', N'Велосипед Skill Bike 3053, горный, двухподвесный, рама 17 дюймов, колеса 26 дюймов, 21 скорость', N'шт.', 17621, 3, 3, 1, 20, 0, N'SKILL BIKE модель 3053 - горный велосипед на литых дисках, имеет амортизаторы как на переднем, так и на заднем колесе.', N'6.jpg'),
(N'H542F5', N'Велосипед MILANO M300, горный, для взрослых, 26", 7 скоростей', N'шт.', 13509, 4, 4, 1, 4, 5, N'Горный велосипед MILANO M300 с диаметром колес 26 дюйма подойдет для подростков и взрослых, без усилий позволит преодолевать любые непроходимые каменистые поверхности и зоны бездорожья.', N'7.jpg'),
(N'C346F5', N'Горный велосипед скоростной, колёса 24", рама - 14", черно-красный', N'шт.', 15212, 4, 5, 4, 5, 4, N'Горный велосипед – это надежный и стильный выбор для любителей активного отдыха. Удобное седло из искусственной кожи и наличие подножки добавляют удобства во время поездок.', N'8.jpg'),
(N'F256G6', N'26" Велосипед Fizard, 15" алюминий, дисковые тормоза, 21 скорость, серый', N'шт.', 15126, 4, 6, 4, 25, 3, N'Горный велосипед Fizard — надёжный универсальный маунтинбайк для города и бездорожья.', N'9.jpg'),
(N'J532V5', N'Велосипед двухколесный детский 14 дюймов, со светящимися колесами, черный', N'шт.', 6417, 5, 7, 5, 8, 6, N'Велосипед двухколесный детский 14 дюймов от Kari - это надежный и безопасный транспорт для вашего ребенка.', NULL);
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
(10, 1, N'20230227', N'20230420', 901, 1),
(1, 11, N'20220928', N'20230421', 902, 1),
(2, 2, N'20230321', N'20230422', 903, 1),
(3, 11, N'20230220', N'20230423', 904, 4),
(10, 2, N'20230317', N'20230424', 905, 4),
(1, 15, N'20230301', N'20230425', 906, 4),
(2, 3, N'20230228', N'20230426', 907, 4),
(3, 19, N'20230331', N'20230427', 908, 1),
(10, 5, N'20230402', N'20230428', 909, 1),
(10, 19, N'20230403', N'20230429', 910, 1);
CREATE TABLE Items (OrderId int NOT NULL REFERENCES Orders(Id) ON DELETE CASCADE,
 ProductId int NOT NULL REFERENCES Products(Id), Quantity int NOT NULL CHECK(Quantity>0),
 PRIMARY KEY(OrderId,ProductId));
INSERT INTO Items VALUES
(1, 1, 2),
(1, 2, 2),
(2, 2, 1),
(2, 1, 1),
(3, 3, 10),
(3, 4, 10),
(4, 5, 5),
(4, 3, 4),
(5, 6, 20),
(5, 7, 20),
(6, 1, 2),
(6, 2, 2),
(7, 8, 3),
(7, 9, 3),
(8, 5, 1),
(8, 6, 1),
(9, 10, 5),
(9, 9, 1),
(10, 9, 5),
(10, 10, 5);
COMMIT;