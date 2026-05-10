-- Bài 1

-- Phần A: Phân tích lỗi

-- Viết câu lệnh UPDATE để tái hiện lỗi dời lịch.
UPDATE Appointments
SET appointment_date = '2025-15-01 07:00:00'
WHERE appointment_id = 104;

-- Giải thích ngắn gọn (2–3 dòng): Sự khác biệt cốt lõi giữa OLD.appointment_date và 
-- NEW.appointment_date trong thao tác này là gì? Vì sao đoạn mã trên lại không chặn được lỗi?
-- Trả lời: Vì khi sửa lịch khám thì dữ liệu nhập vào là dữ liệu mới nên dùng NEW.appointment_date
--          còn OLD.appointment_date là dữ liệu ban đầu đã nhập từ trước đó nên đoạn code bị sai.

-- Phần B: Sửa chữa mã nguồn

-- Viết mã lệnh SQL để xóa (DROP) trigger PreventPastAppointments cũ.
DROP TRIGGER PreventPastAppointments;

-- Viết lại mã lệnh tạo mới (CREATE) trigger PreventPastAppointments đúng logic.
DELIMITER //

CREATE TRIGGER PreventPastAppointments
BEFORE UPDATE ON Appointments
FOR EACH ROW
BEGIN

IF NEW.appointment_date < NOW( ) THEN
SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Lỗi: Không thể đặt lịch khám vào thời điem trong quá khứ!';

END IF;
END //

DELIMITER ;