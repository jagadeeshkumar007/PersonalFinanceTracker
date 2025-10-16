package com.pft.dao.rowmapper;

import java.sql.ResultSet;
import java.sql.SQLException;

import org.springframework.jdbc.core.RowMapper;

import com.pft.model.Notification;

public class NotificationRowMapper implements RowMapper<Notification> {
	@Override
	public Notification mapRow(ResultSet rs, int rowNum) throws SQLException {
		Notification notification = new Notification();
		notification.setId(rs.getInt("ntf_id"));
		notification.setUserId(rs.getInt("ntf_usr_id"));
		notification.setMessage(rs.getString("ntf_message"));
		notification.setDate(rs.getDate("ntf_date"));
		notification.setRead(rs.getBoolean("ntf_read"));
		return notification;
	}
}