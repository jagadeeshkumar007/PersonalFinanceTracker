package com.pft.dao.rowmapper;

import java.sql.ResultSet;
import java.sql.SQLException;

import org.springframework.jdbc.core.RowMapper;

import com.pft.model.SavingsContribution;

public class SavingsContributionRowMapper implements RowMapper<SavingsContribution> {

	@Override
	public SavingsContribution mapRow(ResultSet rs, int rowNum) throws SQLException {
		SavingsContribution contribution = new SavingsContribution();
		contribution.setSvcId(rs.getInt("svc_id"));
		contribution.setSvgId(rs.getInt("svg_id"));
		contribution.setAmount(rs.getBigDecimal("amount"));
		contribution.setSvcDate(rs.getDate("svc_date"));
		return contribution;
	}
}
