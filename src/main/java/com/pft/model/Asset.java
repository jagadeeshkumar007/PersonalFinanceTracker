package com.pft.model;

import java.sql.Date;

public class Asset {
	private int id;
	private int userId;
	private String name;
	private Date purchaseDate;
	private Double value;
	private String description;

	public Double getValue() {
		return value;
	}

	public void setValue(Double value) {
		this.value = value;
	}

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

	public String getName() {
		return name;
	}

	public void setName(String name) {
		this.name = name;
	}

	public Date getPurchaseDate() {
		return purchaseDate;
	}

	public void setPurchaseDate(Date purchaseDate) {
		this.purchaseDate = purchaseDate;
	}

	public String getDescription() {
		return description;
	}

	public void setDescription(String description) {
		this.description = description;
	}

	@Override
	public String toString() {
		return "Asset [id=" + id + ", userId=" + userId + ", name=" + name + ", purchaseDate=" + purchaseDate
				+ ", value=" + value + ", description=" + description + "]";
	}

	// Getters and Setters
}