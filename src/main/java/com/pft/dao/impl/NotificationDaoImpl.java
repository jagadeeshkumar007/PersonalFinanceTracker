package com.pft.dao.impl;

import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.PreparedStatementCreator;
import org.springframework.jdbc.support.GeneratedKeyHolder;
import org.springframework.jdbc.support.KeyHolder;
import org.springframework.stereotype.Repository;

import com.pft.dao.NotificationDao;
import com.pft.dao.rowmapper.NotificationRowMapper;
import com.pft.model.Notification;

@Repository
public class NotificationDaoImpl implements NotificationDao {

	@Autowired
	private JdbcTemplate jdbcTemplate;

	@Override
	public void addNotification(Notification notification) {
		String checkSql = "SELECT COUNT(*) FROM notifications WHERE ntf_usr_id = ? AND ntf_message = ? AND ntf_read = false AND EXTRACT(YEAR FROM ntf_date)=? and EXTRACT(month FROM ntf_date)=?";
		Integer count = jdbcTemplate.queryForObject(checkSql, Integer.class, notification.getUserId(),
				notification.getMessage(), notification.getDate().getYear(), notification.getDate().getMonth());
		if (count != null && count == 0) {

			String sql = "INSERT INTO notifications (ntf_usr_id, ntf_message, ntf_date, ntf_read) VALUES (?, ?, ?, ?)";
			KeyHolder keyHolder = new GeneratedKeyHolder();

			jdbcTemplate.update(new PreparedStatementCreator() {
				@Override
				public PreparedStatement createPreparedStatement(Connection connection) throws SQLException {
					PreparedStatement ps = connection.prepareStatement(sql, new String[] { "id" });
					ps.setInt(1, notification.getUserId());
					ps.setString(2, notification.getMessage());
					ps.setDate(3, (Date) notification.getDate());
					ps.setBoolean(4, notification.isRead());
					return ps;
				}
			}, keyHolder);

			if (keyHolder.getKey() != null) {
				notification.setId((int) keyHolder.getKeys().get("ntf_id"));
			}
		}
	}

	@Override
	public boolean markNotificationAsRead(int id) {
		String sql = "update notifications set ntf_read = true where ntf_id=?";
		int rowEffected = jdbcTemplate.update(sql, id);
		return rowEffected > 0;
	}

	@Override
	public Notification getNotificationById(int id) {
		String sql = "SELECT * FROM notifications WHERE ntf_id = ?";
		return jdbcTemplate.queryForObject(sql, new NotificationRowMapper(), id);
	}

	@Override
	public List<Notification> getNotificationsByUserId(int userId) {
		String sql = "SELECT * FROM notifications WHERE ntf_usr_id = ?";
		return jdbcTemplate.query(sql, new NotificationRowMapper(), userId);
	}

	@Override
	public boolean deleteNotification(int id) {
		String sql = "DELETE FROM notifications WHERE ntf_id = ?";
		int rowsEffected = jdbcTemplate.update(sql, id);
		return rowsEffected > 0;
	}

	@Override
	public void createBudgetExceededNotificationIfNotExists(int userId, String message, int month, int year) {
		String checkSql = "SELECT COUNT(*) FROM notifications WHERE ntf_usr_id = ? AND ntf_message = ? AND EXTRACT(YEAR FROM ntf_date)=? and EXTRACT(month FROM ntf_date)=?";
		Integer count = jdbcTemplate.queryForObject(checkSql, Integer.class, userId, message, year, month);

		if (count != null && count == 0) {
			String insertSql = "INSERT INTO notifications (ntf_usr_id, ntf_message) VALUES (?, ?)";
			jdbcTemplate.update(insertSql, userId, message);
		}
	}
}