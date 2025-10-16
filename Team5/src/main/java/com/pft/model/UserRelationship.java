package com.pft.model;

public class UserRelationship {
	private int id;
	private int userId;
	private String userName;
	private int relatedUserId;
	private String relationshipType;
	private String status;

	// Getters and Setters
	public int getId() {
		return id;
	}

	public void setId(int id) {
		this.id = id;
	}

	public int getUserId() {
		return userId;
	}

	public void setUserId(int userId) {
		this.userId = userId;
	}

	public String getUserName() {
		return userName;
	}

	public void setUserName(String userName) {
		this.userName = userName;
	}

	public int getRelatedUserId() {
		return relatedUserId;
	}

	public void setRelatedUserId(int relatedUserId) {
		this.relatedUserId = relatedUserId;
	}

	public String getRelationshipType() {
		return relationshipType;
	}

	public void setRelationshipType(String relationshipType) {
		this.relationshipType = relationshipType;
	}

	public String getStatus() {
		return status;
	}

	public void setStatus(String status) {
		this.status = status;
	}
}
