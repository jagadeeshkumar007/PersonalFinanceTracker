package com.pft.dao.rowmapper;

import java.sql.ResultSet;
import java.sql.SQLException;

import org.springframework.jdbc.core.RowMapper;

import com.pft.model.Transaction;

public class TransactionRowMapper implements RowMapper<Transaction> {

	@Override
	public Transaction mapRow(ResultSet rs, int rowNum) throws SQLException {
		Transaction transaction = new Transaction();
		transaction.setId(rs.getInt("txn_id"));
		transaction.setUserId(rs.getInt("txn_usr_id"));
		transaction.setType(rs.getString("txn_type"));
		transaction.setAmount(rs.getDouble("txn_amount"));
		transaction.setDate(rs.getDate("txn_date"));
		// Handle nullable reference ID
		int refId = rs.getInt("txn_ref_id");
		if (!rs.wasNull()) {
			transaction.setRefId(refId);
		}

		return transaction;
	}
}
