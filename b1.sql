-- Phần A: Phân tích lỗi
-- 1. Câu lệnh tái hiện lỗi
UPDATE Appointments
SET appointment_date = '2025-01-10 08:00:00'
WHERE appointment_id = 104;
-- Câu lệnh trên sẽ dời lịch khám của bệnh nhân 104 về quá khứ.

-- 2. Giải thích lỗi
 -- OLD.appointment_date 
 -- là ngày khám cũ đang tồn tại trong database.
-- NEW.appointment_date 
-- là ngày khám mới sau khi người dùng cập nhật.
-- Trigger cũ kiểm tra OLD.appointment_date < NOW() nên chỉ kiểm tra lịch cũ có quá khứ hay không. 
-- Trong khi cần kiểm tra lịch mới (NEW.appointment_date). Vì vậy hệ thống vẫn cho phép cập nhật lịch về quá khứ.

-- Phần B: Sửa chữa mã nguồn
-- 1. Xóa trigger cũ
DROP TRIGGER IF EXISTS PreventPastAppointments;
-- 2. Tạo lại trigger đúng logic
DELIMITER //

CREATE TRIGGER PreventPastAppointments
BEFORE UPDATE
ON Appointments
FOR EACH ROW
BEGIN
    IF NEW.appointment_date < NOW() THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Khong duoc doi lich kham ve qua khu';
    END IF;
END //

DELIMITER ;