package com.pft.dao.rowmapper;

import java.sql.ResultSet;
import java.sql.SQLException;

import org.springframework.jdbc.core.RowMapper;

import com.pft.model.Profile;

public class ProfileRowMapper implements RowMapper<Profile> {

	@Override
	public Profile mapRow(ResultSet rs, int rowNum) throws SQLException {
		Profile profile = new Profile();
		profile.setId(rs.getInt("prf_id"));
		profile.setUserId(rs.getInt("prf_usr_id"));
		profile.setAddress(rs.getString("prf_address"));
		profile.setIncome(rs.getBigDecimal("prf_income"));
		profile.setUpdatedDate(rs.getDate("prf_updated"));
		return profile;
	}
}