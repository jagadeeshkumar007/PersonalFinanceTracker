package com.pft.dao.impl;

import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import java.time.LocalDate;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.PreparedStatementCreator;
import org.springframework.jdbc.support.GeneratedKeyHolder;
import org.springframework.jdbc.support.KeyHolder;
import org.springframework.stereotype.Repository;

import com.pft.dao.BudgetDao;
import com.pft.dao.rowmapper.BudgetRowMapper;
import com.pft.model.Budget;

@Repository
public class BudgetDaoImpl implements BudgetDao {

	@Autowired
	private JdbcTemplate jdbcTemplate;

	@Override
	public Budget addBudget(Budget budget) {
		String sql = "INSERT INTO budgets (bdg_usr_id, bdg_cat_id, bdg_amount, bdg_month) VALUES (?, ?, ?, ?)";
		KeyHolder keyHolder = new GeneratedKeyHolder();

		jdbcTemplate.update(new PreparedStatementCreator() {
			@Override
			public PreparedStatement createPreparedStatement(Connection connection) throws SQLException {
				PreparedStatement ps = connection.prepareStatement(sql, new String[] { "bdg_id" });
				ps.setInt(1, budget.getUserId());
				ps.setInt(2, budget.getCategoryId());
				ps.setDouble(3, budget.getAmount());
				ps.setDate(4, budget.getMonth());
				return ps;
			}
		}, keyHolder);

		if (keyHolder.getKey() != null) {
			budget.setId((int) keyHolder.getKeys().get("bdg_id"));
		}
		return budget;
	}

	@Override
	public Budget getBudgetById(int id) {
		String sql = "SELECT * FROM budgets WHERE bdg_id = ?";
		return jdbcTemplate.queryForObject(sql, new BudgetRowMapper(), id);
	}

	@Override
	public List<Budget> getBudgetsByUserId(int userId) {
	    String sql = "SELECT b.bdg_id, b.bdg_usr_id, b.bdg_cat_id, b.bdg_amount, b.bdg_month " +
	                 "FROM budgets b " + "WHERE b.bdg_usr_id = ?";
	    return jdbcTemplate.query(sql, new BudgetRowMapper(), userId);
	}
	
	@Override
	public Budget getBudgetByCategoryAndMonth(int userId, int categoryId, Date month) {
	    String sql = "SELECT * FROM budgets WHERE bdg_usr_id = ? AND bdg_cat_id = ? AND EXTRACT(MONTH FROM bdg_month) = ? AND EXTRACT(YEAR FROM bdg_month) = ?";
	    
	    LocalDate date = LocalDate.parse(month.toString());
	    
	    List<Budget> list = jdbcTemplate.query(sql,
	        (rs, rowNum) -> {
	            Budget budget = new Budget();
	            budget.setId(rs.getInt("bdg_id"));
	            budget.setUserId(rs.getInt("bdg_usr_id"));
	            budget.setCategoryId(rs.getInt("bdg_cat_id"));
	            budget.setAmount(rs.getDouble("bdg_amount"));
	            budget.setMonth(rs.getDate("bdg_month"));
	            return budget;
	        },
	        userId, categoryId, date.getMonthValue(),date.getYear()
	    );
	    System.out.println(list.toString());
	    return list.isEmpty() ? null : list.get(0);
	}

    @Override
    public void saveBudget(Budget budget) {
        String sql = "INSERT INTO budgets (bdg_usr_id, bdg_cat_id, bdg_amount, bdg_month) VALUES (?, ?, ?, ?)";
        jdbcTemplate.update(sql, budget.getUserId(), budget.getCategoryId(), budget.getAmount(), budget.getMonth());
    }

	@Override
	public void updateBudget(Budget budget) {
		String sql = "UPDATE budgets SET bdg_cat_id = ?, bdg_amount = ?, bdg_month = ? WHERE bdg_id = ?";
		jdbcTemplate.update(sql, budget.getCategoryId(), budget.getAmount(), budget.getMonth(), budget.getId());
	}

	@Override
	public void deleteBudget(int id) {
		String sql = "DELETE FROM budgets WHERE bdg_id = ?";
		jdbcTemplate.update(sql, id);
	}

}