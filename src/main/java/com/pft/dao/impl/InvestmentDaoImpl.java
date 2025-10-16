package com.pft.dao.impl;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

import com.pft.dao.InvestmentDao;
import com.pft.dao.rowmapper.InvestmentRowMapper;
import com.pft.model.Investment;

@Repository
public class InvestmentDaoImpl implements InvestmentDao {

	@Autowired
	private JdbcTemplate jdbcTemplate;

	@Override
	public List<Investment> findAllByUserId(int userId) {
		return jdbcTemplate.query("SELECT * FROM investments WHERE user_id = ?", new InvestmentRowMapper(), userId);
	}

	@Override
	public Investment findById(int id) {
		return jdbcTemplate.queryForObject("SELECT * FROM investments WHERE id = ?", new InvestmentRowMapper(), id);
	}

	@Override
	public void save(Investment inv) {
		jdbcTemplate.update(
				"INSERT INTO investments (user_id, name, amount, current_value, investment_date, description) VALUES (?, ?, ?, ?, ?, ?)",
				inv.getUserId(), inv.getName(), inv.getAmount(), inv.getCurrentValue(), inv.getInvestmentDate(),
				inv.getDescription());
	}

	@Override
	public void update(Investment inv) {
		jdbcTemplate.update(
				"UPDATE investments SET name = ?, amount = ?, current_value = ?, investment_date = ?, description = ? WHERE id = ?",
				inv.getName(), inv.getAmount(), inv.getCurrentValue(), inv.getInvestmentDate(), inv.getDescription(),
				inv.getId());
	}

	@Override
	public void delete(int id) {
		jdbcTemplate.update("DELETE FROM investments WHERE id = ?", id);
	}
}
