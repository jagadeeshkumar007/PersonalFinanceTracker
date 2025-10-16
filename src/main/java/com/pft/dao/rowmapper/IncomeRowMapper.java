package com.pft.dao.rowmapper;

import java.sql.ResultSet;
import java.sql.SQLException;

import org.springframework.jdbc.core.RowMapper;

import com.pft.model.Income;

public class IncomeRowMapper implements RowMapper<Income> {

	@Override
	public Income mapRow(ResultSet rs, int rowNum) throws SQLException {
		Income income = new Income();
		income.setId(rs.getInt("inc_id"));
		income.setUserId(rs.getInt("inc_usr_id"));
		income.setCategoryId(rs.getInt("inc_cat_id"));
		income.setAmount(rs.getDouble("inc_amount"));
		income.setDate(rs.getDate("inc_date"));
		income.setDescription(rs.getString("inc_desc"));
		return income;
	}
}