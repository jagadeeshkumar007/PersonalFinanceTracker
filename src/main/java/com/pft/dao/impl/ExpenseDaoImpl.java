package com.pft.dao.impl;

import java.sql.Date;
import java.sql.PreparedStatement;
import java.util.List;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.dao.EmptyResultDataAccessException;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.support.GeneratedKeyHolder;
import org.springframework.jdbc.support.KeyHolder;
import org.springframework.stereotype.Repository;

import com.pft.dao.ExpenseDao;
import com.pft.dao.rowmapper.ExpenseRowMapper;
import com.pft.model.Expense;

@Repository
public class ExpenseDaoImpl implements ExpenseDao {

	private final JdbcTemplate jdbcTemplate;

	@Autowired
	public ExpenseDaoImpl(JdbcTemplate jdbcTemplate) {
		this.jdbcTemplate = jdbcTemplate;
	}

	@Override
	public Optional<Expense> findById(int id) {
		String sql = "SELECT exp_id, exp_usr_id, exp_cat_id, exp_amount, exp_date, exp_desc "
				+ "FROM Expenses WHERE exp_id = ?";

		try {
			Expense Expense = jdbcTemplate.queryForObject(sql, new ExpenseRowMapper(), id);
			return Optional.ofNullable(Expense);
		} catch (EmptyResultDataAccessException e) {
			return Optional.empty();
		}
	}

	@Override
	public List<Expense> findByUserId(int userId) {
		String sql = "SELECT exp_id, exp_usr_id, exp_cat_id, exp_amount, exp_date, exp_desc "
				+ "FROM Expenses WHERE exp_usr_id = ? ORDER BY exp_date DESC";
		return jdbcTemplate.query(sql, new ExpenseRowMapper(), userId);
	}

	@Override
	public List<Expense> findByUserIdAndDateRange(int userId, Date startDate, Date endDate) {
		String sql = "SELECT exp_id, exp_usr_id, exp_cat_id, exp_amount, exp_date, exp_desc "
				+ "FROM Expenses WHERE exp_usr_id = ? AND exp_date BETWEEN ? AND ? ORDER BY exp_date DESC";
		return jdbcTemplate.query(sql, new ExpenseRowMapper(), userId, startDate, endDate);
	}

	@Override
	public List<Expense> findByUserIdAndCategory(int userId, int categoryId) {
		String sql = "SELECT exp_id, exp_usr_id, exp_cat_id, exp_amount, exp_date, exp_desc  "
				+ "FROM Expenses WHERE exp_usr_id = ? AND exp_cat_id = ? ORDER BY exp_date DESC";
		return jdbcTemplate.query(sql, new ExpenseRowMapper(), userId, categoryId);
	}

	@Override
	public boolean update(Expense Expense) {
		String sql = "UPDATE Expenses SET exp_cat_id = ?, exp_amount = ?, exp_date = ?, exp_desc = ? "
				+ "WHERE exp_id = ?";

		int rowsAffected = jdbcTemplate.update(sql, Expense.getCategoryId(), Expense.getAmount(), Expense.getDate(),
				Expense.getDescription(), Expense.getId());

		return rowsAffected > 0;
	}

	@Override
	public boolean delete(int id) {
		String sql = "DELETE FROM Expenses WHERE exp_id = ?";
		int rowsAffected = jdbcTemplate.update(sql, id);
		return rowsAffected > 0;
	}

	@Override
	public double getTotalExpenseByUserId(int userId) {
		String sql = "SELECT COALESCE(SUM(exp_amount), 0) FROM Expenses WHERE exp_usr_id = ?";
		return jdbcTemplate.queryForObject(sql, Double.class, userId);
	}

	@Override
	public double getTotalExpenseByUserIdAndDateRange(int userId, Date startDate, Date endDate) {
		String sql = "SELECT COALESCE(SUM(exp_amount), 0) FROM Expenses "
				+ "WHERE exp_usr_id = ? AND exp_date BETWEEN ? AND ?";
		return jdbcTemplate.queryForObject(sql, Double.class, userId, startDate, endDate);
	}

	@Override
	public double getTotalExpenseByUserIdAndDateRangeAndCategory(int userId, Date startDate, Date endDate, int catId) {
		String sql = "SELECT COALESCE(SUM(exp_amount), 0) FROM Expenses "
				+ "WHERE exp_usr_id = ? AND exp_date BETWEEN ? AND ? and exp_cat_id=?";
		return jdbcTemplate.queryForObject(sql, Double.class, userId, startDate, endDate, catId);
	}

	private static final String INSERT_REGULAR_Expense = "INSERT INTO Expenses (exp_usr_id, exp_cat_id, exp_amount, exp_date, exp_desc) VALUES (?, ?, ?, ?, ?)";

	@Override
	public Expense saveRegularExpense(Expense expense) {

		KeyHolder keyHolder = new GeneratedKeyHolder();

		jdbcTemplate.update(con -> {
			PreparedStatement ps = con.prepareStatement(INSERT_REGULAR_Expense, new String[] { "exp_id" });
			ps.setInt(1, expense.getUserId());
			ps.setInt(2, expense.getCategoryId());
			ps.setDouble(3, expense.getAmount());
			ps.setDate(4, expense.getDate());
			ps.setString(5, expense.getDescription());
			return ps;
		}, keyHolder);
		// Retrieve the generated Expense ID and set it to the Expense object
		expense.setId((int) keyHolder.getKeys().get("exp_id"));
		return expense;
	}

	@Override
	public List<Expense> getRegularExpenses(int userId) {
		// TODO Auto-generated method stub
		return null;
	}

	// @Override
	// public List<RecurringExpense> getRecurringExpenses(int userId) {
	// // TODO Auto-generated method stub
	// return null;
	// }

	@Override
	public List<Expense> findByUserIdAndMonth(int userId, int year, int month) {
		String sql = "SELECT exp_id, exp_usr_id, exp_cat_id, exp_amount, exp_date, exp_desc " + "FROM Expenses "
				+ "WHERE exp_usr_id = ? AND EXTRACT(YEAR FROM exp_date) = ? AND EXTRACT(MONTH FROM exp_date) = ? "
				+ "ORDER BY exp_date DESC";
		return jdbcTemplate.query(sql, new ExpenseRowMapper(), userId, year, month);
	}

	@Override
	public List<Expense> findByUserIdAndYear(int userId, int year) {
		String sql = "SELECT exp_id, exp_usr_id, exp_cat_id, exp_amount, exp_date, exp_desc " + "FROM Expenses "
				+ "WHERE exp_usr_id = ? AND EXTRACT(YEAR FROM exp_date) = ? " + "ORDER BY exp_date DESC";
		return jdbcTemplate.query(sql, new ExpenseRowMapper(), userId, year);
	}

	@Override
	public List<Expense> findByUserIdAndSelectedDate(Integer userId, Date selectedDate) {
		String sql = "SELECT exp_id, exp_usr_id, exp_cat_id, exp_amount, exp_date, exp_desc " + "FROM Expenses "
				+ "WHERE exp_usr_id = ? AND exp_date = ? " + "ORDER BY exp_date DESC";

		// Execute the query and return the results using the ExpenseRowMapper
		return jdbcTemplate.query(sql, new ExpenseRowMapper(), userId, selectedDate);
	}

}
