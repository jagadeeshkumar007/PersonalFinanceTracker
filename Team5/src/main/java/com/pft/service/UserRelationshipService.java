package com.pft.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.pft.dao.UserDao;
import com.pft.dao.UserRelationshipDao;
import com.pft.model.UserRelationship;

@Service
public class UserRelationshipService {

	@Autowired
	private UserRelationshipDao relationshipDAO;
	@Autowired
	private UserDao userDAO;

	public UserRelationshipService(UserRelationshipDao dao, UserDao userDAO) {
		this.relationshipDAO = dao;
		this.userDAO = userDAO;
	}

	public void sendRequest(UserRelationship r) {
		r.setStatus("pending");
		relationshipDAO.addRelationship(r);
	}

	public void acceptRequest(int id) {
		relationshipDAO.updateRelationshipStatus(id, "accepted");
	}

	public void rejectRequest(int id) {
		relationshipDAO.updateRelationshipStatus(id, "rejected");
	}

	public void updateRelationshipType(int id, String newType) {
		relationshipDAO.updateRelationshipType(id, newType);
	}

	public List<UserRelationship> getPendingRequests(int userId) {
		return relationshipDAO.getPendingRequestsForUser(userId);
	}

	public List<UserRelationship> getAcceptedRelationships(int userId) {
		return relationshipDAO.getAcceptedRelationshipsForUser(userId);
	}
}
