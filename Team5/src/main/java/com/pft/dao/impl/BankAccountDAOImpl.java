package com.pft.dao.impl;

import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.dao.EmptyResultDataAccessException;
import org.springframework.jdbc.core.BeanPropertyRowMapper;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.jdbc.support.GeneratedKeyHolder;
import org.springframework.jdbc.support.KeyHolder;
import org.springframework.stereotype.Repository;

import com.pft.dao.BankAccountDAO;
import com.pft.model.BankAccount;

@Repository
public class BankAccountDAOImpl implements BankAccountDAO {
	@Autowired
	private JdbcTemplate jdbcTemplate;

	public void setJdbcTemplate(JdbcTemplate jdbcTemplate) {
		this.jdbcTemplate = jdbcTemplate;
	}

	// Add Bank Account with KeyHolder to capture generated acc_id
	@Override
	public void addBankAccount(BankAccount account) {
		String sql = "INSERT INTO bank_accounts (acc_usr_id, acc_name, acc_type, acc_balance) VALUES (?, ?, ?, ?)";

		KeyHolder keyHolder = new GeneratedKeyHolder();

		jdbcTemplate.update(connection -> {
			PreparedStatement ps = connection.prepareStatement(sql, new String[] { "acc_usr_id" });
			ps.setInt(1, account.getAccUsrId());
			ps.setString(2, account.getAccName());
			ps.setString(3, account.getAccType());
			ps.setDouble(4, account.getAccBalance());
			return ps;
		}, keyHolder);

		Number generatedId = keyHolder.getKey();
		if (generatedId != null) {
			account.setAccId(generatedId.intValue());
		}
	}

	// Update Bank Account by name
	@Override
	public void updateBankAccount(BankAccount account) {
		String sql = "UPDATE bank_accounts SET acc_type = ?, acc_balance = ? WHERE acc_name = ?";
		jdbcTemplate.update(sql, account.getAccType(), account.getAccBalance(), account.getAccName());
	}

	// Delete Bank Account by name
	@Override
	public void deleteBankAccount(int accId) {
		String sql = "DELETE FROM bank_accounts WHERE acc_id = ?";
		jdbcTemplate.update(sql, accId);

	}

	// Get All Bank Accounts
	@Override
	public List<BankAccount> getAllAccounts() {
		String sql = "SELECT acc_id, acc_usr_id, acc_name, acc_type, acc_balance FROM bank_accounts";

		return jdbcTemplate.query(sql, new RowMapper<BankAccount>() {
			@Override
			public BankAccount mapRow(ResultSet rs, int rowNum) throws SQLException {
				BankAccount acc = new BankAccount();
				acc.setAccId(rs.getInt("acc_id"));
				acc.setAccUsrId(rs.getInt("acc_usr_id"));
				acc.setAccName(rs.getString("acc_name"));
				acc.setAccType(rs.getString("acc_type"));
				acc.setAccBalance(rs.getDouble("acc_balance"));
				return acc;
			}
		});
	}

	@Override
	public List<BankAccount> getAccountByUserId(int userId) {
		String sql = "SELECT acc_id, acc_usr_id, acc_name, acc_type, acc_balance FROM bank_accounts where acc_usr_id=?";

		return jdbcTemplate.query(sql, new RowMapper<BankAccount>() {
			@Override
			public BankAccount mapRow(ResultSet rs, int rowNum) throws SQLException {
				BankAccount acc = new BankAccount();
				acc.setAccId(rs.getInt("acc_id"));
				acc.setAccUsrId(rs.getInt("acc_usr_id"));
				acc.setAccName(rs.getString("acc_name"));
				acc.setAccType(rs.getString("acc_type"));
				acc.setAccBalance(rs.getDouble("acc_balance"));
				return acc;
			}
		}, userId);
	}

	public Integer getBankAccountIdByName(String accName) {
		try {
			// SQL query to fetch acc_id by acc_name
			String sql = "SELECT acc_id FROM bank_accounts WHERE acc_name = ?";

			// Execute the query and return the acc_id
			return jdbcTemplate.queryForObject(sql, Integer.class, accName);
		} catch (EmptyResultDataAccessException e) {
			// If no result is found, return null
			return null;
		}
	}

	// @Override
	// public double getTotalBalance(int userId) {
	// String sql = "SELECT SUM(acc_balance) FROM bank_accounts where acc_usr_id=?";
	//
	// // Execute the query and return the total balance
	// return jdbcTemplate.queryForObject(sql, Double.class, userId);
	// }

	@Override
	public double getTotalBalance(int userId) {
		String sql = "SELECT SUM(acc_balance) FROM bank_accounts WHERE acc_usr_id=?";
		Double total = jdbcTemplate.queryForObject(sql, Double.class, userId);
		return (total != null) ? total : 0.0;
	}

	@Override
	public Map<String, Double> getAccountNamesAndBalances(int userId) {
		// Query to fetch acc_name and acc_balance for each account
		String sql = "SELECT acc_name, acc_balance FROM bank_accounts where acc_usr_id=?";

		// Return the result as a map (account name -> balance)
		return jdbcTemplate
				.query(sql, (rs, rowNum) -> Map.entry(rs.getString("acc_name"), rs.getDouble("acc_balance")), userId)
				.stream().collect(Collectors.toMap(Map.Entry::getKey, Map.Entry::getValue));
	}

	@Override
	public double getAccountBalance(int accountId) {
		String sql = "SELECT acc_balance FROM bank_accounts where acc_id=?";
		return jdbcTemplate.queryForObject(sql, new Object[] { accountId }, Double.class);
	}

	@Override
	public void updateAccountBalance(int accountId, double newBalance) {
		// TODO Auto-generated method stub

	}

	@Override
	public void createTransaction(int userId, String txnType, double txnAmount, int txnRefId) {
		// TODO Auto-generated method stub

	}

	@Override
	public void deductBalance(int accountId, double amount) {
		String sql = "UPDATE bank_accounts SET acc_balance = acc_balance - ? WHERE acc_id = ?";
		jdbcTemplate.update(sql, amount, accountId);
	}

	// Add balance to the destination account
	@Override
	public void addBalance(int accountId, double amount) {
		String sql = "UPDATE bank_accounts SET acc_balance = acc_balance + ? WHERE acc_id = ?";
		jdbcTemplate.update(sql, amount, accountId);
	}

	@Override
	public BankAccount getAccount(int accId) {
		String sql = "select * from bank_accounts where acc_id=?";
		return jdbcTemplate.queryForObject(sql, new BeanPropertyRowMapper<>(BankAccount.class), accId);
	}
}
