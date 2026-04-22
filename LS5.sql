create database rooms_management;
use rooms_management;

CREATE TABLE Rooms (
    room_id INT PRIMARY KEY,
    room_name VARCHAR(100)
);

CREATE TABLE Bookings (
    booking_id INT PRIMARY KEY,
    room_id INT,
    foreign key (room_id) references Rooms(room_id)
);

INSERT INTO Rooms VALUES (101, 'Phòng Deluxe Hải Phòng'), (102, 'Phòng Suite Hà Nội'), (103, 'Phòng Penthouse');
INSERT INTO Bookings (booking_id, room_id) VALUES (1, 101), (2, NULL); 

SELECT r.room_id, r.room_name, b.room_id
FROM Rooms r
LEFT JOIN bookings b ON r.room_id = b.room_id
WHERE b.room_id IS NULL;

-- khi sử dụng cấu trúc WHERE room_id NOT IN (SELECT room_id FROM Bookings) hệ thống sẽ lấy room_id != (101, 102, null) nhưng null lại trả về giá trị là unknown nên có nguy cơ trả về 0
