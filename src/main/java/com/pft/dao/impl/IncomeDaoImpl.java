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

import com.pft.dao.IncomeDao;
import com.pft.dao.rowmapper.IncomeRowMapper;
import com.pft.model.Income;

@Repository
public class IncomeDaoImpl implements IncomeDao {

	private final JdbcTemplate jdbcTemplate;

	@Autowired
	public IncomeDaoImpl(JdbcTemplate jdbcTemplate) {
		this.jdbcTemplate = jdbcTemplate;
	}

	@Override
	public Optional<Income> findById(int id) {
		String sql = "SELECT inc_id, inc_usr_id, inc_cat_id, inc_amount, inc_date, inc_desc "
				+ "FROM income WHERE inc_id = ?";

		try {
			Income income = jdbcTemplate.queryForObject(sql, new IncomeRowMapper(), id);
			return Optional.ofNullable(income);
		} catch (EmptyResultDataAccessException e) {
			return Optional.empty();
		}
	}

	@Override
	public List<Income> findByUserId(int userId) {
		String sql = "SELECT inc_id, inc_usr_id, inc_cat_id, inc_amount, inc_date, inc_desc "
				+ "FROM income WHERE inc_usr_id = ? ORDER BY inc_date DESC";
		return jdbcTemplate.query(sql, new IncomeRowMapper(), userId);
	}

	@Override
	public List<Income> findByUserIdAndDateRange(int userId, Date startDate, Date endDate) {
		String sql = "SELECT inc_id, inc_usr_id, inc_cat_id, inc_amount, inc_date, inc_desc "
				+ "FROM income WHERE inc_usr_id = ? AND inc_date BETWEEN ? AND ? ORDER BY inc_date DESC";
		return jdbcTemplate.query(sql, new IncomeRowMapper(), userId, startDate, endDate);
	}

	@Override
	public List<Income> findByUserIdAndCategory(int userId, int categoryId) {
		String sql = "SELECT inc_id, inc_usr_id, inc_cat_id, inc_amount, inc_date, inc_desc "
				+ "FROM income WHERE inc_usr_id = ? AND inc_cat_id = ? ORDER BY inc_date DESC";
		return jdbcTemplate.query(sql, new IncomeRowMapper(), userId, categoryId);
	}

	@Override
	public boolean update(Income income) {
		String sql = "UPDATE income SET inc_cat_id = ?, inc_amount = ?, inc_date = ?, inc_desc = ? "
				+ "WHERE inc_id = ?";

		int rowsAffected = jdbcTemplate.update(sql, income.getCategoryId(), income.getAmount(), income.getDate(),
				income.getDescription(), income.getId());

		return rowsAffected > 0;
	}

	@Override
	public boolean delete(int id) {
		String sql = "DELETE FROM income WHERE inc_id = ?";
		int rowsAffected = jdbcTemplate.update(sql, id);
		return rowsAffected > 0;
	}

	@Override
	public double getTotalIncomeByUserId(int userId) {
		String sql = "SELECT COALESCE(SUM(inc_amount), 0) FROM income WHERE inc_usr_id = ?";
		return jdbcTemplate.queryForObject(sql, Double.class, userId);
	}

	@Override
	public double getTotalIncomeByUserIdAndDateRange(int userId, Date startDate, Date endDate) {
		String sql = "SELECT COALESCE(SUM(inc_amount), 0) FROM income "
				+ "WHERE inc_usr_id = ? AND inc_date BETWEEN ? AND ?";
		return jdbcTemplate.queryForObject(sql, Double.class, userId, startDate, endDate);
	}

	private static final String INSERT_REGULAR_INCOME = "INSERT INTO income (inc_usr_id, inc_cat_id, inc_amount, inc_date, inc_desc) VALUES (?, ?, ?, ?, ?)";

	@Override
	public Income saveRegularIncome(Income income) {

		KeyHolder keyHolder = new GeneratedKeyHolder();

		jdbcTemplate.update(con -> {
			PreparedStatement ps = con.prepareStatement(INSERT_REGULAR_INCOME, new String[] { "inc_id" });
			ps.setInt(1, income.getUserId());
			ps.setInt(2, income.getCategoryId());
			ps.setDouble(3, income.getAmount());
			ps.setDate(4, income.getDate());
			ps.setString(5, income.getDescription());
			return ps;
		}, keyHolder);

		// Retrieve the generated income ID and set it to the income object
		income.setId((int) keyHolder.getKeys().get("inc_id"));
		return income;
	}

	@Override
	public List<Income> getRegularIncomes(int userId) {
		// TODO Auto-generated method stub
		return null;
	}

	@Override
	public List<Income> findByUserIdAndMonth(int userId, int year, int month) {
		String sql = "SELECT inc_id, inc_usr_id, inc_cat_id, inc_amount, inc_date, inc_desc " + "FROM income "
				+ "WHERE inc_usr_id = ? AND EXTRACT(YEAR FROM inc_date) = ? AND EXTRACT(MONTH FROM inc_date) = ? "
				+ "ORDER BY inc_date DESC";
		return jdbcTemplate.query(sql, new IncomeRowMapper(), userId, year, month);
	}

	@Override
	public List<Income> findByUserIdAndYear(int userId, int year) {
		String sql = "SELECT inc_id, inc_usr_id, inc_cat_id, inc_amount, inc_date, inc_desc " + "FROM income "
				+ "WHERE inc_usr_id = ? AND EXTRACT(YEAR FROM inc_date) = ? " + "ORDER BY inc_date DESC";
		return jdbcTemplate.query(sql, new IncomeRowMapper(), userId, year);
	}

	@Override
	public List<Income> findByUserIdAndSelectedDate(Integer userId, Date selectedDate) {
		String sql = "SELECT inc_id, inc_usr_id, inc_cat_id, inc_amount, inc_date, inc_desc " + "FROM income "
				+ "WHERE inc_usr_id = ? AND inc_date = ? " + "ORDER BY inc_date DESC";

		// Execute the query and return the results using the IncomeRowMapper
		return jdbcTemplate.query(sql, new IncomeRowMapper(), userId, selectedDate);
	}

}
