package com.pft.dao;

import java.util.List;

import com.pft.model.UserRelationship;

public interface UserRelationshipDao {
	void addRelationship(UserRelationship relationship);

	List<UserRelationship> getPendingRequestsForUser(int userId);

	List<UserRelationship> getAcceptedRelationshipsForUser(int userId);

	void updateRelationshipStatus(int id, String status);

	void updateRelationshipType(int id, String relationshipType);
}
