package com.pft.dao.rowmapper;

import java.sql.ResultSet;
import java.sql.SQLException;

import org.springframework.jdbc.core.RowMapper;

import com.pft.model.Expense;

public class ExpenseRowMapper implements RowMapper<Expense> {

	@Override
	public Expense mapRow(ResultSet rs, int rowNum) throws SQLException {
		Expense expense = new Expense();

		expense.setId(rs.getInt("exp_id"));
		expense.setUserId(rs.getInt("exp_usr_id"));
		expense.setCategoryId(rs.getInt("exp_cat_id"));
		expense.setAmount(rs.getDouble("exp_amount"));
		expense.setDate(rs.getDate("exp_date"));
		expense.setDescription(rs.getString("exp_desc"));

		return expense;
	}
}