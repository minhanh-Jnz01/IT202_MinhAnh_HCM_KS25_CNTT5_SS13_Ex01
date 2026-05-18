USE RikkeiClinicDB;

DROP TRIGGER PreventPassAppointments;
DELIMITER //

CREATE TRIGGER PreventPassAppointments
BEFORE UPDATE ON Appointments
FOR EACH ROW
BEGIN
	IF new.appointment_date < NOW() then
		SIGNAL SQLSTATE '45000' SET message_text = 'Lỗi: Không thể đặt lịch khám ở thời điểm trong quá khứ!';
	END IF;
END //
DELIMITER ;

INSERT INTO Appointments (appointment_id, patient_id, doctor_id, appointment_date, status) VALUES
(109, 2, 102, '2026-05-19 09:00:00', 'Pending'),
(110, 3, 101, '2026-05-18 10:00:00', 'Pending');

update Appointments
set appointment_date = '2026-04-01 09:00:00'
where appointment_id = 107;

-- Khi dùng old thêm vào Appointments mới, sử dụng update để 
-- update appointment_date trong quá khứ thì vẫn chạy được 
-- -> trigger không chạy  đúng theo mong muốn

-- khi sửa lại thành new thif trigger thực hiện đúng chức năng của mình
-- OLD = dữ liệu cũ trước khi cập nhật
-- NEW = dữ liệu mới sau khi cập nhật
