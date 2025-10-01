package com.nt.dao;

import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.dao.EmptyResultDataAccessException;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Component;

import com.nt.entity.DoctorEntity;
@Component
public class DoctorDao{
	
	@Autowired
	private JdbcTemplate template;

	public boolean add(DoctorEntity doc) {
		
		 try { 
			 Object[] arg= {doc.getId(),doc.getName(),doc.getContact(),doc.getExperience(),doc.getDegree(),doc.getSpeciality(),doc.getFee()};
			
			 int result= template.update("insert into doctor values(?,?,?,?,?,?,?)",arg);
			 if (result==1) {
					return true;
			 }
		} catch (Exception e) {
			// TODO: handle exception
		}
	return false;
	}

	public DoctorEntity selectDoctor(int id) {
	    Object[] args = {id};
	    try {
	        return template.queryForObject(
	            "SELECT * FROM doctor WHERE id=?", 
	            new RowMapper<DoctorEntity>() {
	                @Override
	                public DoctorEntity mapRow(ResultSet rs, int rowNum) throws SQLException {
	                    int id = rs.getInt("id");
	                    String name = rs.getString("name");
	                    String contact = rs.getString("contact");
	                    String experience = rs.getString("experience");
	                    String degree = rs.getString("degree");
	                    String speciality = rs.getString("speciality");
	                    int fee = rs.getInt("fee");

	                    return new DoctorEntity(id, name, contact, experience, degree, speciality, fee);
	                }
	            },
	            args
	        );
	    } catch (EmptyResultDataAccessException e) {
	        return null; 
	    }
	}

	public List<DoctorEntity> selectAll() {
	    return template.query("SELECT * FROM doctor", new RowMapper<DoctorEntity>() {
	        @Override
	        public DoctorEntity mapRow(ResultSet rs, int rowNum) throws SQLException {
	            DoctorEntity doc = new DoctorEntity();
	            doc.setId(rs.getInt("id"));
	            doc.setName(rs.getString("name"));
	            doc.setContact(rs.getString("contact"));
	            doc.setExperience(rs.getString("experience"));
	            doc.setDegree(rs.getString("degree"));
	            doc.setSpeciality(rs.getString("speciality"));
	            doc.setFee(rs.getInt("fee"));
	            return doc;
	        }
	    });
	}

	public boolean delete(int id) {
		 try {
			 Object[] arg = {id};
			 int result=template.update("delete from doctor where id=?",arg);
			 return result==1;
		 } catch (Exception e) {
			// TODO: handle exception
			 e.printStackTrace();
		}
		return false;
	}

	public boolean update(int id, String name, String contact, String experience, String degree, String speciality, int fee) {
	    try {
	        Object[] args = {name, contact, experience, degree, speciality, fee, id};
	        int result = template.update("UPDATE doctor SET name=?, contact=?, experience=?, degree=?, speciality=?, fee=? WHERE id=?", args);

	        if(result == 1) {
	        	
	        	return true;
	        }
	    } catch (Exception e) {
	        e.printStackTrace();
	    }
	    return false;
	}
}

