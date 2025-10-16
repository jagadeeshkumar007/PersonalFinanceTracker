package com.pft.dao.impl;

import java.sql.Date;
import java.sql.PreparedStatement;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.dao.EmptyResultDataAccessException;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.support.GeneratedKeyHolder;
import org.springframework.jdbc.support.KeyHolder;
import org.springframework.stereotype.Repository;

import com.pft.dao.RecurringIncomeDao;
import com.pft.dao.rowmapper.RecurringIncomeRowMapper;
import com.pft.model.RecurringIncome;

@Repository
public class RecurringIncomeDaoImpl implements RecurringIncomeDao {

	private JdbcTemplate jdbcTemplate;

	@Autowired
	public void RecurringIncomeDAOImpl(JdbcTemplate jdbcTemplate) {
		this.jdbcTemplate = jdbcTemplate;
	}

	@Override
	public RecurringIncome findById(Integer id) {
		try {
			String sql = "SELECT ri.*, c.cat_name FROM recurring_income ri "
					+ "LEFT JOIN categories c ON ri.rin_cat_id = c.cat_id " + "WHERE ri.rin_id = ?";

			return jdbcTemplate.queryForObject(sql, new RecurringIncomeRowMapper(), id);
		} catch (EmptyResultDataAccessException e) {
			return null;
		}
	}

	@Override
	public List<RecurringIncome> findByUserId(Integer userId) {
		String sql = "SELECT ri.*, c.cat_name FROM recurring_income ri "
				+ "LEFT JOIN categories c ON ri.rin_cat_id = c.cat_id " + "WHERE ri.rin_usr_id = ? "
				+ "ORDER BY ri.rin_date DESC";

		return jdbcTemplate.query(sql, new RecurringIncomeRowMapper(), userId);
	}

	@Override
	public RecurringIncome addRecurringIncome(RecurringIncome income) {
		KeyHolder keyHolder = new GeneratedKeyHolder();
		final String INSERT_RECURRING_INCOME = "INSERT INTO recurring_income (rin_usr_id, rin_cat_id, rin_amount, rin_frequency, rin_date,rin_desc) VALUES (?,?, ?, ?, ?, ?)";
		jdbcTemplate.update(con -> {
			PreparedStatement ps = con.prepareStatement(INSERT_RECURRING_INCOME, new String[] { "rin_id" });
			ps.setInt(1, income.getUserId()); // You can replace '2' with income.getUserId() when available
			ps.setInt(2, income.getCategoryId());
			ps.setDouble(3, income.getAmount());
			ps.setString(4, income.getFrequency());
			ps.setDate(5, (Date) income.getDate());
			ps.setString(6, income.getDescription());
			return ps; // ✅ This was missing
		}, keyHolder);

		// Safely set the generated key

		income.setId((int) keyHolder.getKeys().get("rin_id"));

		return income;
	}

	@Override
	public boolean update(RecurringIncome recurringIncome) {
		String sql = "UPDATE recurring_income SET " + "rin_usr_id = ?, rin_cat_id = ?, rin_amount = ?, "
				+ "rin_frequency = ?, rin_date = ? " + "WHERE rin_id = ?";

		int rowsAffected = jdbcTemplate.update(sql, recurringIncome.getUserId(), recurringIncome.getCategoryId(),
				recurringIncome.getAmount(), recurringIncome.getFrequency(),
				recurringIncome.getDate() != null ? recurringIncome.getDate() : null, recurringIncome.getId());

		return rowsAffected > 0;
	}

	@Override
	public boolean delete(Integer id) {
		String sql = "DELETE FROM recurring_income WHERE rin_id = ?";
		int rowsAffected = jdbcTemplate.update(sql, id);
		return rowsAffected > 0;
	}

	@Override
	public List<RecurringIncome> findByUserIdAndCategoryId(Integer userId, Integer categoryId) {
		String sql = "SELECT ri.*, c.cat_name FROM recurring_income ri "
				+ "LEFT JOIN categories c ON ri.rin_cat_id = c.cat_id "
				+ "WHERE ri.rin_usr_id = ? AND ri.rin_cat_id = ? " + "ORDER BY ri.rin_date DESC";

		return jdbcTemplate.query(sql, new RecurringIncomeRowMapper(), userId, categoryId);
	}

	@Override
	public List<RecurringIncome> findByUserIdAndMonth(int userId, int year, int month) {
		String sql = "SELECT ri.*, c.cat_name FROM recurring_income ri "
				+ "LEFT JOIN categories c ON ri.rin_cat_id = c.cat_id "
				+ "WHERE ri.rin_usr_id = ? AND EXTRACT(YEAR FROM ri.rin_date) = ? AND EXTRACT(MONTH FROM ri.rin_date) = ? "
				+ "ORDER BY ri.rin_date DESC";
		return jdbcTemplate.query(sql, new RecurringIncomeRowMapper(), userId, year, month);
	}

	@Override
	public List<RecurringIncome> findByUserIdAndYear(int userId, int year) {
		String sql = "SELECT ri.*, c.cat_name FROM recurring_income ri "
				+ "LEFT JOIN categories c ON ri.rin_cat_id = c.cat_id "
				+ "WHERE ri.rin_usr_id = ? AND EXTRACT(YEAR FROM ri.rin_date) = ? " + "ORDER BY ri.rin_date DESC";
		return jdbcTemplate.query(sql, new RecurringIncomeRowMapper(), userId, year);
	}

	@Override
	public List<RecurringIncome> findByUserIdAndSelectedDate(Integer userId, Date selectedDate) {
		String sql = "SELECT ri.*, c.cat_name FROM recurring_income ri "
				+ "LEFT JOIN categories c ON ri.rin_cat_id = c.cat_id " + "WHERE ri.rin_usr_id = ? AND ri.rin_date = ? "
				+ "ORDER BY ri.rin_date DESC";
		return jdbcTemplate.query(sql, new RecurringIncomeRowMapper(), userId, selectedDate);
	}

	@Override
	public List<RecurringIncome> findByUserIdAndDateRange(int userId, Date startDate, Date endDate) {
		String sql = "SELECT rin_id, rin_usr_id, rin_cat_id, rin_amount, rin_date, rin_desc, rin_frequency "
				+ "FROM recurring_income WHERE rin_usr_id = ? AND rin_date BETWEEN ? AND ? ORDER BY rin_date DESC";
		return jdbcTemplate.query(sql, new RecurringIncomeRowMapper(), userId, startDate, endDate);
	}
}