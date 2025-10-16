package com.pft.dao.rowmapper;

import java.sql.Date;
import java.sql.ResultSet;
import java.sql.SQLException;

import org.springframework.jdbc.core.RowMapper;

import com.pft.model.RecurringExpense;

public class RecurringExpenseRowMapper implements RowMapper<RecurringExpense> {

	@Override
	public RecurringExpense mapRow(ResultSet rs, int rowNum) throws SQLException {
		RecurringExpense recurringExpense = new RecurringExpense();

		recurringExpense.setId(rs.getInt("rex_id"));
		recurringExpense.setUserId(rs.getInt("rex_usr_id"));
		recurringExpense.setCategoryId(rs.getInt("rex_cat_id"));
		recurringExpense.setAmount(rs.getDouble("rex_amount"));
		recurringExpense.setFrequency(rs.getString("rex_frequency"));
		recurringExpense.setDate((Date) rs.getObject("rex_date"));
		recurringExpense.setDescription(rs.getString("rex_desc"));

		return recurringExpense;
	}
}