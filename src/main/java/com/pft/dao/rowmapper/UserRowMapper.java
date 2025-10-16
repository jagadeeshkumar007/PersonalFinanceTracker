package com.pft.dao.rowmapper;

import java.sql.ResultSet;
import java.sql.SQLException;

import org.springframework.jdbc.core.RowMapper;

import com.pft.model.User;

public class UserRowMapper implements RowMapper<User> {

	@Override
	public User mapRow(ResultSet rs, int rowNum) throws SQLException {
		User user = new User();
		user.setId(rs.getInt("usr_id"));
		user.setEmail(rs.getString("usr_email"));
		user.setPassword(rs.getString("usr_password"));
		user.setName(rs.getString("usr_name"));
		user.setPhone(rs.getString("usr_phone"));
		user.setCreatedDate(rs.getDate("usr_cdate"));
		user.setRole(rs.getString("usr_role"));
		return user;
	}
}