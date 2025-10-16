package com.pft.dao.impl;

import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Repository;

import com.pft.dao.UserRelationshipDao;
import com.pft.model.UserRelationship;

@Repository
public class UserRelationshipDaoImpl implements UserRelationshipDao {

	@Autowired
	private JdbcTemplate jdbcTemplate;

	private RowMapper<UserRelationship> mapper = new RowMapper<>() {
		public UserRelationship mapRow(ResultSet rs, int rowNum) throws SQLException {
			UserRelationship r = new UserRelationship();
			r.setId(rs.getInt("id"));
			r.setUserId(rs.getInt("user_id"));
			r.setRelatedUserId(rs.getInt("related_user_id"));
			r.setRelationshipType(rs.getString("relationship_type"));
			r.setStatus(rs.getString("status"));
			return r;
		}
	};

	@Override
	public void addRelationship(UserRelationship r) {
		jdbcTemplate.update(
				"INSERT INTO user_relationships (user_id, related_user_id, relationship_type, status) VALUES (?, ?, ?, ?)",
				r.getUserId(), r.getRelatedUserId(), r.getRelationshipType(), r.getStatus());
	}

	@Override
	public List<UserRelationship> getPendingRequestsForUser(int userId) {
		return jdbcTemplate.query("SELECT * FROM user_relationships WHERE related_user_id = ? AND status = 'pending'",
				mapper, userId);
	}

	@Override
	public List<UserRelationship> getAcceptedRelationshipsForUser(int userId) {
		return jdbcTemplate.query("SELECT * FROM user_relationships WHERE user_id = ? AND status = 'accepted'", mapper,
				userId);
	}

	@Override
	public void updateRelationshipStatus(int id, String status) {
		jdbcTemplate.update("UPDATE user_relationships SET status = ? WHERE id = ?", status, id);
	}

	@Override
	public void updateRelationshipType(int id, String relationshipType) {
		jdbcTemplate.update("UPDATE user_relationships SET relationship_type = ? WHERE id = ?", relationshipType, id);
	}
}
