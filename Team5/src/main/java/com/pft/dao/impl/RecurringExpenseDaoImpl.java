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

import com.pft.dao.RecurringExpenseDao;
import com.pft.dao.rowmapper.RecurringExpenseRowMapper;
import com.pft.model.RecurringExpense;

@Repository
public class RecurringExpenseDaoImpl implements RecurringExpenseDao {

	private JdbcTemplate jdbcTemplate;

	@Autowired
	public void RecurringExpenseDAOImpl(JdbcTemplate jdbcTemplate) {
		this.jdbcTemplate = jdbcTemplate;
	}

	public RecurringExpense findById(Integer id) {

		try {

			String sql = "select re.*,c.cat_name from recurring_expenses re"
					+ " left join categories c on re.rex_cat_id=c.cat_id" + " where re.rex_cat_id=?";
			return jdbcTemplate.queryForObject(sql, new RecurringExpenseRowMapper(), id);
		}

		catch (EmptyResultDataAccessException e) {
			return null;
		}

	}

	@Override
	public List<RecurringExpense> findByUserId(Integer userId) {
		String sql = "select re.*,c.cat_name from recurring_expenses re"
				+ " left join categories c on re.rex_cat_id = c.cat_id" + " where re.rex_usr_id=?"
				+ " order by re.rex_date desc";
		return jdbcTemplate.query(sql, new RecurringExpenseRowMapper(), userId);
	}

	@Override
	public RecurringExpense addRecurringExpense(RecurringExpense expense) {
		KeyHolder keyHolder = new GeneratedKeyHolder();
		final String INSERT_RECURRING_EXPENSE = "Insert into recurring_expenses(rex_usr_id,rex_cat_id,rex_amount,rex_frequency,rex_date,rex_desc) values(?,?,?,?,?,?)";
		jdbcTemplate.update(Con -> {

			PreparedStatement ps = Con.prepareStatement(INSERT_RECURRING_EXPENSE, new String[] { "rex_id" });

			ps.setInt(1, expense.getUserId());
			ps.setInt(2, expense.getCategoryId());
			ps.setDouble(3, expense.getAmount());
			ps.setString(4, expense.getFrequency());
			ps.setDate(5, expense.getDate());
			ps.setString(6, expense.getDescription());

			return ps;
		}, keyHolder);

		expense.setId((int) keyHolder.getKeys().get("rex_id"));

		return expense;
	}

	@Override
	public boolean update(RecurringExpense recurringExpense) {
		String sql = "Update Recurring_expenses set"
				+ " rex_usr_id=?,rex_cat_id=?,rex_amount=?,rex_frequency=?,rex_date=?,rex_desc=?" + " where rex_id=?";

		int rowsAffected = jdbcTemplate.update(sql, recurringExpense.getUserId(), recurringExpense.getCategoryId(),
				recurringExpense.getAmount(), recurringExpense.getFrequency(), recurringExpense.getDate(),
				recurringExpense.getDescription(), recurringExpense.getId());
		return rowsAffected > 0;
	}

	@Override
	public boolean delete(Integer id) {
		String sql = "delete from Recurring_expenses where rex_id=?";
		int rowsAffected = jdbcTemplate.update(sql, id);
		return rowsAffected > 0;
	}

	@Override
	public List<RecurringExpense> findByUserIdAndCategoryId(Integer userId, Integer categoryId) {
		String sql = "select re.*,c.cat_name from recurring_Expenses re"
				+ " Left join categories c on c.cat_id = re.rex_cat_id" + " where re.rex_usr_id=? and re.rex_cat_id=?"
				+ " order by re.rex_date desc";
		return jdbcTemplate.query(sql, new RecurringExpenseRowMapper(), userId, categoryId);
	}

	@Override
	public List<RecurringExpense> findByUserIdAndMonth(int userId, int year, int month) {
		String sql = "select re.*,c.cat_name from recurring_expenses re"
				+ " left join categories c on c.cat_id = re.rex_cat_id"
				+ " where re.rex_usr_id=? and extract(year from re.rex_date)=? AND EXTRACT(MONTH FROM re.rex_date) = ?"
				+ " order by re.rex_date desc";
		return jdbcTemplate.query(sql, new RecurringExpenseRowMapper(), userId, year, month);
	}

	@Override
	public List<RecurringExpense> findByUserIdAndYear(int userId, int year) {
		String sql = "select re.* from recurring_Expenses re" + " left join categories c on c.cat_id = re.rex_cat_id"
				+ " where re.rex_usr_id=? and extract(year from re.rex_date)=? " + " order by re.rex_date desc";
		return jdbcTemplate.query(sql, new RecurringExpenseRowMapper(), userId, year);
	}

	@Override
	public List<RecurringExpense> findByUserIdAndSelectedDate(Integer userId, Date selectedDate) {
		String sql = "select re.* from recurring_expenses re" + " left join categories c on c.cat_id = re.rex_cat_id"
				+ " where re.rex_usr_id=? and re.rex_date=?" + " order by re.rex_date desc";
		return jdbcTemplate.query(sql, new RecurringExpenseRowMapper(), userId, selectedDate);
	}

	@Override
	public List<RecurringExpense> findByUserIdAndDateRange(int userId, Date startDate, Date endDate) {
		String sql = "SELECT rex_id, rex_usr_id, rex_cat_id, rex_amount, rex_date, rex_desc, rex_frequency "
				+ "FROM recurring_expenses WHERE rex_usr_id = ? AND rex_date BETWEEN ? AND ? ORDER BY rex_date DESC";
		return jdbcTemplate.query(sql, new RecurringExpenseRowMapper(), userId, startDate, endDate);
	}

	@Override
	public double getTotalExpenseByUserIdAndDateRangeAndCategory(int userId, Date startDate, Date endDate, int catId) {
		String sql = "SELECT COALESCE(SUM(rex_amount), 0) FROM recurring_expenses "
				+ "WHERE rex_usr_id = ? AND rex_date BETWEEN ? AND ? and rex_cat_id=?";
		return jdbcTemplate.queryForObject(sql, Double.class, userId, startDate, endDate, catId);
	}

}