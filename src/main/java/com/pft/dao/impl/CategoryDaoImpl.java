package com.pft.dao.impl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.dao.EmptyResultDataAccessException;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.PreparedStatementCreator;
import org.springframework.jdbc.support.GeneratedKeyHolder;
import org.springframework.jdbc.support.KeyHolder;
import org.springframework.stereotype.Repository;

import com.pft.dao.CategoryDao;
import com.pft.dao.rowmapper.CategoryRowMapper;
import com.pft.model.Category;

@Repository
public class CategoryDaoImpl implements CategoryDao {

	private final JdbcTemplate jdbcTemplate;

	@Autowired
	public CategoryDaoImpl(JdbcTemplate jdbcTemplate) {
		this.jdbcTemplate = jdbcTemplate;
	}

	@Override
	public Category save(Category category) {
		String sql = "INSERT INTO categories (cat_name, cat_type, cat_desc) VALUES (?, ?, ?)";

		KeyHolder keyHolder = new GeneratedKeyHolder();

		jdbcTemplate.update(new PreparedStatementCreator() {
			@Override
			public PreparedStatement createPreparedStatement(Connection con) throws SQLException {
				PreparedStatement ps = con.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS);
				ps.setString(1, category.getName());
				ps.setString(2, category.getType());
				ps.setString(3, category.getDescription());
				return ps;
			}
		}, keyHolder);

		category.setId((int) keyHolder.getKeys().get("cat_id"));
		return category;
	}

	@Override
	public Optional<Category> findById(int id) {
		String sql = "SELECT cat_id, cat_name, cat_type, cat_desc FROM categories WHERE cat_id = ?";

		try {
			Category category = jdbcTemplate.queryForObject(sql, new CategoryRowMapper(), id);
			return Optional.ofNullable(category);
		} catch (EmptyResultDataAccessException e) {
			return Optional.empty();
		}
	}

	@Override
	public List<Category> findAll() {
		String sql = "SELECT cat_id, cat_name, cat_type, cat_desc FROM categories";
		return jdbcTemplate.query(sql, new CategoryRowMapper());
	}

	@Override
	public List<Category> findByType(String type) {
		String sql = "SELECT cat_id, cat_name, cat_type, cat_desc FROM categories WHERE cat_type = ?";
		return jdbcTemplate.query(sql, new CategoryRowMapper(), type);
	}

	@Override
	public List<Category> getIncomeCategories() {
		String sql = "SELECT cat_id, cat_name, cat_type, cat_desc FROM categories WHERE cat_type = 'INCM'";
		return jdbcTemplate.query(sql, new CategoryRowMapper());
	}

	@Override
	public boolean update(Category category) {
		String sql = "UPDATE categories SET cat_name = ?, cat_type = ?, cat_desc = ? WHERE cat_id = ?";

		int rowsAffected = jdbcTemplate.update(sql, category.getName(), category.getType(), category.getDescription(),
				category.getId());

		return rowsAffected > 0;
	}

	@Override
	public Map<Integer, String> categoryMap(String type) {
		Map<Integer, String> categoryMap = new HashMap<>();
		List<Category> categoryList = type.equals("all") ? findAll() : findByType(type);
		for (Category c : categoryList) {
			categoryMap.put(c.getId(), c.getName());
		}
		return categoryMap;
	}

	@Override
	public boolean delete(int id) {
		String sql = "DELETE FROM categories WHERE cat_id = ?";
		int rowsAffected = jdbcTemplate.update(sql, id);
		return rowsAffected > 0;
	}

	@Override
	public List<Category> getCategories() {
		String sql = "SELECT cat_id, cat_name, cat_type, cat_desc FROM categories";
		return jdbcTemplate.query(sql, new CategoryRowMapper());
	}

	@Override
	public List<Category> getExpCategories() {
		String sql = "SELECT cat_id, cat_name, cat_type, cat_desc FROM categories where cat_type='EXPN'";
		return jdbcTemplate.query(sql, new CategoryRowMapper());
	}

}
