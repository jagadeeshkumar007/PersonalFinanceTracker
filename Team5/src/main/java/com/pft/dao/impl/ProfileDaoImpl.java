package com.pft.dao.impl;

import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.dao.EmptyResultDataAccessException;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.PreparedStatementCreator;
import org.springframework.jdbc.support.GeneratedKeyHolder;
import org.springframework.jdbc.support.KeyHolder;
import org.springframework.stereotype.Repository;

import com.pft.dao.ProfileDao;
import com.pft.dao.rowmapper.ProfileRowMapper;
import com.pft.model.Profile;

@Repository
public class ProfileDaoImpl implements ProfileDao {

	private final JdbcTemplate jdbcTemplate;

	@Autowired
	public ProfileDaoImpl(JdbcTemplate jdbcTemplate) {
		this.jdbcTemplate = jdbcTemplate;
	}

	@Override
	public Profile save(Profile profile) {
		String sql = "INSERT INTO profiles (prf_usr_id, prf_address, prf_income, prf_updated) " + "VALUES (?, ?, ?, ?)";

		KeyHolder keyHolder = new GeneratedKeyHolder();

		jdbcTemplate.update(new PreparedStatementCreator() {
			@Override
			public PreparedStatement createPreparedStatement(Connection con) throws SQLException {
				PreparedStatement ps = con.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS);
				ps.setInt(1, profile.getUserId());
				ps.setString(2, profile.getAddress());
				ps.setBigDecimal(3, profile.getIncome());
				ps.setDate(4, (Date) profile.getUpdatedDate());
				return ps;
			}
		}, keyHolder);

		profile.setId(keyHolder.getKey().intValue());
		return profile;
	}

	@Override
	public Optional<Profile> findById(int id) {
		String sql = "SELECT prf_id, prf_usr_id, prf_address, prf_income, prf_updated "
				+ "FROM profiles WHERE prf_id = ?";

		try {
			Profile profile = jdbcTemplate.queryForObject(sql, new ProfileRowMapper(), id);
			return Optional.ofNullable(profile);
		} catch (EmptyResultDataAccessException e) {
			return Optional.empty();
		}
	}

	@Override
	public Optional<Profile> findByUserId(int userId) {
		String sql = "SELECT prf_id, prf_usr_id, prf_address, prf_income, prf_updated "
				+ "FROM profiles WHERE prf_usr_id = ?";

		try {
			Profile profile = jdbcTemplate.queryForObject(sql, new ProfileRowMapper(), userId);
			return Optional.ofNullable(profile);
		} catch (EmptyResultDataAccessException e) {
			return Optional.empty();
		}
	}

	@Override
	public boolean update(Profile profile) {
		String sql = "UPDATE profiles SET prf_address = ?, prf_income = ?, prf_updated = ? WHERE prf_id = ?";

		int rowsAffected = jdbcTemplate.update(sql, profile.getAddress(), profile.getIncome(), profile.getUpdatedDate(),
				profile.getId());

		return rowsAffected > 0;
	}

	@Override
	public boolean delete(int id) {
		String sql = "DELETE FROM profiles WHERE prf_id = ?";
		int rowsAffected = jdbcTemplate.update(sql, id);
		return rowsAffected > 0;
	}
}
