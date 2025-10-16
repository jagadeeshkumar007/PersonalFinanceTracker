package com.pft.dao.rowmapper;

import java.sql.ResultSet;
import java.sql.SQLException;

import org.springframework.jdbc.core.RowMapper;

import com.pft.model.NotificationPreference;

public class NotificationPreferenceRowMapper implements RowMapper<NotificationPreference> {
	@Override
	public NotificationPreference mapRow(ResultSet rs, int rowNum) throws SQLException {
		NotificationPreference pref = new NotificationPreference();
		pref.setId(rs.getInt("ntp_id"));
		pref.setUserId(rs.getInt("ntp_usr_id"));
		pref.setType(rs.getString("ntp_type"));
		pref.setEnabled(rs.getBoolean("ntp_enabled"));
		return pref;
	}
}