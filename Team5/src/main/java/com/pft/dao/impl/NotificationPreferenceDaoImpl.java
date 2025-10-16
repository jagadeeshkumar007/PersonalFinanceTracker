package com.pft.dao.impl;

import java.sql.PreparedStatement;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.support.GeneratedKeyHolder;
import org.springframework.jdbc.support.KeyHolder;
import org.springframework.stereotype.Repository;

import com.pft.dao.NotificationPreferenceDao;
import com.pft.dao.rowmapper.NotificationPreferenceRowMapper;
import com.pft.model.NotificationPreference;

@Repository
public class NotificationPreferenceDaoImpl implements NotificationPreferenceDao {

	@Autowired
	private JdbcTemplate jdbcTemplate;

	@Override
	public NotificationPreference addPreference(NotificationPreference preference) {
		String sql = "INSERT INTO notification_preferences (ntp_usr_id, ntp_type, ntp_enabled) VALUES (?, ?, ?)";

		KeyHolder keyHolder = new GeneratedKeyHolder();
		jdbcTemplate.update(connection -> {
			PreparedStatement ps = connection.prepareStatement(sql, new String[] { "ntp_id" });
			ps.setInt(1, preference.getUserId());
			ps.setString(2, preference.getType());
			ps.setBoolean(3, preference.isEnabled());
			return ps;
		}, keyHolder);

		if (keyHolder.getKey() != null) {
			preference.setId(keyHolder.getKey().intValue());
		}
		return preference;
	}

	@Override
	public NotificationPreference getPreferenceById(int id) {
		String sql = "SELECT * FROM notification_preferences WHERE ntp_id = ?";
		return jdbcTemplate.queryForObject(sql, new NotificationPreferenceRowMapper(), id);
	}

	@Override
	public List<NotificationPreference> getPreferencesByUserId(int userId) {
		String sql = "SELECT * FROM notification_preferences WHERE ntp_usr_id = ?";
		return jdbcTemplate.query(sql, new NotificationPreferenceRowMapper(), userId);
	}

	@Override
	public void updatePreference(NotificationPreference preference) {
		String sql = "UPDATE notification_preferences SET ntp_type = ?, ntp_enabled = ? WHERE ntp_id = ?";
		jdbcTemplate.update(sql, preference.getType(), preference.isEnabled(), preference.getId());
	}

	@Override
	public void deletePreference(int id) {
		String sql = "DELETE FROM notification_preferences WHERE ntp_id = ?";
		jdbcTemplate.update(sql, id);
	}

}
