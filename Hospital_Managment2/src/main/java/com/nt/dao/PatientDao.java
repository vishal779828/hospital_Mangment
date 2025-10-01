package com.nt.dao;

import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.BeanPropertyRowMapper;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Component;
import com.nt.entity.PatientEntity;
@Component
public class PatientDao {
	
	
	@Autowired
	private JdbcTemplate template;
	
	public boolean add(PatientEntity pati) {
        try {
            Object[] args = {pati.getId(), pati.getName(), pati.getContact(), pati.getAddress(), pati.getGender(), pati.getAge(), pati.getAllergy()};
            int result = template.update("INSERT INTO patient (id, name, contact, address, gender, age, allergy) VALUES (?, ?, ?, ?, ?, ?, ?)", args);
            return result == 1;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }
	
	
	
	
	public PatientEntity getByIgetByIdd(int id) {
        try {
            String sql = "SELECT * FROM patient WHERE id = ?";
            return template.queryForObject(sql, new Object[]{id}, new BeanPropertyRowMapper<>(PatientEntity.class));
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }



	public List<PatientEntity> selectAllPatients() {
        return template.query("SELECT * FROM patient", new RowMapper<PatientEntity>() {
            @Override
            public PatientEntity mapRow(ResultSet rs, int rowNum) throws SQLException {
                PatientEntity p = new PatientEntity();
                p.setId(rs.getInt("id"));
                p.setName(rs.getString("name"));
                p.setContact(rs.getString("contact"));
                p.setAddress(rs.getString("address"));
                p.setGender(rs.getString("gender"));
                p.setAge(rs.getInt("age"));
                p.setAllergy(rs.getString("allergy"));
                return p;
            }
        });
    }

public boolean delete(int id) {
	 try {
		 Object[] arg = {id};
		 int result=template.update("delete from  patient where id=?",arg);
		 return result==1;
	 } catch (Exception e) {
		// TODO: handle exception
		 e.printStackTrace();
	}
	return false;


	

}




public boolean uptadepatient( String name, String contact, String address, String gender, int age, String allergy,int id) {
    try {
        Object[] args = {name, contact, address, gender, age, allergy, id};
        int result = template.update("UPDATE patient SET name =?, contact =?, address =?, gender =?, age = ?, allergy =? WHERE id =?", args);
      if(result==1) {
    	  return true;
      }
      
    } catch (Exception e) {
        e.printStackTrace();
       
    }
	return false;
}
}

