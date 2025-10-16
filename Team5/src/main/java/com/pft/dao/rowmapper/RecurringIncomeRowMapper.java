package com.pft.dao.rowmapper;

import java.sql.ResultSet;
import java.sql.SQLException;

import org.springframework.jdbc.core.RowMapper;

import com.pft.model.RecurringIncome;

public class RecurringIncomeRowMapper implements RowMapper<RecurringIncome> {

	@Override
	public RecurringIncome mapRow(ResultSet rs, int rowNum) throws SQLException {
		RecurringIncome dto = new RecurringIncome();

		dto.setId(rs.getInt("rin_id"));
		dto.setUserId(rs.getInt("rin_usr_id"));
		dto.setCategoryId(rs.getInt("rin_cat_id"));
		dto.setAmount(rs.getDouble("rin_amount"));
		dto.setFrequency(rs.getString("rin_frequency"));
		dto.setDescription(rs.getString("rin_desc"));
		java.sql.Date startDate = rs.getDate("rin_date");
		if (startDate != null) {
			dto.setDate(startDate);
		}

		return dto;
	}
}