package com.pft.model;

import java.sql.Date;

public class Budget {
	private int id;
	private int userId;
	private int categoryId;
	private Double amount;
	private Date month;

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

	public int getCategoryId() {
		return categoryId;
	}

	public void setCategoryId(int categoryId) {
		this.categoryId = categoryId;
	}
	
	public Double getAmount() {
		return amount;
	}

	public void setAmount(Double amount) {
		this.amount = amount;
	}

	public Date getMonth() {
		return month;
	}

	public void setMonth(Date month) {
		this.month = month;
	}

	@Override
	public String toString() {
		return "Budget [id=" + id + ", userId=" + userId + ", categoryId=" + categoryId + ", amount=" + amount
				+ ", month=" + month + "]";
	}



	// Getters and Setters
}