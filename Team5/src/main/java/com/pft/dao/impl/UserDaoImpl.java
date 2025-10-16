package com.pft.dao.impl;

import java.sql.PreparedStatement;
import java.sql.Statement;
import java.util.List;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.dao.EmptyResultDataAccessException;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.support.GeneratedKeyHolder;
import org.springframework.jdbc.support.KeyHolder;
import org.springframework.stereotype.Repository;

import com.pft.dao.UserDao;
import com.pft.dao.rowmapper.UserRowMapper;
import com.pft.model.User;

@Repository
public class UserDaoImpl implements UserDao {

	private final JdbcTemplate jdbcTemplate;

	@Autowired
	public UserDaoImpl(JdbcTemplate jdbcTemplate) {
		this.jdbcTemplate = jdbcTemplate;
	}

	@Override
	public User save(User user) {
		String sql = "INSERT INTO users (usr_email, usr_password, usr_name, usr_phone, usr_cdate, usr_role) "
				+ "VALUES (?, ?, ?, ?, ?, ?)";
		KeyHolder keyHolder = new GeneratedKeyHolder();

		jdbcTemplate.update(con -> {
			PreparedStatement ps = con.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS);
			ps.setString(1, user.getEmail());
			ps.setString(2, user.getPassword());
			ps.setString(3, user.getName());
			ps.setString(4, user.getPhone());
			ps.setDate(5, user.getCreatedDate());
			ps.setString(6, user.getRole());
			return ps;
		}, keyHolder);

		user.setId((int) keyHolder.getKeys().get("usr_id"));
		return user;
	}

	@Override
	public Optional<User> findById(int id) {
		String sql = "SELECT * FROM users WHERE usr_id = ?";
		try {
			User user = jdbcTemplate.queryForObject(sql, new UserRowMapper(), id);
			return Optional.ofNullable(user);
		} catch (EmptyResultDataAccessException e) {
			return Optional.empty();
		}
	}

	@Override
	public Optional<User> findByEmail(String email) {
		String sql = "SELECT * FROM users WHERE usr_email = ?";
		try {
			User user = jdbcTemplate.queryForObject(sql, new UserRowMapper(), email);
			return Optional.ofNullable(user);
		} catch (EmptyResultDataAccessException e) {
			return Optional.empty();
		}
	}

	@Override
	public List<User> findAll() {
		String sql = "SELECT * FROM users";
		return jdbcTemplate.query(sql, new UserRowMapper());
	}

	@Override
	public boolean update(User user) {
		String sql = "UPDATE users SET usr_email = ?, usr_name = ?, usr_phone = ?, usr_role = ? WHERE usr_id = ?";
		int rows = jdbcTemplate.update(sql, user.getEmail(), user.getName(), user.getPhone(), user.getRole(),
				user.getId());
		return rows > 0;
	}

	@Override
	public boolean delete(int id) {
		String sql = "DELETE FROM users WHERE usr_id = ?";
		return jdbcTemplate.update(sql, id) > 0;
	}

	@Override
	public boolean emailExists(String email) {
		String sql = "SELECT COUNT(*) FROM users WHERE usr_email = ?";
		Integer count = jdbcTemplate.queryForObject(sql, Integer.class, email);
		return count != null && count > 0;
	}

	@Override
	public boolean updatePassword(int userId, String newPassword) {
		String sql = "UPDATE users SET usr_password = ? WHERE usr_id = ?";
		return jdbcTemplate.update(sql, newPassword, userId) > 0;
	}

	@Override
	public boolean updateProfile(User user) {
		String sql = "UPDATE users SET usr_name = ?, usr_email = ?, usr_password = ?, usr_phone = ? WHERE usr_id = ?";
		int rows = jdbcTemplate.update(sql, user.getName(), user.getEmail(), user.getPassword(), user.getPhone(),
				user.getId());
		return rows > 0;
	}
}
