package com.pft.dao.impl;

import java.sql.Date;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.dao.EmptyResultDataAccessException;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Repository;

import com.pft.dao.TransactionDAO;
import com.pft.dao.rowmapper.TransactionRowMapper;
import com.pft.model.Transaction;

@Repository
public class TransactionDAOImpl implements TransactionDAO {

	private final JdbcTemplate jdbcTemplate;

	@Autowired
	public TransactionDAOImpl(JdbcTemplate jdbcTemplate) {
		this.jdbcTemplate = jdbcTemplate;
	}

	@Override
	public List<Transaction> getLast3TransactionsByUser(int userId) {
		String sql = "SELECT txn_id, txn_usr_id, txn_type, txn_amount, txn_date, txn_ref_id "
				+ "FROM transactions WHERE txn_usr_id = ? " + "ORDER BY txn_date DESC LIMIT 3";

		return jdbcTemplate.query(sql, new TransactionRowMapper(), userId);
	}

	@Override
	public void logTransaction(Transaction transaction) {
		String sql = "INSERT INTO transactions (txn_usr_id, txn_type, txn_amount, txn_date, txn_ref_id) VALUES (?, ?, ?, ?, ?)";
		jdbcTemplate.update(sql, transaction.getUserId(), transaction.getType(), transaction.getAmount(),
				transaction.getDate(), transaction.getRefId());
	}

	@Override
	public Transaction save(Transaction transaction) {
		String sql = "INSERT INTO transactions (txn_usr_id, txn_type, txn_amount, txn_date, txn_ref_id) VALUES (?, ?, ?, ?, ?)";
		jdbcTemplate.update(sql, transaction.getUserId(), transaction.getType(), transaction.getAmount(),
				transaction.getDate(), transaction.getRefId());
		return transaction;
	}

	@Override
	public Optional<Transaction> findById(int id) {
		String sql = "SELECT txn_id, txn_usr_id, txn_type, txn_amount, txn_date, txn_ref_id FROM transactions WHERE txn_id = ?";
		try {
			Transaction transaction = jdbcTemplate.queryForObject(sql, new TransactionRowMapper(), id);
			return Optional.ofNullable(transaction);
		} catch (EmptyResultDataAccessException e) {
			return Optional.empty();
		}
	}

	@Override
	public List<Transaction> findAll() {
		String sql = "SELECT txn_id, txn_usr_id, txn_type, txn_amount, txn_date, txn_ref_id FROM transactions";
		return jdbcTemplate.query(sql, new TransactionRowMapper());
	}

	@Override
	public List<Transaction> findByUserId(int userId) {
		String sql = "SELECT txn_id, txn_usr_id, txn_type, txn_amount, txn_date, txn_ref_id FROM transactions WHERE txn_usr_id = ?";
		return jdbcTemplate.query(sql, new TransactionRowMapper(), userId);
	}

	@Override
	public List<Transaction> findByType(String type) {
		String sql = "SELECT txn_id, txn_usr_id, txn_type, txn_amount, txn_date, txn_ref_id FROM transactions WHERE txn_type = ?";
		return jdbcTemplate.query(sql, new TransactionRowMapper(), type);
	}

	@Override
	public List<Transaction> findByDateRange(int userId, Date startDate, Date endDate) {
		String sql = "SELECT txn_id, txn_usr_id, txn_type, txn_amount, txn_date, txn_ref_id FROM transactions "
				+ "WHERE txn_usr_id = ? AND txn_date BETWEEN ? AND ?";
		return jdbcTemplate.query(sql, new TransactionRowMapper(), userId, startDate, endDate);
	}

	@Override
	public List<Transaction> findByUserIdAndType(int userId, String type) {
		String sql = "SELECT txn_id, txn_usr_id, txn_type, txn_amount, txn_date, txn_ref_id FROM transactions "
				+ "WHERE txn_usr_id = ? AND txn_type = ?";
		return jdbcTemplate.query(sql, new TransactionRowMapper(), userId, type);
	}

	@Override
	public boolean update(Transaction transaction) {
		String sql = "UPDATE transactions SET txn_usr_id=?, txn_type=?, txn_amount=?, txn_date=?, txn_ref_id=? WHERE txn_id=?";
		int rowsAffected = jdbcTemplate.update(sql, transaction.getUserId(), transaction.getType(),
				transaction.getAmount(), transaction.getDate(), transaction.getRefId(), transaction.getId());
		return rowsAffected > 0;
	}

	@Override
	public boolean delete(int id) {
		String sql = "DELETE FROM transactions WHERE txn_id = ?";
		int rowsAffected = jdbcTemplate.update(sql, id);
		return rowsAffected > 0;
	}

	@Override
	public List<Transaction> getFilteredTransactions(Date fromDate, Date toDate, String type, int userId) {
		StringBuilder sql = new StringBuilder("SELECT t.*, u.usr_name FROM transactions t "
				+ "JOIN users u ON t.txn_usr_id = u.usr_id WHERE t.txn_usr_id = ?");

		List<Object> params = new ArrayList<>();
		params.add(userId);

		if (fromDate != null) {
			sql.append(" AND t.txn_date >= ?");
			params.add(new java.sql.Date(fromDate.getTime()));
		}

		if (toDate != null) {
			sql.append(" AND t.txn_date <= ?");
			params.add(new java.sql.Date(toDate.getTime()));
		}

		if (type != null && !type.isEmpty()) {
			sql.append(" AND t.txn_type = ?");
			params.add(type);
		}

		return jdbcTemplate.query(sql.toString(), params.toArray(), new RowMapper<Transaction>() {
			@Override
			public Transaction mapRow(ResultSet rs, int rowNum) throws SQLException {
				Transaction txn = new Transaction();
				txn.setId(rs.getInt("txn_id"));
				txn.setUserId(rs.getInt("txn_usr_id"));
				txn.setAmount(rs.getDouble("txn_amount"));
				txn.setType(rs.getString("txn_type"));
				txn.setDate(rs.getDate("txn_date"));
				txn.setUserName(rs.getString("usr_name")); // from users table
				txn.setRefId(rs.getInt("txn_ref_id"));
				return txn;
			}
		});
	}

}
