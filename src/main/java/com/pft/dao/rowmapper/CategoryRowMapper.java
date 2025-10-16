package com.pft.dao.rowmapper;

import java.sql.ResultSet;
import java.sql.SQLException;

import org.springframework.jdbc.core.RowMapper;

import com.pft.model.Category;

public class CategoryRowMapper implements RowMapper<Category> {

	@Override
	public Category mapRow(ResultSet rs, int rowNum) throws SQLException {
		Category category = new Category();
		category.setId(rs.getInt("cat_id"));
		category.setName(rs.getString("cat_name"));
		category.setType(rs.getString("cat_type"));
		category.setDescription(rs.getString("cat_desc"));
		return category;
	}
}