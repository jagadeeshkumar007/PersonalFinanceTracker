package com.pft.dao.rowmapper;

import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Date;

import org.springframework.jdbc.core.RowMapper;

import com.pft.model.Budget;

public class BudgetRowMapper implements RowMapper<Budget> {
	@Override
	public Budget mapRow(ResultSet rs, int rowNum) throws SQLException {
		Budget budget = new Budget();
		budget.setId(rs.getInt("bdg_id"));
		budget.setUserId(rs.getInt("bdg_usr_id"));
		budget.setCategoryId(rs.getInt("bdg_cat_id"));
		budget.setAmount(rs.getDouble("bdg_amount"));
		budget.setMonth((Date) rs.getObject("bdg_month"));
		return budget;
	}
}