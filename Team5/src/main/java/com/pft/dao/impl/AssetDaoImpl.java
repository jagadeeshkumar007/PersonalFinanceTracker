package com.pft.dao.impl;

import java.sql.PreparedStatement;
import java.sql.Statement;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.support.GeneratedKeyHolder;
import org.springframework.jdbc.support.KeyHolder;
import org.springframework.stereotype.Repository;

import com.pft.dao.AssetDao;
import com.pft.dao.rowmapper.AssetRowMapper;
import com.pft.model.Asset;

/**
 * JDBC implementation of the AssetDao interface using PreparedStatement
 */
@Repository
public class AssetDaoImpl implements AssetDao {

	private final JdbcTemplate jdbcTemplate;
	private final AssetRowMapper rowMapper = new AssetRowMapper();

	// SQL queries
	private static final String SELECT_QUERY = "SELECT * FROM ASSETS";

	private static final String INSERT_QUERY = "INSERT INTO assets (ast_usr_id, ast_name, ast_value, ast_purchase_date, ast_desc) "
			+ "VALUES (?, ?, ?, ?, ?)";

	private static final String UPDATE_QUERY = "UPDATE assets SET ast_usr_id = ?, ast_name = ?, ast_value = ?, "
			+ "ast_purchase_date = ?, ast_desc = ? WHERE ast_id = ?";

	private static final String SELECT_BY_ID_QUERY = "SELECT * FROM assets WHERE ast_id = ?";

	private static final String SELECT_BY_USER_ID_QUERY = "SELECT * FROM assets WHERE ast_usr_id = ?";

	private static final String SELECT_BY_USER_ID_AND_MIN_VALUE_QUERY = "SELECT * FROM assets WHERE ast_usr_id = ? AND ast_value >= ?";

	private static final String CALCULATE_TOTAL_ASSET_VALUE_QUERY = "SELECT COALESCE(SUM(ast_value), 0) as total FROM assets WHERE ast_usr_id = ?";

	private static final String DELETE_QUERY = "DELETE FROM assets WHERE ast_id = ?";

	@Autowired
	public AssetDaoImpl(JdbcTemplate jdbcTemplate) {
		this.jdbcTemplate = jdbcTemplate;
	}

	@Override
	public List<Asset> findAll() {
		return jdbcTemplate.query(SELECT_QUERY, rowMapper);
	}

	@Override
	public Asset save(Asset asset) {
		KeyHolder keyHolder = new GeneratedKeyHolder();

		jdbcTemplate.update(connection -> {
			PreparedStatement ps = connection.prepareStatement(INSERT_QUERY, Statement.RETURN_GENERATED_KEYS);
			ps.setInt(1, asset.getUserId());
			ps.setString(2, asset.getName());
			ps.setDouble(3, asset.getValue());

			// Handle nullable purchase date
			if (asset.getPurchaseDate() != null) {
				ps.setDate(4, asset.getPurchaseDate());
			} else {
				ps.setNull(4, java.sql.Types.DATE);
			}

			// Handle nullable description
			if (asset.getDescription() != null) {
				ps.setString(5, asset.getDescription());
			} else {
				ps.setNull(5, java.sql.Types.VARCHAR);
			}

			return ps;
		}, keyHolder);

		// Set the generated ID back to the asset object
		asset.setId((int) keyHolder.getKeys().get("ast_id"));
		return asset;
	}

	@Override
	public boolean update(Asset asset) {
		int rowsAffected = jdbcTemplate.update(UPDATE_QUERY, asset.getUserId(), asset.getName(), asset.getValue(),
				asset.getPurchaseDate() != null ? asset.getPurchaseDate() : null, asset.getDescription(),
				asset.getId());

		return rowsAffected > 0;
	}

	@Override
	public Asset findById(int id) {
		Asset asset = null;
		try {
			asset = jdbcTemplate.queryForObject(SELECT_BY_ID_QUERY, rowMapper, id);
		} catch (Exception e) {
			e.printStackTrace();
		}
		return asset;
	}

	@Override
	public List<Asset> findByUserId(int userId) {
		return jdbcTemplate.query(SELECT_BY_USER_ID_QUERY, rowMapper, userId);
	}

	@Override
	public List<Asset> findByUserIdAndMinValue(int userId, double minValue) {
		return jdbcTemplate.query(SELECT_BY_USER_ID_AND_MIN_VALUE_QUERY, rowMapper, userId, minValue);
	}

	@Override
	public double calculateTotalAssetValue(int userId) {
		Double total = jdbcTemplate.queryForObject(CALCULATE_TOTAL_ASSET_VALUE_QUERY, Double.class, userId);

		return total != null ? total : 0.0;
	}

	@Override
	public boolean deleteById(int id) {
		int rowsAffected = jdbcTemplate.update(DELETE_QUERY, id);
		return rowsAffected > 0;
	}
}
