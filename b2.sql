use rikkeiclinicdb;
-- A phân tích
-- việc đó đã vi phạm tính Atomicity trong ACID 
-- B
 -- xóa
 drop procedure Transferbed;
-- sửa 
delimiter //
create procedure Transferbed(
    in p_patient_id int,
    in p_oldbed_id int,
    in p_newbed_id int
)
begin
    declare exit handler for sqlexception
    begin
        rollback;
    end;
    
    start transaction;
    update beds set status = 'empty' where bed_id = p_oldbed_id;
    update patients set bed_id = p_newbed_id where patient_id = p_patient_id;
    update beds set `status` = 'occupied' where bed_id = p_newbed_id;
    commit;
end //
delimiter ;