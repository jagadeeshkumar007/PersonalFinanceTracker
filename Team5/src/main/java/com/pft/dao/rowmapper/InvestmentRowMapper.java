package com.pft.dao.rowmapper;

import java.sql.ResultSet;
import java.sql.SQLException;

import org.springframework.jdbc.core.RowMapper;

import com.pft.model.Investment;

public class InvestmentRowMapper implements RowMapper<Investment> {

	@Override
	public Investment mapRow(ResultSet rs, int rowNum) throws SQLException {

		Investment inv = new Investment();
		inv.setId(rs.getInt("id"));
		inv.setUserId(rs.getInt("user_id"));
		inv.setName(rs.getString("name"));
		inv.setAmount(rs.getDouble("amount"));
		inv.setCurrentValue(rs.getDouble("current_value"));
		inv.setInvestmentDate(rs.getDate("investment_date"));
		inv.setDescription(rs.getString("description"));
		return inv;
	};
}
